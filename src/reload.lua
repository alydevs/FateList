---@meta _
-- globals we define are private to our plugin!
---@diagnostic disable: lowercase-global

-- this file will be reloaded if it changes during gameplay,
-- 	so only assign to values or define things here.

function dump(o)
   if type(o) == 'table' then
      local s = '{ '
      for k,v in pairs(o) do
         if type(k) ~= 'number' then k = '"'..k..'"' end
         s = s .. '['..k..'] = ' .. dump(v) .. ','
      end
      return s .. '} '
   else
      return tostring(o)
   end
end

function DoFateListThing(yn, canBeForced)
	if canBeForced == nil then canBeForced = false end
	if canBeForced and config.force then
		print("Forcing Fate List open")
	elseif yn then
		print("Opened Fate List")
	end
	if yn or canBeForced and config.force then
		OpenQuestLogScreen()
	else
		if canBeForced then print("Character is busy, Fate List not opened (override by setting force=true)")
		else print("Character is busy with something important, Fate List not opened") end
		print("DEBUG: UntargetableFlags: " .. dump(CurrentRun.Hero.UntargetableFlags))
	end
end

function trigger_FateList(control, triggerArgs)
	if control ~= config.keybind then return end
	if not IsGameStateEligible( nil, { NamedRequirements = { "QuestLogUnlocked" } } ) and not config.ignoreUnlock then
		print("Fate list is not yet unlocked in this file")
		return
	end
	local target = triggerArgs.UseTarget
	if config.keybind == "Gift" and target then
		if CanReceiveGift(target) then
			print("Ignoring keybind, near Gift target")
			return
		end
	end
	if CanOpenCodex() or CanOpenInventoryScreen() then
		DoFateListThing(true)
	elseif
			CurrentRun.Hero.UntargetableFlags.Exorcism or
			CurrentRun.Hero.UntargetableFlags.Gift or
			CurrentRun.Hero.UntargetableFlags.Fishing or
			CurrentRun.Hero.UntargetableFlags.FamiliarHarvest or
			CurrentRun.Hero.UntargetableFlags.UseLoot
		then
		DoFateListThing(false, false)
		return
---@diagnostic disable-next-line: undefined-global
	elseif CodexStatus.Enabled and IsInputAllowed({}) and not config.force then
		DoFateListThing(false)
	elseif not config.force then DoFateListThing(false)
	else DoFateListThing(true) end
end