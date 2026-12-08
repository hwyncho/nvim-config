return {
    {
        "mfussenegger/nvim-lint",
        -- Loading on BufReadPost would lint the first file before its filetype is detected, so no linter would run
        event = { "BufReadPre", "BufNewFile" },
        config = function()
            local lint = require "lint"
            lint.linters_by_ft = {
                python = { "ruff" },
                go = { "golangcilint" },
                yaml = { "yamllint" },
                json = { "jq" },
                sh = { "shellcheck" },
                dockerfile = { "hadolint" },
                markdown = { "markdownlint-cli2" },
                javascript = { "eslint_d" },
                javascriptreact = { "eslint_d" },
                typescript = { "eslint_d" },
                typescriptreact = { "eslint_d" },
                kotlin = { "ktlint" },
                css = { "stylelint" },
                dotenv = { "dotenv_linter" },
            }
            local group = vim.api.nvim_create_augroup("NvimLint", { clear = true })
            vim.api.nvim_create_autocmd({ "BufWritePost", "BufReadPost", "InsertLeave" }, {
                group = group,
                callback = function() require("lint").try_lint() end,
            })
        end,
    },
}
