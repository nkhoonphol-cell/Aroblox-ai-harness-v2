# Roblox AI Harness v2 (Rojo-First, Multi-Dev, Token-Optimized)

> **⚠️ ALPHA / WORK IN PROGRESS:** This project is not 100% finished yet and is still under active development. Expect ongoing tuning, bugs, and changes across camera, movement, procedural R6 animations, and HUD systems.

A thin natural-language front-end backed by a deterministic zero-token Python engine (`harness/`).
Every teammate can build code, design 3D maps, and use AI/MCP with clear boundaries.

## Architecture At A Glance
- **Front-End (`AGENTS.md` + `.agents/playbooks/`):** Auto-routes by user intent and conversation state into `SETUP`, `RESUME`, `MICRO`, `PLAN`, `BUILD`, `FIX`, `LEARN`, `UNDO`, `SYNC`, or `ASK`.
- **Back-End Engine (`harness/`):**
  - `doctor.py` — Checks Python, Git, Rokit/Rojo/Selene/StyLua, Rojo port (`34872`), `default.project.json`, and Git hooks.
  - `gate.py` — 3-Tier validator: Hard Errors (deprecated APIs, client-server boundary, Selene errors, unregistered Remotes/Tags vs `Contracts.luau`) vs Soft Warnings (never block prototyping).
  - `ops.py` — Automatic pre-edit checkpoints, 1-command `undo`, active zone & Shared Core change detector, and safe Git `sync`.
  - `mem.py` — Zero-token log search, bug lifecycle, lesson distillation, auto-archiving, and ~100-token session `resume`.
  - `install_hooks.py` — Installs a fast Git pre-commit hook (`gate.py --staged --quick`).
- **Single Source of Truth (`src/shared/Contracts.luau`):** Central registry for all `Remotes` and `CollectionService` `Tags`. `Boot.server.luau` auto-creates Remotes from it (and moves `Workspace/_Templates` into `ServerStorage` at runtime), and `gate.py` verifies code against it.

## Team Rules (Everyone Can Do Everything)
1. **Code lives in Rojo (`src/` + Git):** Never edit or create Scripts via Roblox Studio MCP.
2. **3D Map lives in Studio (`Workspace`):** Use `CollectionService` tags from `STUDIO_TAGS.md`. Experiment freely inside `Workspace/_Sandbox/<YourName>/`.
3. **Shared Core transparency:** Anyone can edit `src/shared/`, `Boot`, `default.project.json`, `STUDIO_TAGS.md`, or `Workspace/Lobby` when needed—just declare it in `PLAN` and mention it when syncing.
4. **Work on your own Git branch (`dev/<name>`):** Sync/merge cleanly into `main` after Playtesting passes.
