# Development Tasks

## Phase 0 — Foundation
- [x] Foundation design and decision documents are present on `main`.
- [x] Create an initial Rojo-compatible project layout on an implementation branch.
- [ ] Confirm the local Studio synchronization workflow and test it.

## Phase 1 — Minimal Roblox project
- [x] Add project mapping and server/shared script entry points.
- [x] Add server-generated placeholder pads and spawn locations for four kingdoms.
- [x] Add random kingdom assignment and spawn selection to character profiles.
- [ ] Sync into Roblox Studio and verify a player spawns in the assigned kingdom.
- [ ] Verify all four kingdom locations in a multiplayer Studio test.

## Phase 2 — Character data and genetics
- [x] Add a versioned initial character profile schema.
- [x] Add configurable initial physical, mental, and magical-potential traits.
- [x] Add server-side randomized trait generation.
- [ ] Verify generated characters receive valid traits in Studio.
- [ ] Add parent-based inheritance in a later milestone; it is not required for this first-generation prototype.

## Phase 3 — Aging
- [x] Add configurable age and game-year progression.
- [x] Store age progress in the character profile.
- [ ] Test age progression and boundary values in Studio.

## Phase 4 — Automatic grimoire and first magic
- [x] Add automatic grimoire assignment when age reaches 15.
- [x] Assign the prototype Fire attribute automatically, without NPC or ceremony.
- [ ] Verify the milestone and persistence in Studio.
- [ ] Add a usable Fire test ability after the initial data milestone is verified.

## Phase 5 — Basic sword combat
- [x] Add a Training Sword tool and client input relay.
- [x] Validate equipped tool, target, range, cooldown, and damage on the server.
- [ ] Test with two Studio clients and review edge cases.

## Phase 6 — Persistence
- [x] Add DataStore load/save and schema version guard.
- [ ] Test in a published test experience with Studio API access enabled.
- [ ] Test repeated joins/leaves and simulated save/load failures.

## Phase 7 — Prototype validation
- [ ] Complete a new-character-to-age-15 test.
- [ ] Test all four kingdom spawns.
- [ ] Test sword combat with multiple clients.
- [ ] Test save/load across sessions.
- [ ] Fix blockers and record only verified results in `PROJECT_STATE.md`.

## Later phases — Not part of v0.1
- Parent-based genetics, family trees, descendants, and inheritance.
- Expanded magic attributes, spells, and evolutions.
- More weapons, parrying, dodging, combos, and advanced combat.
- Training and mastery systems.
- Devil contracts and discovery content.
- Magic Knights, squads, guilds, rogues, and organizations.
- Jobs, gathering, crafting, businesses, properties, and settlements.
- Kingdom leadership, politics, alliances, wars, and territory.
- Permadeath, legacy, inheritance, and new-player protection.
- Expanded world, dungeons, hidden locations, NPCs, and polished assets.

These systems remain part of the long-term vision. They are intentionally not implemented before the v0.1 core loop is verified.
