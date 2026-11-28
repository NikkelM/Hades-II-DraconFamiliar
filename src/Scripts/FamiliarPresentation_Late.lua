modutil.mod.Path.Context.Wrap.Static("FamiliarRecruitPresentation", function()
	-- To ensure the burrow decal plays correctly
	modutil.mod.Path.Wrap("SetAnimation", function(base, args)
		local familiar = game.ActiveEnemies[args.DestinationId]
		if familiar ~= nil and familiar.Name == "ModsNikkelMHadesBiomesSnakeFamiliar" and args.Name == familiar.BurrowAnimation then
			mod.SnakeFamiliarBurrowEffects(familiar, true)
		end

		return base(args)
	end)
end)

modutil.mod.Path.Context.Wrap.Static("BiomeMapPresentation", function()
	modutil.mod.Path.Wrap("SetAngle", function(base, args)
		local result = base(args)

		if args.Ids ~= nil and #args.Ids == 2 and game.MapState.FamiliarUnit ~= nil and game.MapState.FamiliarUnit.MarkerIdleAnimation == "ModsNikkelMHadesBiomesSnakeFamiliar_MapMarker" then
			local familiarId = args.Ids[2]
			game.SetThingProperty({
				DestinationId = familiarId,
				Property = "GrannyTexture",
				Value = game.MapState.FamiliarUnit.MarkerTexture,
			})
			if game.MapState.FamiliarUnit.MarkerBaseModel ~= nil then
				local angle = math.rad(args.Angle)
				local modelAngle = math.atan2(2 * math.sin(angle), math.cos(angle))
				local baseOffset = game.MapState.FamiliarUnit.MarkerBaseFacingOffset
				local baseId = game.SpawnObstacle({
					Name = "BlankObstacle3D",
					Group = "Combat_Menu_TraitTray_Backing",
					SortById = true,
					DestinationId = familiarId,
					Attach = true,
					OffsetX = baseOffset and baseOffset.X * math.cos(modelAngle),
					OffsetY = baseOffset and -baseOffset.Y * math.sin(modelAngle),
				})
				game.SetThingProperty({
					Property = "GrannyModel",
					Value = game.MapState.FamiliarUnit.MarkerBaseModel,
					DestinationId = baseId
				})
				game.SetAnimation({ Name = game.MapState.FamiliarUnit.MarkerBaseAnimation, DestinationId = baseId })
			end
		end

		return result
	end)
end)
