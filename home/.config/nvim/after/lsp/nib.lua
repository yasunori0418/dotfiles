---@type vim.lsp.Config
return {
    cmd = { "nib", "lsp" },
    filetypes = { "nix" },
    root_markers = { ".nib.toml", ".nib", "flake.nix", ".git" },
}
