local animationsFile = rom.path.combine(rom.paths.Content(),
	"Game\\Animations\\Model\\Enemy_DragonBurrower_Animation.sjson")

local addAnimations = {
	{
		Name = "ModsNikkelMHadesBiomesSnakeFamiliar_Idle",
		InheritFrom = "Enemy_DragonBurrower_Idle",
		GrannyAnimationSpeed = 0.75,
		Blends = {
			{
				BlendTransitionFrom = "ModsNikkelMHadesBiomesSnakeFamiliar_RangedPostFire",
				Duration = 8,
			},
			{
				BlendTransitionFrom = "ModsNikkelMHadesBiomesSnakeFamiliar_VictoryRecovery",
				Duration = 8,
			},
			{
				BlendTransitionFrom = "ModsNikkelMHadesBiomesSnakeFamiliar_Pet",
				Duration = 40,
			},
		},
	},
	{
		Name = "ModsNikkelMHadesBiomesSnakeFamiliar_VictoryRecovery",
		InheritFrom = "EnemyDragonBurrowerBaseAnimation",
		GrannyAnimation = "BoneDracon_Base_AttackRange_C_00",
		GrannyAnimationSpeed = 0.7,
		ChainTo = "ModsNikkelMHadesBiomesSnakeFamiliar_Idle",
		Sound = "/SFX/Enemy Sounds/RangedBurrower/EmoteAttacking",
		Frames = {
			{ Frame = 0,  FrameSpeed = 0 },
			{ Frame = 50, FrameSpeed = 1 },
		},
		Blends = {
			{
				BlendTransitionFrom = "ModsNikkelMHadesBiomesSnakeFamiliar_Idle",
				Duration = 8,
			},
			{
				BlendTransitionFrom = "BlendTransitionFromAll",
				Duration = 8,
			},
		},
	},
	{
		Name = "ModsNikkelMHadesBiomesSnakeFamiliar_RangedPostFire",
		InheritFrom = "Enemy_DragonBurrower_RangedPostFire",
		ChainTo = "ModsNikkelMHadesBiomesSnakeFamiliar_Idle",
	},
	{
		Name = "ModsNikkelMHadesBiomesSnakeFamiliar_RangedFire_Triple",
		InheritFrom = "EnemyDragonBurrowerBaseAnimation",
		GrannyAnimation = "BoneDracon_Base_AttackRange_C_00",
		ChainTo = "ModsNikkelMHadesBiomesSnakeFamiliar_RangedPostFire",
		Sound = "/SFX/Enemy Sounds/RangedBurrower/EmoteAttacking",
		Frames = {
			{ Frame = 0,  FrameSpeed = 0 },
			{ Frame = 4,  FrameSpeed = 1 },
			{ Frame = 15, Sound = "/SFX/Enemy Sounds/RangedBurrower/EmoteAttacking" },
			{ Frame = 30, Sound = "/SFX/Enemy Sounds/RangedBurrower/EmoteAttacking" },
			{ Frame = 50, FrameSpeed = 0 },
		},
	},
	{
		Name = "ModsNikkelMHadesBiomesSnakeFamiliar_Pet",
		InheritFrom = "EnemyDragonBurrowerBaseAnimation",
		GrannyAnimation = "BoneDracon_Base_AttackRange_C_00",
		GrannyAnimationSpeed = 0.15,
		ChainTo = "ModsNikkelMHadesBiomesSnakeFamiliar_Idle",
		Frames = {
			{ Frame = 0,  FrameSpeed = 0 },
			{ Frame = 4,  FrameSpeed = 1 },
			{ Frame = 18, FrameSpeed = 0 },
		},
		Blends = {
			{
				BlendTransitionFrom = "BlendTransitionFromAll",
				Duration = 24,
			},
		},
	},
	{
		Name = "ModsNikkelMHadesBiomesSnakeFamiliar_Unburrow",
		InheritFrom = "Enemy_DragonBurrower_Unburrow",
		CreateAnimation = "ModsNikkelMHadesBiomesSnakeFamiliar_BurrowFxIn",
	},
	{
		Name = "ModsNikkelMHadesBiomesSnakeFamiliar_Unburrow_NoDecal",
		InheritFrom = "Enemy_DragonBurrower_Unburrow",
		CreateAnimation = "ModsNikkelMHadesBiomesSnakeFamiliar_BurrowFxIn_NoDecal",
	},
	{
		Name = "ModsNikkelMHadesBiomesSnakeFamiliar_MapMarker",
		InheritFrom = "Enemy_DragonBurrower_Idle",
		Scale = 2.3,
		GrannyRotationX = 25,
		OffsetX = 4,
		OffsetZ = 22,
		GrannyAnimationSpeed = 0,
		Enable3DShadow = false,
		Loop = false,
		HoldLastFrame = true,
		CancelOnOwnerMove = false,
		VisualFx = "BiomeMapMarkerMoveDust",
		VisualFxDistanceMin = 30,
		VisualFxDistanceMax = 60,
		Frames = {
			{ Frame = 0,  FrameSpeed = 0 },
			{ Frame = 93, FrameSpeed = 1 },
		},
	},
	{
		Name = "ModsNikkelMHadesBiomesSnakeFamiliar_MapMarkerBase",
		GrannyModel = "CatMarker_Mesh",
		GrannyAnimation = "MelMarker_Base_Idle_C_00",
		Color = { Red = 0.72, Green = 1.0, Blue = 0.8 },
		GrannyRotationX = 25,
		GrannyAnimationSpeed = 0,
		HoldLastFrame = true,
		CancelOnOwnerMove = false,
		Enable3DShadow = false,
		VerticalMaskInModelSpace = true,
		ReverseVerticalMaskInModelSpace = true,
		-- Cut just above the wooden top so the mask does not remove its surface
		Frames = {
			{ Frame = 0, VerticalMask = 0.2 },
		},
	},
}

sjson.hook(animationsFile, function(data)
	mod.AddTableKeysSkipDupes(data.Animations, addAnimations, "Name")
end)
