-- ~/.config/nvim/lua/plugins/java.lua

return {
  {
    "mfussenegger/nvim-jdtls",
    opts = function(_, opts)
      -- Run the language server on Java 21 independently of the project's jenv version.
      table.insert(opts.cmd, "--java-executable=" .. vim.fn.expand("~/.jenv/versions/21/bin/java"))
      local overrides = {
        jdtls = {
          settings = {
            java = {
              compile = {
                nullAnalysis = {
                  mode = "automatic",
                  nullable = {
                    "org.jspecify.annotations.Nullable",
                  },
                  nonnull = {
                    "org.jspecify.annotations.NonNull",
                  },
                  nonnullbydefault = {
                    "org.jspecify.annotations.NullMarked",
                  },
                  nullunmarked = {
                    "org.jspecify.annotations.NullUnmarked",
                  },
                },
              },
            },
          },
        },
      }
      return vim.tbl_deep_extend("force", opts, overrides)
    end,
  },
}
