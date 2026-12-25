-- This module adds and sets up plugins for pairing text objects in coding.
-- A typical example is when you type `(`, the `)` appends automatically after
-- the cursor.

use { 'https://github.com/nvim-mini/mini.pairs' }

require('mini.pairs').setup()
