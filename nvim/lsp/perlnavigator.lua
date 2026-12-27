return {
  settings = {
    perlnavigator = {
      perlPath = vim.fn.has "mac" == 1 and "/opt/homebrew/bin/perl" or "/usr/bin/perl",
    },
  },
}
