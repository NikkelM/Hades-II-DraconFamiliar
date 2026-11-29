function mod.IsZagreusJourneyActive()
	local zagreusJourney = rom.mods["NikkelM-Zagreus_Journey"]
	return zagreusJourney ~= nil and zagreusJourney.IsModEnabledAndInstallationValid()
end

local newNamedRequirements = {
	ModsNikkelMHadesBiomes_SnakeFamiliarReadyToRecruit = {
		{
			Path = { "GameState", "Resources", "FamiliarPoints" },
			Comparison = ">=",
			Value = 1,
		},
		{
			PathTrue = { "GameState", "SpecialInteractRecord", "ModsNikkelMHadesBiomesSnakeFamiliar" },
		},
		{
			PathFalse = { "GameState", "FamiliarsUnlocked", "ModsNikkelMHadesBiomesSnakeFamiliar" },
		},
	},
	ModsNikkelMHadesBiomes_HasAllSnakeUpgrades = {
		{
			Path = { "GameState", "FamiliarUpgrades" },
			HasAll = game.GameData.AllSnakeFamiliarUpgrades,
		},
	},
	ModsNikkelMDraconFamiliar_ZagreusJourneyActive = {
		{
			FunctionName = _PLUGIN.guid .. "." .. "IsZagreusJourneyActive",
		},
	},
}
mod.AddTableKeysSkipDupes(game.NamedRequirementsData, newNamedRequirements)
