---@meta _
-- globals we define are private to our plugin!
---@diagnostic disable: lowercase-global

-- this file will be reloaded if it changes during gameplay,
-- 	so only assign to values or define things here.

function DoFateListThing(yn)
	if config.force then
		print("Forcing Fate List open")
	elseif yn then
		print("Opened Fate List")
	end
	if yn or config.force then
		OpenQuestLogScreen()
	else
		print("Character is busy, Fate List not opened (override by setting force=true)")
		-- debug: speed up combat for testing
		-- AddOutgoingDamageModifier( CurrentRun.Hero, { ValidWeaponMultiplier = 999, Temporary = true })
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
	if CanOpenCodex() then
		DoFateListThing(true)
---@diagnostic disable-next-line: undefined-global
	elseif CodexStatus.Enabled and IsInputAllowed({}) and not config.force then
		DoFateListThing(false)
	elseif CanOpenInventoryScreen() then
		DoFateListThing(true)
	elseif not config.force then DoFateListThing(false) end
end