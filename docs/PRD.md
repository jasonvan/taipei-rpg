# Taipei Cozy-Strange RPG Vertical Slice PRD

## 1. Product Summary

This project is a Godot 4.x vertical slice for a Steam-first, SNES-inspired RPG set in Ximending, Taipei. The game is a loose EarthBound homage: cozy, strange, funny, heartfelt, and modern enough to support both casual sessions and longer play.

The slice follows three school friends whose routine MRT trip near Ximen Station goes subtly wrong. As they investigate shifts in the neighborhood's mood, they discover a hidden strange layer of Taipei that turns ordinary city details into playful RPG encounters.

The goal of this PRD is to define a buildable vertical slice, not the full game.

## 2. Target Experience

### 2.1 Player Promise

Players should feel like they are exploring a recognizable but gently surreal Taipei with friends. The game should reward curiosity, make ordinary city details feel magical, and deliver classic turn-based RPG satisfaction without demanding long uninterrupted sessions.

### 2.2 Tone

- Warm, odd, funny, and emotionally sincere.
- Teen cozy: suitable for a broad audience while allowing mild spookiness, school pressure, urban loneliness, and strange supernatural tension.
- Whimsy should come from everyday Taipei life being slightly wrong, not from random absurdity alone.

### 2.3 Creative Pillars

- **Taipei, lived in:** The world should include foods, transit habits, signage, school routines, shop culture, alleys, and public spaces that feel specific to Taipei.
- **Recognizable, not tourist-only:** Iconic locations and stores can appear, but the slice should not feel like a checklist of attractions.
- **Friends first:** Party banter, reactions, and small disagreements should make the trio feel like real school friends.
- **Classic RPG comfort:** Movement, menus, battle flow, items, and progression should be readable to players familiar with SNES RPGs.
- **Loose homage:** EarthBound influence should inform mood and system flavor, while story, setting, characters, and world identity remain original.

## 3. Audience And Platform

### 3.1 Primary Audience

- Players who enjoy cozy or quirky RPGs.
- Players nostalgic for classic SNES-era RPGs.
- Players interested in Taipei, Taiwanese culture, transit spaces, city exploration, and slice-of-life fantasy.

### 3.2 Primary Platform

The vertical slice is designed for Steam first.

Required input support:

- Keyboard.
- Game controller.

Mobile is a future design consideration. UI spacing, save flow, session length, and battle pacing should avoid choices that would make mobile adaptation unnecessarily difficult, but the first vertical slice does not need touch controls.

## 4. Vertical Slice Scope

### 4.1 Included

The vertical slice must include:

- One compact, polished Ximending neighborhood area.
- Ximen MRT station edge or transition space.
- One short main quest arc.
- Character setup where the player names all three starting friends and chooses a boy or girl presentation for each.
- Three playable school friends.
- Overworld exploration.
- NPC interaction.
- Dialogue system.
- Turn-based combat.
- Items and inventory.
- Basic party progression.
- City Mood system.
- Save anywhere plus autosave.
- One boss encounter against a mysterious transit spirit.
- Title, new game, pause/menu, save/load, and basic settings flows.

### 4.2 Not Included

The vertical slice does not need:

- A full game world map.
- The full game story.
- Mobile release support.
- Online features.
- Multiple save profiles beyond what is needed to test save/load.
- Final art, final music, or final localization.
- A complete economy or equipment system unless required for the slice.

## 5. Narrative Requirements

### 5.1 Setup

The story starts from the perspective of one designated main character. During new game setup, the player names all three starting friends and chooses a boy or girl presentation for each of them. The selected main character is introduced first, then meets or travels with the other two friends through or near Ximen Station after school. A familiar MRT routine becomes subtly wrong: signage changes, station announcements become personal, a platform path loops, or crowd flow no longer behaves naturally.

The group exits into Ximending and notices that the neighborhood's mood is shifting in visible and mechanical ways.

### 5.2 Main Slice Arc

The slice should follow this structure:

