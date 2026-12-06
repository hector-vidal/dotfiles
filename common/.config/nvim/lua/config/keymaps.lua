-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

-- Ortografía: rota el idioma del búfer actual entre español, inglés y ambos,
-- y activa el corrector si estaba apagado (Space us lo apaga).
local idiomas = { "es", "en", "es,en" }
vim.keymap.set("n", "<leader>uo", function()
  local actual = table.concat(vim.opt_local.spelllang:get(), ",")
  local i = 0
  for k, v in ipairs(idiomas) do
    if v == actual then
      i = k
    end
  end
  local nuevo = idiomas[i % #idiomas + 1]
  vim.opt_local.spelllang = nuevo
  vim.opt_local.spell = true
  vim.notify("Ortografía: " .. nuevo)
end, { desc = "Idioma de ortografía (es, en, es,en)" })
