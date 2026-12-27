-- Fresh markdown-oxide configuration for MiniMax.
-- Dynamic file-watch registration lets the server react to workspace edits.
local capabilities = vim.tbl_deep_extend('force', vim.lsp.protocol.make_client_capabilities(), {
  workspace = {
    didChangeWatchedFiles = {
      dynamicRegistration = true,
    },
  },
})

return {
  capabilities = capabilities,
}
