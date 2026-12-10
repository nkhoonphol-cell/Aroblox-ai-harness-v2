--!strict
-- Single Source of Truth for Remotes & CollectionService Tags.
-- Boot.server.luau auto-creates every RemoteEvent listed here.
-- harness/gate.py validates literal Remote/Tag references against this file.

local Contracts = {
	Remotes = {
		SelectDimension = "SelectDimension",
		RequestDeparture = "RequestDeparture",
		ToggleDoorLock = "ToggleDoorLock",
		TriggerHorn = "TriggerHorn",
		TriggerSOS = "TriggerSOS",
		DimensionEvent = "DimensionEvent",
		SetStanceState = "SetStanceState",
		SetSprintState = "SetSprintState",
		SetSlowWalkState = "SetSlowWalkState",
		UpdateHeadLook = "UpdateHeadLook",
	},

	Tags = {
		DockSlot = "DockSlot",
		TunnelSlot = "TunnelSlot",
		TrainRoot = "TrainRoot",
		InteriorZone = "InteriorZone",
		WarTable = "WarTable",
		DepartureLever = "DepartureLever",
		DoorSwitch = "DoorSwitch",
		TrainHorn = "TrainHorn",
		HazardZone = "HazardZone",
	},
}

return table.freeze(Contracts)
