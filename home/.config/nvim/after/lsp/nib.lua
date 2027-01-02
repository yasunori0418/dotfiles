---@type vim.lsp.Config
return {
    cmd = { "nib", "lsp" },
    filetypes = { "nix" },
    root_markers = { ".nib.toml", ".nib", "flake.nix", ".git" },
    on_attach = function(_, bufnr)
        vim.lsp.inlay_hint.enable(true, { bufnr = bufnr })
    end,
}
