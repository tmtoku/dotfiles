return {
    {
        "hrsh7th/cmp-nvim-lsp",
        lazy = false,
    },
    {
        "hrsh7th/nvim-cmp",
        event = "InsertEnter",
        dependencies = {
            "hrsh7th/cmp-path",
        },
        config = function()
            local cmp = require("cmp")

            cmp.setup({
                completion = {
                    get_trigger_characters = function(trigger_characters)
                        local seen = {}
                        for _, char in ipairs(trigger_characters) do
                            seen[char] = true
                        end

                        for _, char in ipairs({ "(", "," }) do
                            if not seen[char] then
                                table.insert(trigger_characters, char)
                            end
                        end

                        return trigger_characters
                    end,
                },

                performance = {
                    fetching_timeout = 200,
                    max_view_entries = 80,
                },

                -- Expand snippet-style completion items with vim.snippet.
                snippet = {
                    expand = function(args)
                        vim.snippet.expand(args.body)
                    end,
                },

                -- <C-n>/<C-p>: next/previous completion item.
                -- <C-b>/<C-f>: scroll completion docs.
                -- <C-e>: close completions.
                -- <CR>: confirm the selected completion item.
                mapping = cmp.mapping.preset.insert({
                    ["<C-n>"] = cmp.mapping.select_next_item(),
                    ["<C-p>"] = cmp.mapping.select_prev_item(),
                    ["<C-b>"] = cmp.mapping.scroll_docs(-4),
                    ["<C-f>"] = cmp.mapping.scroll_docs(4),
                    ["<C-e>"] = cmp.mapping.abort(),
                    ["<CR>"] = cmp.mapping.confirm({ select = false }),
                }),

                -- Prefer LSP completion items over file path completion items.
                sources = cmp.config.sources({
                    { name = "nvim_lsp" },
                }, {
                    { name = "path" },
                }),
            })
        end,
    },
}