1. Introduce the main character first, then the three friends and their normal dynamic.
2. Trigger MRT weirdness near Ximen.
3. Let the player explore a compact Ximending area.
4. Introduce City Mood through NPC, audio, and encounter changes.
5. Send the party to investigate two to three local points of interest.
6. Escalate the strange transit influence.
7. Conclude with a transit-spirit boss fight.
8. End with a short resolution scene that hints at a larger supernatural Taipei.

### 5.3 Location Flavor

The Ximending slice should include a mix of:

- MRT station entrances or underground edges.
- Pedestrian street energy.
- Neon signs and dense storefronts.
- Snack stands or drink shops.
- Side alleys.
- Youth culture references such as arcades, fashion, music, street performance, or collectible shops.
- At least one recognizable Taipei/Ximending landmark-style space.

Real-world inspiration is encouraged, but the game should use fictionalized names for brands, stores, and characters unless explicit rights are secured.

## 6. Characters

### 6.1 Party Size

The vertical slice requires three playable party members.

### 6.2 Player Character Setup

Before the opening scene begins, the player must be able to:

- Enter a custom display name for each of the three starting characters.
- Choose a boy or girl presentation for each character independently.
- Confirm which character is the main character if implementation allows multiple protagonist choices, or clearly understand which one is the fixed protagonist if the first slice uses a fixed lead slot.

Character setup requirements:

- Custom names must appear in dialogue, menus, battle UI, save data, and any relevant system messages.
- Boy/girl presentation choices must update overworld sprites, battle portraits or sprites, and any character setup UI.
- Writing should avoid unnecessary gendered dialogue unless variants are intentionally authored.
- The main character must be the first character controlled or introduced in the story.
- The other two friends should still be fully playable party members with meaningful dialogue and combat roles.

### 6.3 Party Requirements

Each party member must have:

- A distinct personality.
- A distinct combat role.
- At least one overworld reaction style.
- At least one personal connection to Taipei daily life.
- At least one unique battle action.
- Dialogue presence during key scenes.

### 6.4 Suggested Party Roles

Default names and identities can change, but the slice should support these functional roles:

- **Balanced lead:** Reliable all-rounder with simple attacks, basic support, and grounded dialogue.
- **Clever tactician:** Status effects, analysis, timing tricks, or enemy-reading abilities.
- **Big-hearted wildcard:** Higher-risk attacks, emotional buffs, snack-based recovery, or strange improvisational skills.

## 7. Core Gameplay

### 7.1 Exploration

Exploration uses classic top-down RPG movement with modern responsiveness.

Requirements:

- Four-direction or eight-direction movement, chosen during implementation.
- Collision with map boundaries, props, and NPCs.
- Interact button for NPCs, objects, doors, signs, vending machines, and points of interest.
- Clear visual feedback for interactable elements.
- Map transitions between station edge, street, and interior or alley spaces.
- Short traversal loops that make the slice feel compact but not cramped.

### 7.2 Dialogue

The dialogue system must support:

- Speaker names.
- Dynamic player-provided character names.
- Localized text keys.
- Sequential dialogue lines.
- Branching choices for at least one optional interaction.
- Party member interjections.
- Triggered dialogue from map objects.
- Dialogue-driven quest state updates.

All visible text must be routed through localization-ready structures.

### 7.3 Combat

Combat is classic turn-based RPG combat with a "Classic Plus" feel.

Requirements:

- Party command selection.
- Enemy target selection.
- Basic attack.
- Character-specific abilities.
- Item use.
- Guard or equivalent defensive option.
- Run or escape option where appropriate.
- Turn order based on character/enemy stats.
- HP and a secondary ability resource, such as SP, Focus, or Nerve.
- Status effects.
- Enemy quirks and funny combat text.
- Simple timing flourish for at least one action type.
- Rolling-HP-style tension or equivalent delayed damage/healing feedback.

Combat should be readable and quick enough for casual play, but deep enough to support longer sessions.

### 7.4 Boss Battle

The vertical slice boss is a mysterious transit spirit connected to the MRT weirdness.

Boss requirements:

- Multi-phase or escalating behavior.
- At least one attack themed around transit, announcements, route confusion, delays, crowd movement, gates, or station signage.
- At least one interaction with City Mood.
- Combat text that mixes mystery, humor, and unease.
- Defeat should resolve the slice's immediate problem while implying a larger supernatural network beneath Taipei.

