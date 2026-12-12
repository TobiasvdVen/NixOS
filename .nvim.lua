local project_actions = require("project_actions")

local nix_flake_show = {
        name = "nix_flake_show",
        builder = function(params)
                return {
                        cmd = { "nix", "flake", "show" },
                        name = "nix_flake_show",
                }
        end,
        desc = "nix flake show",
}

local build_tobias_pc = {
        name = "build_tobias-pc",
        builder = function(params)
                return {
                        cmd = { "./scripts/rebuild_monique.sh" },
                        name = "build_tobias-pc",
                }
        end,
        desc = "rebuild_tobias.sh",
}

local actions = {
        { key = "f", task = nix_flake_show },
        { key = "k", task = build_tobias_pc },
}

project_actions.register(actions)
