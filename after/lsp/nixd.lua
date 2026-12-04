-- https://nix-community.github.io/nixd/md_nixd_2docs_2configuration.html
return {
    cmd = { "nixd", "--inlay-hints", "--semantic-tokens" },
    settings = {
        nixd = {
            formatting = { command = { "nixfmt" } },
        },
    },
}
