-- Instant jk -> <Esc>: 'j' is inserted immediately (no timeoutlen wait);
-- if 'k' follows within `timeout` ms, the 'j' is removed and we leave insert mode.
return {
  'max397574/better-escape.nvim',
  event = 'InsertEnter',
  opts = {
    timeout = 200, -- max ms between j and k
    default_mappings = false, -- only map what we need (defaults hook j/k in v/c/t/s modes too)
    mappings = {
      i = { j = { k = '<Esc>' } },
    },
  },
}
