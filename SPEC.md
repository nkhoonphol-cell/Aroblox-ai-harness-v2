# LIVING GAME ARCHITECTURE — MULTI-DIMENSION TRAIN EXTRACTION (ROBLOX)

*(Living guide: evolve mechanics freely; keep performance and server-authority invariants intact.)*

## Core Concept
- **Server Size:** Up to 8 players per server.
- **Core Loop:** Lobby Station -> Select destination at War Table -> Pull Departure Lever -> Train warps via transition tunnel -> Complete objectives / gather loot before dock timer expires -> Return to train or get stranded -> Stranded players input SOS stratagem sequence so friends can warp their own train in to rescue them.
- **Monetization:** Cosmetic vehicle skins (e.g., Basic Train, Spaceship, Cyber Express) via Gamepasses, Skin Crates, and Add-ons (horn SFX, warp VFX). Strictly non-Pay-to-Win.

## Core Performance & Stability Invariants
- **Single-Server Multi-Dimension:** Space Lobby and Dimension zones 3,000-5,000 studs apart with `StreamingEnabled = true`.
- **Anchored Train Locomotion:** Trains remain `Anchored = true`. Capture passengers via `workspace:GetPartsInPart(InteriorZone)` and relocate via `:PivotTo()` -> Tunnel Zone (5-10s client VFX) -> destination `DockSlot`.
- **Functional Core / Visual Shell (Skins):** All vehicle skins share identical local offsets for `PrimaryPart`, `InteriorZone`, `WarTable`, `DepartureLever`, `DoorSwitch`, and `TrainHorn`. Visual shells are `Anchored = true`, `CanCollide = false`.
- **Helldivers-Style Controls & Events:** Directional input sequences (`W/A/S/D` or Arrow keys) for SOS flare, emergency doors, and interactive objectives. Server-driven dimension hazards (Ion Storm, Meteor Shower, Time Warp) and server-wide Major Orders.

## Workspace Zone Layout (Convention)
- `Workspace/Lobby/` — Shared starting station
- `Workspace/_Templates/` — Tagged prefab templates (`DockSlot`, `TunnelSlot`, `HazardZone`, `TrainCore`) — auto-moved to `ServerStorage` at runtime by `Boot.server.luau`
- `Workspace/Dimensions/<DimensionName>/` — Individual dimension maps (3,000-5,000 studs apart)
- `Workspace/Skins/<SkinName>/` — Vehicle cosmetic shells
- `Workspace/_Sandbox/<MemberName>/` — Unrestricted personal experimentation zone

## Standard Log Tags
- Side: `#server`, `#client`, `#shared`, `#studio`
- System: `#warp`, `#timer`, `#sos`, `#stratagem`, `#skin`, `#event`, `#ui`, `#net`
