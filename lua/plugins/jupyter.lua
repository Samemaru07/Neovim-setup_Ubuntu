local function is_wsl()
    local output = vim.fn.systemlist("uname -r")
    if not output[1] then
        return false
    end
    return output[1]:lower():find("microsoft") ~= nil
end

return {
    {
        "GCBallesteros/jupytext.nvim",
        lazy = false,
        opts = {
            style = "hydrogen",
            output_extension = "auto",
            -- force_ft = "python", を削除
        },
    },

    {
        "benlubas/molten-nvim",
        version = "^1.0.0",
        ft = { "python", "matlab" },
        build = ":UpdateRemotePlugins",
        dependencies = { "3rd/image.nvim" },
        init = function()
            -- Anacondaのベース環境（pynvim / jupyter_client導入先）
            vim.g.python3_host_prog = vim.fn.expand("~/anaconda3/envs/py313/bin/python")

            if is_wsl() then
                vim.g.molten_image_provider = "none"
                vim.g.molten_auto_image_popup = true
            else
                vim.g.molten_image_provider = "image.nvim"
            end

            vim.g.molten_auto_open_output = true
            vim.g.molten_wrap_output = true
            vim.g.molten_virt_text_output = false
            vim.g.molten_virt_lines_off_by_1 = false
            vim.g.molten_output_win_max_height = 45
        end,
        config = function()
            local map = vim.keymap.set
            local opts = { noremap = true, silent = true }

            map("n", "<localleader>mi", "<cmd>MoltenInit<CR>", opts)
            map("n", "<localleader>me", "<cmd>MoltenEvaluateOperator<CR>", opts)
            map("n", "<localleader>ml", "<cmd>MoltenEvaluateLine<CR>", opts)
            map("n", "<localleader>mr", "<cmd>MoltenReevaluateCell<CR>", opts)
            map("v", "<localleader>mv", ":<C-u>MoltenEvaluateVisual<CR>gv", opts)
            map("n", "<localleader>md", "<cmd>MoltenDelete<CR>", opts)
            map("n", "<localleader>mh", "<cmd>MoltenHideOutput<CR>", opts)
            map("n", "<localleader>mo", "<cmd>noautocmd MoltenEnterOutput<CR>", opts)
            map("n", "<localleader>mn", "<cmd>MoltenNext<CR>", opts)
            map("n", "<localleader>mp", "<cmd>MoltenPrev<CR>", opts)
            map("n", "<localleader>mx", "<cmd>MoltenInterrupt<CR>", opts)
            map("n", "<localleader>mR", "<cmd>MoltenRestart!<CR>", opts)
        end,
    },

    {
        "3rd/image.nvim",
        ft = { "python", "matlab" },
        opts = {
            backend = "kitty",
            max_width = 100,
            max_height = 40,
            max_height_window_percentage = math.huge,
            max_width_window_percentage = math.huge,
            window_overlap_clear_enabled = true,
            window_overlap_clear_ft_ignore = { "cmp_menu", "cmp_docs", "" },
        },
    },

    {
        "GCBallesteros/NotebookNavigator.nvim",
        ft = { "python", "matlab" },
        dependencies = {
            "echasnovski/mini.comment",
        },
        keys = {
            {
                "]h",
                function()
                    require("notebook-navigator").move_cell("d")
                end,
                desc = "次のセルへ移動",
            },
            {
                "[h",
                function()
                    require("notebook-navigator").move_cell("u")
                end,
                desc = "前のセルへ移動",
            },
            {
                "<localleader>mc",
                function()
                    require("notebook-navigator").run_cell()
                end,
                desc = "現在のセルを実行",
            },
            {
                "<localleader>mC",
                function()
                    require("notebook-navigator").run_and_move()
                end,
                desc = "現在のセルを実行し次のセルへ移動",
            },
        },
        opts = {
            repl_provider = "molten",
            cell_markers = {
                matlab = "%%",
            },
        },
    },
}
