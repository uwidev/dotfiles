-- Fresh rust-analyzer configuration for MiniMax.
return {
  settings = {
    ['rust-analyzer'] = {
      check = {
        command = 'clippy',
        allTargets = true,
      },
      cargo = {
        allTargets = true,
      },
    },
  },
}
