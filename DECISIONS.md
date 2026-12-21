# Design Decisions

This file records decisions that are confirmed and should not be changed without the user's approval.

## Confirmed decisions

### D-001 — Game identity
Black Clover Civilization is a Roblox civilization RPG combining SuperNations-style civilization/social gameplay with Rogue Lineage-inspired skill-based combat and progression.

### D-002 — Four kingdoms
The four major kingdoms are Clover, Diamond, Heart, and Spade.

### D-003 — Age-15 grimoire assignment is automatic
When a character reaches age 15, the game automatically grants a grimoire and assigns a magic attribute.

**Explicit exclusions:** no ceremony, no NPC visit, no scheduled event, and no required player interaction to receive it.

### D-004 — Age is not power
Aging unlocks opportunities and progression systems. Characters do not automatically become powerful merely because they are older.

### D-005 — Families and clans are distinct from kingdoms
Kingdom, family/clan, squad/organization, and individual character are separate concepts. Canon families and player-created families should be able to coexist.

### D-006 — Genetics and legacy matter
Character traits and bloodlines matter. Descendants should inherit randomized combinations of traits, with room for dominant/recessive traits, rare mutations, and exceptional outcomes. Inheritance must not be fully deterministic.

### D-007 — Combat must reward skill
Combat should include active actions such as blocking, parrying, dodging, combos, weapons, and magic. Weapon-focused characters must remain viable.

### D-008 — Devil contracts are rare discoveries
Devil contracts should be discovered through play and carry meaningful consequences. They are not ordinary shop purchases.

### D-009 — Civilization systems are part of the long-term vision
The long-term game includes player settlements, resources, jobs, organizations, politics, warfare, and territory.

### D-010 — Death and descendants have lasting consequences
Death may be permanent for an individual character, while family legacy continues through descendants. Exact rules are not yet finalized.

### D-011 — Build the prototype before expanding
The first prototype is limited to four kingdom spawn locations, basic character generation/genetics, aging, automatic age-15 grimoire and Fire magic, basic sword combat, and saving.

### D-012 — Technical direction
Use Roblox Luau, modular architecture, server-authoritative gameplay, secure remotes, DataStore persistence, and incremental testing.

## Open decisions — do not assume

The following details are intentionally unresolved and require discussion or testing:
- Game-age speed and how often character age advances.
- Exact genetic traits, inheritance formulas, ranges, and rarity weights.
- How magic attributes are selected and how much genetics affects assignment.
- Initial Fire spells and their exact behavior.
- Exact sword combat input, animations, damage, and timing.
- Data schema details and character slot rules.
- Whether/how to use Rojo for syncing Roblox Studio with GitHub.
- Exact death, permadeath, inheritance, and new-player protection rules.
- World scale, map layout, kingdom borders, and travel times.
- Political leadership, war, and territory rules.

## Change process

If a proposed change affects a confirmed decision:
1. Explain the proposed change and why it may help.
2. Identify the affected decision number.
3. Wait for the user's explicit approval.
4. Update this file and the relevant design document after approval.
