-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")

-- Vue: make component tags, bound props, directives and slot variables stand out.
-- Linked to standard highlight groups so it works with any colorscheme, and
-- re-applied whenever the colorscheme changes (e.g. `omarchy theme set`).
local function vue_highlights()
  local links = {
    ["@lsp.type.component"] = "@type", -- <MyButton />, distinct from plain HTML tags
    ["@variable.member.vue"] = "@property", -- bound props / directive args (:label, @click)
    ["@keyword.directive.vue"] = "@keyword", -- v-if, v-for, … (see after/queries/vue)
    ["@variable.vue"] = "@comment", -- slot shorthand names (#default, #header), muted
    ["@lsp.typemod.variable.local.vue"] = "@variable.parameter", -- slot-destructured vars
  }
  for from, to in pairs(links) do
    vim.api.nvim_set_hl(0, from, { link = to })
  end
end
vue_highlights()
vim.api.nvim_create_autocmd("ColorScheme", { group = vim.api.nvim_create_augroup("vue_highlights", {}), callback = vue_highlights })
