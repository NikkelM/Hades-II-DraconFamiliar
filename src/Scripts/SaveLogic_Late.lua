modutil.mod.Path.Wrap("Save", function(base)
	local gameState = game.GameState
	local storedGameState = game.StoredGameState
	local ophisEquipped = gameState.EquippedFamiliar == "ModsNikkelMHadesBiomesSnakeFamiliar"
	local ophisStored = storedGameState ~= nil and
			storedGameState.EquippedFamiliar == "ModsNikkelMHadesBiomesSnakeFamiliar"

	if not ophisEquipped and not ophisStored then
		return base()
	end

	game.GameState = game.ShallowCopyTable(gameState)
	game.StoredGameState = game.ShallowCopyTable(storedGameState)

	if ophisEquipped then
		game.GameState.EquippedFamiliar = nil
		game.GameState.ModsNikkelMDraconFamiliarEquipped = storedGameState == nil or nil
	end
	if ophisStored then
		game.StoredGameState.EquippedFamiliar = nil
		game.StoredGameState.ModsNikkelMDraconFamiliarEquipped = true
	end
	if ophisEquipped and storedGameState ~= nil then
		-- The temporary Trial selection expires when vanilla discards the snapshot
		game.StoredGameState.ModsNikkelMDraconFamiliarTrialEquipped = true
	end

	local result = base()
	game.GameState = gameState
	game.StoredGameState = storedGameState

	return result
end)
