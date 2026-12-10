# Architectural Decisions (ADR)

## [ADR-001] Single-Server Multi-Dimension with StreamingEnabled (2026-12-10)
- **Decision:** Space Lobby and Dimension zones 3,000-5,000 studs apart with `StreamingEnabled = true` instead of separate Sub-Places.
- **Why:** Supports up to 8 players visiting different dimensions or rescuing stranded friends with zero loading screens and low client RAM.

## [ADR-002] Anchored Trains + PivotTo + Tunnel Illusion (2026-12-10)
- **Decision:** Keep all trains anchored; relocate via `:PivotTo()` to a Tunnel Zone with client VFX, then to destination `DockSlot`.
- **Why:** Prevents physics lag and players sliding off moving trains while enabling friends to board any train reliably.

## [ADR-003] Rojo-First + Contracts.luau Single Source of Truth (2026-12-10)
- **Decision:** Manage all Luau scripts in `src/` via Rojo; centralize Remotes and CollectionService Tags in `src/shared/Contracts.luau` and enforce via `harness/gate.py`.
- **Why:** Eliminates cross-side naming typos, stops MCP Workspace-scan token spikes, and keeps Git as the sole code source of truth.

## [ADR-004] Hard vs Flexible Harness Boundaries (2026-12-10)
- **Decision:** Hard-enforce sync, security, deprecated APIs, contracts, and token caps; keep feature folder layout, cross-folder edits, and prototyping warnings flexible.
- **Why:** Prevents AI self-sabotage and infinite lint loops while letting every teammate work across code and 3D maps safely.

## [ADR-005] Intent+State Routing Over Hardcoded Keyword Triggers (2026-12-10)
- **Decision:** Route modes in `AGENTS.md` using pure English intent and conversation/project state conditions (`State-gated` `BUILD` and `LEARN`) instead of quoted Thai/English trigger word lists.
- **Why:** Prevents false triggers on casual replies, supports natural phrasing in any language, and keeps backend rules 100% English and token-lean.
