local wezterm = require('wezterm')

local M = {}

-- Store sync state per tab
local sync_state = {}

wezterm.on('toggle-sync-panes', function(window, pane)
   local tab = window:active_tab()
   local tab_id = tab:tab_id()

   -- Toggle sync state for this tab
   sync_state[tab_id] = not sync_state[tab_id]

   -- Update user vars for all panes in the tab
   local panes = tab:panes()
   for _, p in ipairs(panes) do
      if sync_state[tab_id] then
         p:set_user_vars({ sync_enabled = 'true' })
      else
         p:set_user_vars({ sync_enabled = 'false' })
      end
   end

   -- Show notification
   if sync_state[tab_id] then
      window:toast_notification('WezTerm', 'Pane sync enabled for this tab', nil, 2000)
   else
      window:toast_notification('WezTerm', 'Pane sync disabled for this tab', nil, 2000)
   end
end)

-- Override the format-tab-title event to add sync icon
wezterm.on('format-tab-title', function(tab, tabs, panes, config, hover, max_width)
   local title = tab.active_pane.title
   local tab_id = tab.tab_id
   
   -- Create base title
   local result = {}
   
   -- Add sync icon if enabled
   if sync_state[tab_id] then
      table.insert(result, { Foreground = { Color = '#fab387' } })
      table.insert(result, { Text = '🔗 ' })
   end
   
   -- Add the actual title
   table.insert(result, { Foreground = { Color = '#cdd6f4' } })
   table.insert(result, { Text = title })
   
   return result
end)

-- Handle key input broadcasting
wezterm.on('key-event', function(window, pane, key, mods, pressed)
   local tab = pane:tab()
   local tab_id = tab:tab_id()

   -- Only process if sync is enabled for this tab and key is pressed (not released)
   if not sync_state[tab_id] or not pressed then
      return false -- Let normal processing continue
   end

   local panes = tab:panes()
   if #panes <= 1 then
      return false -- No need to sync if only one pane
   end

   -- Get the active pane
   local active_pane = tab:active_pane()

   -- Send the key to all other panes in the tab
   for _, target_pane in ipairs(panes) do
      if target_pane:pane_id() ~= active_pane:pane_id() then
         target_pane:send_key(key, mods)
      end
   end

   return false -- Allow normal processing for the active pane
end)

-- Add event to send text to all panes manually
wezterm.on('send-to-all-panes', function(window, pane)
   local tab = window:active_tab()
   local tab_id = tab:tab_id()
   local panes = tab:panes()

   if #panes <= 1 then
      window:toast_notification('WezTerm', 'Only one pane in this tab', nil, 2000)
      return
   end

   -- Prompt for text to send
   window:perform_action(
      wezterm.action.PromptInputLine({
         description = 'Enter text to send to all panes:',
         action = wezterm.action_callback(function(window, pane, line)
            if line then
               local tab = window:active_tab()
               local panes = tab:panes()
               for _, target_pane in ipairs(panes) do
                  target_pane:send_text(line .. '\r\n')
               end
               window:toast_notification('WezTerm', 'Text sent to all panes: ' .. line, nil, 2000)
            end
         end),
      }),
      pane
   )
end)

-- Export sync state
M.is_sync_enabled = function(tab_id)
   return sync_state[tab_id] or false
end

return M