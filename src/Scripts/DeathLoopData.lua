for _, requirement in ipairs(game.HubRoomData.Hub_PreRun.InspectPoints[589892].SetupGameStateRequirements) do
	if requirement.CountOf ~= nil and requirement.Path ~= nil and requirement.Path[1] == "GameState" and requirement.Path[2] == "FamiliarsUnlocked" then
		table.insert(requirement.CountOf, "ModsNikkelMHadesBiomesSnakeFamiliar")
		if requirement.Comparison == "<" then
			requirement.Value = 6
		end
	end
end

table.insert(game.HubRoomData.Hub_PreRun.DistanceTriggers, {
	TriggerObjectType = "ModsNikkelMHadesBiomesSnakeFamiliar",
	WithinDistance = 500,
	GameStateRequirements = {
		{
			Path = { "CurrentHubRoom", "Name" },
			IsAny = { "Hub_PreRun" }
		},
		{
			PathTrue = { "GameState", "FamiliarsUnlocked", "ModsNikkelMHadesBiomesSnakeFamiliar" }
		},
	},
	VoiceLines = {
		{
			PlayOnce = true,
			PlayOnceContext = "OphisInPreRunVO",
			BreakIfPlayed = true,
			UsePlayerSource = true,
			GameStateRequirements = {
				{
					Path = { "GameState", "EquippedFamiliar" },
					IsNone = { "ModsNikkelMHadesBiomesSnakeFamiliar" }
				},
			},
			TriggerCooldowns = { "MelinoeAnyQuipSpeech" },
			{ Cue = "/VO/Melinoe_2433", Text = "I see you found your way." },
		},
	},
})
