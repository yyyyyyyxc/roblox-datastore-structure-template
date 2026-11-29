export type WeaponUpgradeData = {
	MasteryXP: number,
	Level: number,
	EquippedScope: string,
	EquippedBarrel: string,
	EquippedMagazine: string,
}

export type InventoryData = {
	Skins: { [string]: boolean },
	Knives: { [string]: boolean },
	Gloves: { [string]: boolean },
	Traces: { [string]: boolean },
	KillSounds: { [string]: boolean },
	Finishers: { [string]: boolean },
}

export type PlayerData = {
	
	Cash: number,
	PirateTokens: number,
	DuelTokens: number,

	
	AccountLevel: number,
	AccountXP: number,
	BattlePassLevel: number,
	BattlePassXP: number,
	HasPremiumPass: boolean,

	
	Stats: {
		Kills: number,
		Deaths: number,
		Headshots: number,
		Wins1v1: number,
		Losses1v1: number,
		TotalSpentCash: number,
		TotalSpentRobux: number,
	},

	
	Equipped: {
		PrimaryWeapon: string,
		SecondaryWeapon: string,
		Melee: string,
		Gloves: string,
		TraceEffect: string,
		KillSound: string,
		FinisherEffect: string,
	},

	
	WeaponUpgrades: { [string]: WeaponUpgradeData },


	Inventory: InventoryData,

	
	DailyRewards: {
		LastClaimTimestamp: number,
		StreakCount: number,
		AdventCalendarClaimed: { [number]: boolean },
	},

	
	TycoonData: {
		BaseLevel: number,
		UnlockedDropers: { [string]: boolean },
		CashMultiplier: number,
	},

	
	Settings: {
		AimAssistEnabled: boolean,
		AutoFireEnabled: boolean,
		PerformanceMode: boolean,
	}
}

local PlayerDataTemplate: PlayerData = {
	Cash = 500,
	PirateTokens = 0,
	DuelTokens = 5,

	AccountLevel = 1,
	AccountXP = 0,
	BattlePassLevel = 1,
	BattlePassXP = 0,
	HasPremiumPass = false,

	Stats = {
		Kills = 0,
		Deaths = 0,
		Headshots = 0,
		Wins1v1 = 0,
		Losses1v1 = 0,
		TotalSpentCash = 0,
		TotalSpentRobux = 0,
	},

	Equipped = {
		PrimaryWeapon = "DefaultSniper",
		SecondaryWeapon = "DefaultPistol",
		Melee = "DefaultKnife",
		Gloves = "DefaultGloves",
		TraceEffect = "StandardRed",
		KillSound = "DefaultGrading",
		FinisherEffect = "None",
	},

	WeaponUpgrades = {
		["DefaultSniper"] = {
			MasteryXP = 0,
			Level = 1,
			EquippedScope = "IronSight",
			EquippedBarrel = "Standard",
			EquippedMagazine = "Standard",
		}
	},

	Inventory = {
		Skins = { ["DefaultSniper"] = true },
		Knives = { ["DefaultKnife"] = true },
		Gloves = { ["DefaultGloves"] = true },
		Traces = { ["StandardRed"] = true },
		KillSounds = { ["DefaultGrading"] = true },
		Finishers = {},
	},

	DailyRewards = {
		LastClaimTimestamp = 0,
		StreakCount = 0,
		AdventCalendarClaimed = {},
	},

	TycoonData = {
		BaseLevel = 1,
		UnlockedDropers = { ["Dropper1"] = true },
		CashMultiplier = 1.0,
	},

	Settings = {
		AimAssistEnabled = true,
		AutoFireEnabled = false,
		PerformanceMode = false,
	}
}

return PlayerDataTemplate