## 8. City Mood System

City Mood is the slice's signature system. It represents the neighborhood's current atmosphere and should affect both presentation and gameplay.

### 8.1 Required Mood States

The vertical slice should implement at least three mood states:

- **Normal:** Everyday Ximending energy.
- **Restless:** Crowds, signs, and encounters feel overstimulated or impatient.
- **Hushed:** Sound dampens, NPCs become sparse or uncanny, and transit weirdness becomes stronger.

Names can change, but each state must be mechanically and visually distinct.

### 8.2 Mood Effects

City Mood must visibly affect at least:

- NPC behavior or dialogue.
- Encounter flavor or enemy selection.
- Music or ambient audio layer.
- One combat modifier.

Possible combat modifiers:

- Restless increases speed or action volatility.
- Hushed increases supernatural enemy strength but improves defensive focus.
- Normal has no modifier or a mild recovery/stability bonus.

### 8.3 Mood Changes

Mood can change through:

- Story triggers.
- Entering specific map zones.
- Completing quest steps.
- Boss phase changes.

The vertical slice does not need a fully systemic simulation, but mood state should be data-driven and easy to expand.

## 9. Items And Inventory

### 9.1 Item Types

The slice must support:

- Recovery items.
- Status-curing or status-preventing items.
- At least one key item.
- At least one flavor item with optional dialogue or world interaction.

Food and drink items should be inspired by Taipei street food, convenience stores, tea shops, or school snacks. Item names may be fictionalized.

### 9.2 Inventory Requirements

- Items can be acquired from exploration, NPCs, shops, or quest rewards.
- Items can be used in battle where appropriate.
- Items can be used from the menu where appropriate.
- Key items are separated or clearly marked.
- Item descriptions use localized text keys.

## 10. Progression

The vertical slice should include light RPG progression.

Required:

- Party member levels or equivalent growth.
- Experience or quest-based progression.
- Stat changes that affect combat.
- Ability unlocks or at least one gained/improved action during the slice.

Optional:

- Simple equipment.
- Friendship or party synergy meter.
- City Mood-related passive bonuses.

Progression should be small enough to balance for a short slice.

## 11. Save And Load

### 11.1 Save Anywhere

The player can manually save from the pause/menu flow in most non-combat states.

Manual save should be disabled or deferred during:

- Active combat.
- Cutscenes that cannot be safely restored mid-line.
- Map transitions.
- Critical state changes where serialization would be unstable.

### 11.2 Autosave

Autosave should occur after:

- Major quest updates.
- Map transitions.
- Boss defeat.
- Important cutscenes.

### 11.3 Save Data

Save data must include:

- Current map and spawn position.
- Player-provided names for all three starting characters.
- Boy/girl presentation choices for all three starting characters.
- Main character identity or fixed lead slot state.
- Party stats and resources.
- Inventory and key items.
- Quest flags.
- City Mood state.
- Dialogue or interaction flags needed to prevent repeated rewards.
- Settings required for basic play continuity.

## 12. Input And UI

### 12.1 Input

Required actions:

- Move.
- Confirm/interact.
- Cancel/back.
- Open menu.
- Navigate menu.
- Battle command selection.
- Battle target selection.
- Pause.

Keyboard and controller mappings should be defined through Godot input actions rather than hardcoded checks.

### 12.2 UI Requirements

UI must support:

- Title screen.
- New game.
- Character naming and boy/girl presentation selection for all three starting characters.
- Continue/load.
- Pause menu.
- Party status.
- Inventory.
- Save.
- Settings.
- Dialogue box.
- Battle command menu.
- Target selection.
- Battle status display.
- City Mood presentation.

UI should be readable at Steam Deck scale and should avoid layout choices that would block future mobile adaptation.

## 13. Audio

Audio should reinforce the cozy-strange tone.

Requirements:

- Exploration music for Ximending.
- Mood-based music or ambience changes.
- Battle music.
- Boss music or boss phase layer.
- UI sound effects.
- Interaction sound effects.
- Transit-themed audio cues for MRT weirdness.

Audio implementation should allow layered or switchable stems for City Mood changes.

## 14. Localization

