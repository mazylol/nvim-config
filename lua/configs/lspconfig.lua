require("nvchad.configs.lspconfig").defaults()

local servers = {
  "clangd",
  "gopls",
  "rust_analyzer",
  "c3-lsp",
  "mesonlsp",
  "markdown_oxide",
  "svelte",
  "hls",
  "basedpyright",
  "pyright",
  "pylint",
  "ruff",
  "ltex_plus",
  "typescript-language-server",
  "zls",
  "glsl_analyzer",
  "slangd",
  "hyprls",
  "ginko_ls",
}

vim.lsp.config("rust_analyzer", {
  settings = {
    ["rust-analyzer"] = {
      cargo = {
        features = "all",
      },
      procMacro = {
        ignored = {
          leptos_macro = {
            "server",
          },
        },
      },
    },
  },
})

vim.lsp.config("svelte", {
  on_attach = function(client, bufnr)
    -- Notify Svelte LSP when external JS/TS files change to keep types synced
    vim.api.nvim_create_autocmd("BufWritePre", {
      pattern = { "*.js", "*.ts" },
      callback = function(ctx)
        client:notify("$/onDidChangeTsOrJsFile", { uri = ctx.match })
      end,
    })
  end,
})

vim.lsp.enable(servers)
-- read :h vim.lsp.config for changing options of lsp servers
