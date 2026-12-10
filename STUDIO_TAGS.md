# STUDIO COLLECTIONSERVICE TAGS & ATTRIBUTES CONTRACT

Synced with `src/shared/Contracts.luau` (Single Source of Truth validated by `harness/gate.py`).
Builders can organize Models into any Workspace folder as long as these tags & attributes exist.

| Tag Name (`Contracts.Tags.*`) | Attached To | Required Attributes | Purpose |
| :--- | :--- | :--- | :--- |
| `DockSlot` | BasePart (`Anchored=true`, `CanCollide=false`) | `DimensionId` (string), `SlotIndex` (number) | Target CFrame where a train parks via `:PivotTo()` |
| `TunnelSlot` | BasePart (`Anchored=true`, `CanCollide=false`) | `SlotIndex` (number) | Holding CFrame during warp transition |
| `TrainRoot` | Model (`PrimaryPart` set) | `OwnerUserId` (number), `SkinId` (string) | Active player train root model |
| `InteriorZone` | BasePart (inside `TrainRoot`) | *(none)* | Bounding box for `GetPartsInPart` passenger capture |
| `WarTable` | BasePart / Model (inside `TrainRoot`) | *(none)* | ProximityPrompt anchor for Dimension Map UI |
| `DepartureLever` | BasePart / Model (inside `TrainRoot`) | *(none)* | ProximityPrompt anchor to trigger countdown & warp |
| `DoorSwitch` | BasePart / Model (inside `TrainRoot`) | *(none)* | ProximityPrompt anchor to open/close/lock doors |
| `TrainHorn` | BasePart / Model (inside `TrainRoot`) | *(none)* | ProximityPrompt anchor to broadcast horn SFX |
| `HazardZone` | BasePart (in Dimension) | `DimensionId` (string) | Volume for spawning dimension hazards |

## Remotes (`ReplicatedStorage/Remotes`)
- Registered in `src/shared/Contracts.luau` (`Contracts.Remotes`) and auto-created at runtime by `src/server/Boot.server.luau`.
