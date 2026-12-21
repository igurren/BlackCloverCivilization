# Black Clover Civilization — Game Design

## 1. High concept

**Black Clover Civilization** is a Roblox multiplayer civilization RPG inspired by the large-scale civilization and social progression of SuperNations, combined with the skill-based combat and character progression feel of Rogue Lineage.

Players are born into a world divided among four kingdoms. They grow older, develop physical and mental traits, train, form families and organizations, discover magic, build influence, and take part in the changing political and territorial life of the world.

The game should create memorable player stories through inherited traits, personal choices, social relationships, exploration, conflict, and consequences. It should not become a linear obby or a menu-driven simulator.

## 2. Core design principles

- **Player stories first:** systems should create meaningful interactions and stories between players.
- **Age unlocks opportunity, not automatic power:** becoming older opens progression opportunities, but strength comes from training, mastery, discoveries, equipment, and decisions.
- **No forced ceremony:** at age 15, the character automatically receives their grimoire and magic attribute. There is no ceremony, NPC visit, appointment, or scheduled event.
- **Skill matters:** combat should reward timing, positioning, awareness, and practice rather than only larger stats.
- **The world is shared:** kingdoms, settlements, organizations, families, and wars should affect the same persistent world.
- **Consequences matter:** death, reputation, inheritance, property, and political choices should have lasting effects, while protections prevent new players from being unfairly crushed.
- **Build incrementally:** implement and test small playable systems before expanding the world or content.

## 3. World and kingdoms

The world is divided into four major kingdoms:
- Clover Kingdom
- Diamond Kingdom
- Heart Kingdom
- Spade Kingdom

Each kingdom should eventually have a recognizable capital, smaller villages, wilderness, resource areas, training locations, dungeons, and hidden locations. Kingdoms are political/civilization identities, not interchangeable names for player families.

The first playable prototype should use simple spawn areas for all four kingdoms. A detailed world map is deliberately out of scope until the basic systems work.

### World locations (planned)
- Capitals and villages
- Forests, mountains, rivers, and other wilderness
- Training grounds
- Resource-gathering areas
- Dungeons and dangerous exploration areas
- Hidden locations and discovery spaces
- Player-created settlements and clan/family properties

## 4. Identity and social structure

Keep these concepts distinct in code and game rules:

- **Kingdom:** a major political territory (Clover, Diamond, Heart, or Spade).
- **Family / clan:** a bloodline or player-created family identity. Canon families and player-created families may coexist.
- **Squad / organization:** a group formed around a purpose, such as a Magic Knights squad, guild, mercenary company, or private army.
- **Individual:** one character with their own age, attributes, history, skills, relationships, and reputation.

Players should be able to form families and clans. Family trees and descendants are important long-term systems.

## 5. Character generation and genetics

Character generation should produce a character with a mixture of inherited and randomized traits. Genetics should influence possibilities without making outcomes completely deterministic.

Potential inherited traits include:

### Physical traits
- Height and build
- Strength and endurance
- Appearance
- Lifespan

### Mental and learning traits
- Intelligence
- Discipline
- Learning rate
- Mana sensitivity
- Magical potential

### Magical traits
- Mana capacity
- Mana control
- Affinity or compatibility
- Rare inherited abilities

### Inheritance rules (planned)
- Children receive randomized combinations of traits from their parents.
- Dominant and recessive traits may influence inheritance.
- Rare mutations and unusual combinations can occur.
- Common families can occasionally produce exceptional descendants.
- Family history should matter, but no family should guarantee a specific result every time.

The exact trait list, formulas, rarity weights, and balance values are not finalized. They should be configurable and tested rather than hard-coded across many scripts.

## 6. Aging and life stages

Aging is a progression framework. It should unlock opportunities and systems, not automatically grant combat power.

Proposed life stages (initial design targets; configurable):
- **Ages 0–5:** childhood, family context, protected introduction.
- **Ages 6–10:** basic development and early activities.
- **Ages 11–14:** training and preparation.
- **Age 15:** automatic grimoire and magic-attribute assignment.
- **Ages 16–18:** spell development and focused training.
- **Ages 19–25:** advanced progression and organization opportunities.
- **Age 26+:** mastery, leadership, teaching, and legacy opportunities.

Age speed and stage thresholds must be configurable. The final real-time-to-game-time pacing is not yet decided.

### Age 15 rule — confirmed
When the character reaches age 15, the game automatically grants the character a grimoire and assigns their magic attribute. This must happen through the game's progression logic without requiring the player to visit an NPC, attend a ceremony, wait for a scheduled event, or press a special interaction prompt.

## 7. Grimoires and magic

The age-15 milestone grants a grimoire and magic attribute automatically. The specific attribute and progression potential may be influenced by character generation, bloodline, and game rules, but the final assignment algorithm is not yet specified.

