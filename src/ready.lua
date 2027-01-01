---@meta _
-- globals we define are private to our plugin!
---@diagnostic disable: lowercase-global

mod.FateListControls = { "Gift", "Interact" }
local matches = 0
for i, v in ipairs(mod.FateListControls) do
	if v == config.keybind then matches = matches + 1 end
end
if matches == 0 then
	table.insert(mod.FateListControls, config.keybind)
end

for _, control in ipairs(mod.FateListControls) do
	game.OnControlPressed({control, function(triggerArgs)
		return trigger_FateList(control, triggerArgs)
	end})
	print("Supporting " .. control .. " as possible keybind")
end
