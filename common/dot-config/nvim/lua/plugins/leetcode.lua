return {
  "kawre/leetcode.nvim",
  dependencies = {
    "nvim-telescope/telescope.nvim",
    "ibhagwan/fzf-lua",
    "nvim-lua/plenary.nvim",
    "MunifTanjim/nui.nvim",
  },
  opts = {
    lang = "c++",

    cn = {
      enabled = true,
      translator = false,
      translate_problems = false,
    },
    injector = {
      ["cpp"] = {
        imports = function()
          return { '#include "std.h"' }
        end,
        after = {
          "int main()",
          "{",
          "    Solution s;",
          "",
          "    return 0;",
          "}",
        },
      },
    },
  },
}
