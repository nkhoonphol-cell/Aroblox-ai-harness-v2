--!strict
-- Central gameplay tunables (safe to adjust via MICRO edits).

local GameConfig = {
	MaxPlayers = 8,
	TunnelTravelSeconds = 6,
	DepartureCountdownSeconds = 5,
	DefaultDockTimeSeconds = 180,

	Dimensions = {
		Lobby = {
			DisplayName = "Main Station",
			DockTimeSeconds = 0, -- Unlimited stay at lobby
		},
		CyberZone = {
			DisplayName = "Neon Sector",
			DockTimeSeconds = 180,
		},
		VoidDesert = {
			DisplayName = "Void Sands",
			DockTimeSeconds = 150,
		},
	},

	Skins = {
		BasicTrain = {
			DisplayName = "Starter Rail",
			PriceRobux = 0,
			HornSoundId = "rbxassetid://0",
		},
		StarVoyager = {
			DisplayName = "Star Voyager Spaceship",
			PriceRobux = 299,
			HornSoundId = "rbxassetid://0",
		},
	},
}

return GameConfig
