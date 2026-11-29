local equippedFamiliarLineSets = {
	HermesAboutFamiliars01 = game.LootData.HermesUpgrade.InteractTextLineSets,
	AphroditeAboutFamiliars01 = game.LootData.AphroditeUpgrade.InteractTextLineSets,
	ArtemisAboutFamiliars01 = game.EnemyData.NPC_Artemis_Field_01.InteractTextLineSets,
	MedeaAboutFamiliars01 = game.EnemyData.NPC_Medea_01.InteractTextLineSets,
	SkellyAboutFamiliars01 = game.EnemyData.NPC_Skelly_01.InteractTextLineSets,
	HeraclesMiscStart40 = game.EnemyData.NPC_Heracles_01.BossIntroTextLineSets,
	PrometheusLowHealth02 = game.EnemyData.Prometheus.BossIntroTextLineSets,
	PrometheusLowHealth02_B = game.EnemyData.Prometheus.BossIntroTextLineSets,
}

for lineName, lineSets in pairs(equippedFamiliarLineSets) do
	local familiarNames
	for _, requirement in ipairs(lineSets[lineName].GameStateRequirements) do
		if requirement.Path ~= nil and requirement.Path[1] == "GameState" and requirement.Path[2] == "EquippedFamiliar" then
			familiarNames = requirement.IsAny or requirement.IsNone
			break
		end
	end
	if familiarNames ~= nil then
		table.insert(familiarNames, "ModsNikkelMHadesBiomesSnakeFamiliar")
	end
end

table.insert(
	game.EnemyData.NPC_Circe_01.InteractTextLineSets.CirceGrantsFamiliarCostumes01.GameStateRequirements.OrRequirements, {
		NamedRequirements = { "ModsNikkelMHadesBiomes_HasAllSnakeUpgrades" },
	})
table.insert(game.EnemyData.NPC_Circe_01.InteractTextLineSets.CirceAboutFamiliars01.GameStateRequirements.OrRequirements,
	{
		{
			Path = { "GameState", "EquippedFamiliar" },
			IsAny = { "ModsNikkelMHadesBiomesSnakeFamiliar" },
		},
		NamedRequirements = { "ModsNikkelMHadesBiomes_HasAllSnakeUpgrades" },
	})
table.insert(
	game.EnemyData.NPC_Circe_01.InteractTextLineSets.CirceAboutFamiliarCostumes01.GameStateRequirements.OrRequirements, {
		{
			Path = { "GameState", "EquippedFamiliar" },
			IsAny = { "ModsNikkelMHadesBiomesSnakeFamiliar" },
		},
		{ PathTrue = { "GameState", "FamiliarCostumes", "ModsNikkelMHadesBiomesSnakeFamiliar" } },
		{
			Path = { "GameState", "FamiliarCostumes", "ModsNikkelMHadesBiomesSnakeFamiliar" },
			IsNone = { game.FamiliarData.ModsNikkelMHadesBiomesSnakeFamiliar.DefaultCostume },
		},
	})

table.insert(
	game.EnemyData.NPC_Hypnos_DreamRun.InteractTextLineSets.HypnosDreamAboutFamiliarCostumes01.GameStateRequirements
	.OrRequirements, {
		{
			Path = { "GameState", "EquippedFamiliar" },
			IsAny = { "ModsNikkelMHadesBiomesSnakeFamiliar" },
		},
		{
			Path = { "GameState", "FamiliarCostumes", "ModsNikkelMHadesBiomesSnakeFamiliar" },
			IsAny = { "ModsNikkelMHadesBiomes_FamiliarCostume_SnakeLernaean" },
		},
	})
