-- Fresh basedpyright configuration for MiniMax.
-- https://docs.basedpyright.com/latest/configuration/language-server-settings/
return {
  settings = {
    basedpyright = {
      analysis = {
        typeCheckingMode = 'recommended',
        autoSearchPaths = true,
        diagnosticMode = 'openFilesOnly',
        inlayHints = {
          callArgumentNames = true,
        },
      },
    },
  },
}
