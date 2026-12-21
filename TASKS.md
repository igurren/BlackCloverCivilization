# Development Tasks

This roadmap starts with a small playable prototype. Tasks should be completed and tested in order unless a dependency requires a change.

## Phase 0 — Foundation

- [ ] Review `GAME_DESIGN.md`.
- [ ] Review and approve `DECISIONS.md`.
- [ ] Merge the foundation pull request into `main`.
- [ ] Choose and document the Roblox project synchronization workflow.
- [ ] Confirm the initial Roblox Studio place and test workflow.

**Exit condition:** The design foundation is approved, the repository workflow is clear, and the team can safely edit and test project files.

## Phase 1 — Minimal Roblox project

- [ ] Create the minimum project structure needed for the prototype.
- [ ] Establish server and client script entry points.
- [ ] Add shared configuration and shared type definitions where useful.
- [ ] Add a simple test place with four clearly labeled kingdom spawn areas.
- [ ] Verify that a player can join and spawn in the correct selected kingdom.

**Exit condition:** A player can join the test place and spawn at one of the four kingdom locations.

## Phase 2 — Character data and genetics

- [ ] Define a versioned character data schema.
- [ ] Define the initial small set of physical, mental, and magical-potential traits.
- [ ] Implement server-side character generation.
- [ ] Implement reproducible/testable trait generation using configurable ranges and weights.
- [ ] Add basic family/parent data fields only when needed by the first inheritance test.
- [ ] Test that generated characters receive valid trait values.

**Exit condition:** New characters receive valid generated data and the server owns the authoritative result.

## Phase 3 — Aging

- [ ] Define configurable game-age progression.
- [ ] Store character age and the data needed to advance it.
- [ ] Implement server-side age advancement.
- [ ] Add tests for age boundaries and save/load behavior.
- [ ] Ensure age stages unlock opportunities but do not grant free combat mastery.

**Exit condition:** Character age advances reliably and can be tested at boundary values.

## Phase 4 — Automatic grimoire and first magic

- [ ] Define the grimoire and magic-attribute data model.
- [ ] Implement automatic assignment when a character reaches age 15.
- [ ] Ensure assignment does not require an NPC, ceremony, scheduled event, or player interaction.
- [ ] Ensure assignment happens once and is saved safely.
- [ ] Implement a basic Fire magic test ability.
- [ ] Validate magic use on the server.

**Exit condition:** A test character reaching age 15 automatically receives a saved grimoire and Fire attribute, without a ceremony or NPC visit.

## Phase 5 — Basic sword combat

- [ ] Define server-owned combat state and configuration.
- [ ] Implement basic sword equip and attack flow.
- [ ] Validate attack range, cooldown, target, and damage on the server.
- [ ] Add basic health and damage handling.
- [ ] Test multiplayer behavior and common exploit attempts.
- [ ] Keep sword combat useful alongside the first magic ability.

**Exit condition:** Two players can test basic sword combat reliably in a multiplayer Studio session.

## Phase 6 — Persistence

- [ ] Implement DataStore save/load for the prototype character schema.
- [ ] Handle failed loads and saves without silently overwriting good data.
- [ ] Add schema versioning and a safe migration strategy.
- [ ] Test repeated joins, leaves, and simulated failures.
- [ ] Verify that age, genetics, kingdom, grimoire, and magic data persist.

**Exit condition:** Prototype character data survives rejoining and failure cases are handled safely.

## Phase 7 — Prototype validation

- [ ] Run a full new-character-to-age-15 test.
- [ ] Test all four kingdom spawn locations.
- [ ] Test sword combat with multiple clients.
- [ ] Test save/load across sessions.
- [ ] Fix blockers before adding more content.
- [ ] Update `PROJECT_STATE.md` with actual tested results.

**Exit condition:** The v0.1 prototype is playable and its core systems have been verified.

## Later phases — Not part of v0.1

- Expanded magic attributes, spells, and evolutions.
- Deeper genetics, family trees, descendants, and inheritance.
- More weapons, parrying, dodging, combos, and advanced combat.
- Player training and mastery systems.
- Devil contracts and discovery content.
- Magic Knights, squads, guilds, rogues, and organizations.
- Jobs, gathering, crafting, businesses, properties, and settlements.
- Kingdom leadership, politics, alliances, wars, and territory.
- Permadeath, legacy, inheritance, and new-player protection.
- Expanded world, dungeons, hidden locations, NPCs, and polished assets.

These later systems should not be started until the prototype demonstrates a stable foundation.