Planned magic attributes include:
- Fire
- Water
- Wind
- Earth
- Lightning
- Spatial
- Steel
- Plant
- Shadow
- Light
- Time
- Gravity

This is an illustrative planned list, not a final launch roster.

Each attribute should have its own spell progression and identity. Spell access should be earned through a combination of age, mastery, training, discoveries, quests, rare conditions, and possibly genetics. Stronger or unusual evolutions should sometimes be discovered through play rather than simply selected from a menu.

The first prototype should implement **Fire magic only**, with a small number of basic spells or a simple test ability. Expand the attribute roster only after the underlying magic architecture is proven.

## 8. Training and mastery

Training should support multiple disciplines:
- Sword, spear, daggers, axes, and hand-to-hand combat
- Mana control, reinforcement, and sensing
- Magic mastery
- Physical conditioning

A proposed mastery ladder is:
1. Beginner
2. Intermediate
3. Advanced
4. Expert
5. Master

Training may come from NPC trainers or other players. Players should eventually be able to teach other players, creating social value for experienced characters. The exact training activities and progression rates remain to be designed.

## 9. Combat

Combat should be skill-based and responsive. Planned elements:
- Blocking
- Parrying
- Dodging
- Combos
- Weapon attacks
- Magic attacks
- Mana and stamina management
- Cooldowns and recovery windows

Sword and other weapon-focused characters must remain viable; magic should not make non-magic combat irrelevant.

Combat architecture must be server-authoritative. The server validates important actions, damage, cooldowns, and state changes. The client may handle input and responsive presentation, but must not be trusted to decide damage or grant progression.

The initial prototype should focus on a basic sword combat loop before adding a large collection of weapons and spells.

## 10. Devil contracts

Devil contracts should be rare discoveries, not ordinary shop purchases. Potential discovery routes include hidden locations, dungeons, world events, and other difficult conditions.

A contract may involve requirements, negotiation, or a challenge and should grant unusual abilities with meaningful consequences. Exact contract rules and consequences are not yet finalized.

## 11. Organizations and player paths

Potential player paths include:
- Magic Knights and kingdom squads
- Rogues and independent explorers
- Guilds and mercenary groups
- Private armies
- Royalty, noble houses, and political leadership
- Trainers and specialists

Magic Knights should eventually have squad ranks, missions, captains, and kingdom responsibilities. Rogues may explore, hunt, steal, or become wanted. These are planned systems, not prototype requirements.

## 12. Civilization and economy

Planned civilization systems include:
- Gathering and resource processing
- Homes, properties, and family/clan bases
- Settlements and defensive structures
- Farms and businesses
- Jobs such as farmer, blacksmith, merchant, miner, builder, soldier, and trainer
- Territory ownership and development

Premade cities and locations should coexist with player-created settlements. The first prototype does not need a functioning economy.

## 13. Politics and warfare

Long-term civilization gameplay should include governments and leadership, alliances, wars, territory capture, and consequences for political decisions. Kingdoms and organizations should have reasons to cooperate, compete, and negotiate.

The exact leadership model, war rules, territory rules, and victory conditions are not yet decided.

## 14. Death, legacy, and protection

Death should have meaningful consequences and may be permanent for a character. The family and world should continue: descendants may inherit traits and potentially wealth, property, or reputation. Some possessions or progress may be lost.

The exact permadeath and inheritance rules require careful design and testing. New-player protections and safe areas are needed so that early characters are not immediately destroyed by established players.

Do not implement permanent character deletion until the save system, recovery rules, and player-facing explanation have been tested.

## 15. First playable prototype (v0.1)

The first prototype should be deliberately small:

1. Four simple kingdom spawn locations.
2. Character creation with a basic set of genetic traits.
3. A working age value and configurable aging system.
4. Automatic grimoire and Fire magic assignment at age 15.
5. Basic sword combat.
6. Persistent saving and loading for the prototype's character data.

Use placeholder geometry and simple effects. Do not spend time building a detailed map, a large spell roster, full political systems, or polished assets before the core loop is playable.

## 16. Technical direction

- Roblox platform and Luau.
- Modular, clearly named systems with defined responsibilities.
- Server-authoritative gameplay and validation of client requests.
- Secure RemoteEvents/RemoteFunctions; never trust client-provided damage, currency, age, inventory, or progression.
- DataStore persistence with safe handling for failures and schema changes.
- Reusable configuration for tuning age pacing, trait ranges, and progression.
- Test each feature in Roblox Studio before expanding it.
- Keep design decisions and current project status documented in the repository.

The implementation layout is a proposal and may be refined as the project grows. Do not create empty folders or speculative systems merely to make the project look larger.
