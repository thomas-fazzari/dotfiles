#!/usr/bin/env -S nvim -l
local uv = vim.uv

local shared_flags = {
  settings = true,
  keybindings = true,
  snippets = true,
  tasks = true,
  mcp = true,
  prompts = true,
  globalState = true,
}

local attempts = 3
local user_dir = assert(uv.os_homedir()) .. "/Library/Application Support/Code/User"
local failed = {}

local function read(path)
  local file = assert(io.open(path, "rb"))
  local content = file:read "*a"
  file:close()
  return content
end

local function write(path, content)
  local file = assert(io.open(path, "wb"))
  file:write(content)
  file:close()
end

local function run(cmd)
  local function forward(stream)
    return function(_, data)
      if data then
        stream:write(data)
      end
    end
  end
  return vim.system(cmd, { stdout = forward(io.stdout), stderr = forward(io.stderr) }):wait().code
end

local function vscode_running()
  local lock = vim.fs.dirname(user_dir) .. "/code.lock"
  local pid = uv.fs_stat(lock) and tonumber(read(lock)) --[[@as integer?]]
  if not pid then
    return false
  end
  local ok, _, name = uv.kill(pid, 0)
  return ok == 0 or name == "EPERM"
end

local function shares_flags(profile)
  local flags = profile.useDefaultFlags
  if type(flags) ~= "table" then
    return false
  end
  for key, value in pairs(shared_flags) do
    if flags[key] ~= value then
      return false
    end
  end
  return true
end

local function ensure_profiles(names)
  local storage_path = user_dir .. "/globalStorage/storage.json"
  local storage = uv.fs_stat(storage_path) and vim.json.decode(read(storage_path)) or {}
  local profiles = storage.userDataProfiles or {}
  assert(vim.islist(profiles), "Unexpected userDataProfiles in " .. storage_path)
  local by_name = {}
  for _, profile in ipairs(profiles) do
    assert(type(profile.name) == "string", "Unexpected userDataProfiles in " .. storage_path)
    by_name[profile.name] = profile
  end

  local stale = {}
  for _, name in ipairs(names) do
    if not (by_name[name] and shares_flags(by_name[name])) then
      table.insert(stale, name)
    end
  end
  if #stale == 0 then
    return
  end
  if vscode_running() then
    error("Quit VS Code to update the profiles " .. table.concat(stale, ", ") .. ", then run again", 0)
  end

  for _, name in ipairs(stale) do
    local profile = by_name[name]
    if profile then
      profile.useDefaultFlags = shared_flags
    else
      vim.fn.mkdir(user_dir .. "/profiles/" .. name, "p")
      table.insert(profiles, { name = name, location = name, useDefaultFlags = shared_flags })
    end
  end
  storage.userDataProfiles = profiles
  vim.fn.mkdir(vim.fs.dirname(storage_path), "p")
  if uv.fs_stat(storage_path) then
    assert(uv.fs_copyfile(storage_path, storage_path .. ".bak"))
  end
  write(storage_path .. ".tmp", vim.json.encode(storage, { indent = "  " }) .. "\n")
  assert(uv.fs_rename(storage_path .. ".tmp", storage_path))
  print("Created or updated VS Code profiles: " .. table.concat(stale, ", "))
end

local function installed_ids(profile_args)
  local cmd = vim.list_extend({ "code" }, profile_args)
  table.insert(cmd, "--list-extensions")
  local ids = {}
  for line in vim.gsplit(vim.system(cmd, { text = true }):wait().stdout or "", "\n") do
    ids[vim.trim(line):lower()] = true
  end
  return ids
end

local function install(profile, ids)
  local profile_args = profile and { "--profile", profile } or {}
  local cmd = vim.list_extend({ "code" }, profile_args)
  for _, id in ipairs(ids) do
    vim.list_extend(cmd, { "--install-extension", id })
  end
  table.insert(cmd, "--force")
  run(cmd)

  local installed = installed_ids(profile_args)
  for _, id in ipairs(ids) do
    if not installed[id:lower()] then
      local retry = vim.list_extend({ "code" }, profile_args)
      vim.list_extend(retry, { "--install-extension", id, "--force" })
      for attempt = 1, attempts do
        if run(retry) == 0 then
          break
        end
        if attempt == attempts then
          table.insert(failed, (profile or "default") .. ": " .. id)
        else
          uv.sleep(2000 * attempt)
        end
      end
    end
  end
end

assert(vim.fn.executable "code" == 1, "The code command is not on PATH")
local config = dofile(vim.fs.dirname(assert(uv.fs_realpath(assert(arg[0])))) .. "/extensions.lua")

local names = {}
for name in vim.spairs(config.profiles) do
  table.insert(names, name)
end
ensure_profiles(names)
install(nil, config.base)
for name, ids in vim.spairs(config.profiles) do
  install(name, vim.list_extend(vim.list_extend({}, config.base), ids))
end
if #failed > 0 then
  error("Failed to install: " .. table.concat(failed, " "), 0)
end