The vertical slice is written in English first and prepared for Traditional Chinese localization.

Requirements:

- All player-facing text must use localization keys.
- Dialogue text, item names, item descriptions, enemy names, ability names, UI labels, system messages, and combat text must be localizable.
- Player-provided names must be inserted through safe formatting tokens rather than concatenated into hardcoded strings.
- Text containers must allow expansion for Traditional Chinese and future languages.
- Hardcoded visible strings should be avoided outside debug-only contexts.

## 15. Godot-Facing Architecture Requirements

The implementation should favor data-driven content where practical.

### 15.1 Recommended Scene Categories

- Player controller scene.
- Party follower or party representation scene.
- Map scenes for Ximending areas.
- NPC scene.
- Interactable object scene.
- Dialogue UI scene.
- Battle scene.
- Battle actor UI scene.
- Menu UI scenes.
- Save/load UI scene.
- Audio manager scene or autoload.
- Game state manager or autoload.

### 15.2 Recommended Resource Categories

Use Godot resources, JSON, CSV, or another clear data format for:

- Characters.
- Character presentation variants.
- Enemies.
- Battle actions.
- Items.
- Dialogue entries.
- Quest flags.
- City Mood states.
- Encounters.
- Map metadata.
- Localization keys.

The exact format can be chosen during implementation, but content should not be locked into ad hoc hardcoded scripts.

### 15.3 State Management

The project should separate:

- Persistent save data.
- Player character setup data.
- Runtime-only scene state.
- Global progression flags.
- Current City Mood.
- Battle state.
- UI state.

Save/load should restore persistent state without requiring a full application restart.

## 16. Acceptance Criteria

The vertical slice is accepted when:

- A player can start a new game, name all three starting characters, choose boy/girl presentations for each, begin from the main character's perspective, meet the three friends, experience the MRT weirdness, explore Ximending, complete the main quest, defeat the transit-spirit boss, and reach the end-of-slice scene.
- Keyboard and controller both work for overworld, dialogue, menus, combat, and save/load.
- The player can manually save outside restricted states and load back into a valid playable state.
- Autosave occurs after key progression moments.
- City Mood visibly changes NPC behavior or dialogue, encounter flavor, audio, and at least one combat modifier.
- Combat includes party commands, enemy targeting, items, status effects, character abilities, and a boss encounter.
- All visible player-facing text is localization-ready.
- The slice runs as a Godot 4.x desktop build target suitable for Steam testing.

## 17. Test Plan

### 17.1 End-To-End Slice Test

Start a new game, complete character setup for all three starting characters, and play through the full slice from opening scene to boss defeat and end-of-slice scene. Confirm custom names and selected presentations appear correctly and no blocking bugs prevent completion.

### 17.2 Input Test

Test keyboard and controller support for:

- Movement.
- Interaction.
- Dialogue advance.
- Dialogue choice selection.
- Pause/menu navigation.
- Inventory use.
- Save/load.
- Battle command selection.
- Battle target selection.

### 17.3 Save/Load Test

Validate save and load behavior:

- After character setup.
- Before dialogue.
- After dialogue.
- Before combat.
- After combat.
- After map transition.
- After quest update.
- Before boss.
- After boss.

Confirm restricted save states are handled clearly.

### 17.4 City Mood Test

For each required mood state, confirm:

- NPC behavior or dialogue changes.
- Encounter flavor or enemy selection changes.
- Music or ambience changes.
- At least one combat value or rule changes.
- Save/load preserves the current mood state.

### 17.5 Localization Readiness Test

Audit visible text for hardcoded strings. Confirm dialogue, items, enemies, abilities, UI labels, system messages, combat text, and dynamic player-name insertions are routed through localization-ready structures.

## 18. Open Design Decisions For Later

These decisions are intentionally deferred until implementation or a dedicated design pass:

- Default character names and final backstories.
- Whether the main character is a fixed lead slot or chosen by the player during character setup.
- Final Ximending map layout.
- Whether movement is four-direction or eight-direction.
- Final battle resource names.
- Exact data format for content resources.
- Final visual asset pipeline.
- Final localization workflow.
- Exact mobile adaptation plan.
