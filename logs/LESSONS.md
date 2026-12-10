# Lessons Learned (Auto-Read via `python harness/mem.py find <kw>`)
# Keep <= 40 concise 1-line rules. Add via `mem.py close-bug --lesson "..."`.

- [Warp] Keep trains Anchored = true and relocate via :PivotTo(), never SetPrimaryPartCFrame or real-time physics (SEED)
- [Warp] Capture passengers via workspace:GetPartsInPart(InteriorZone) before :PivotTo() so riders warp together (SEED)
- [Timer] Store every task.spawn/task.delay thread per train/player and call task.cancel() on reset/leave to prevent ghost timers (SEED)
- [Contracts] Register every RemoteEvent and CollectionService Tag in src/shared/Contracts.luau before referencing it in Server or Client code (SEED)
- [Skins] Keep PrimaryPart, InteriorZone, and prompt anchors at identical offsets across all skins; swap visual shell only (SEED)
