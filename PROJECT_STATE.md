# Project State

## Current status

**Phase:** Project foundation / pre-prototype  
**Playable build:** None yet  
**Last updated:** 2026-12-20

The GitHub repository exists and currently contains the original README plus the project foundation documents being prepared on the `chatgpt/project-foundation` branch.

## Repository and collaboration

- Repository: `igurren/BlackCloverCivilization`
- Stable branch: `main`
- Foundation work branch: `chatgpt/project-foundation`
- GitHub Desktop has been used to clone the repository locally.
- ChatGPT's GitHub connector has verified read/write access.
- Claude's GitHub integration has verified read access, but a branch-creation attempt returned `403 Resource not accessible by integration`. Do not assume Claude can write to GitHub.
- The repository is the shared source of truth. Assistants should work on separate branches when they have write access; do not overwrite each other's work.

## Existing implementation

No Roblox gameplay implementation has been created yet.

| Area | Status |
|---|---|
| Game design | Foundation document in progress |
| Character generation | Not implemented |
| Genetics / inheritance | Not implemented |
| Aging | Not implemented |
| Automatic age-15 grimoire assignment | Not implemented |
| Magic | Not implemented |
| Sword combat | Not implemented |
| Kingdom spawns | Not implemented |
| Data saving | Not implemented |
| World map | Not implemented |

## Confirmed technical direction

- Roblox Luau.
- Modular systems.
- Server-authoritative gameplay.
- Secure remotes with server validation.
- DataStore persistence.
- Incremental implementation and Studio testing.
- Prototype uses placeholder assets and a small map.

## Immediate next steps

1. Review and approve the foundation documents.
2. Merge the approved foundation branch into `main`.
3. Decide the Roblox Studio project synchronization approach (for example, whether to use Rojo).
4. Create the smallest project structure needed for the first playable prototype.
5. Implement and test the prototype systems in small increments.

## Important working rules

- Do not claim a feature is implemented until it exists and has been tested.
- Do not silently remove, reinterpret, or replace confirmed game requirements.
- Do not introduce the age-15 ceremony or NPC visit; age-15 grimoire assignment is automatic.
- Keep `PROJECT_STATE.md` current when implementation status changes.
- Record significant approved design changes in `DECISIONS.md`.
- If a requirement is ambiguous, ask before making a consequential design choice.
