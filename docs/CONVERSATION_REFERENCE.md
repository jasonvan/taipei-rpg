# Taipei RPG Conversation Reference

This file summarizes the project conversation and current implementation state for another AI harness or collaborator.

## Project Location

- Repo root: `C:\Users\vanschooneveld.jason\Documents\GitHub\taipei-rpg`
- Godot project: `taipei-rpg/project.godot`
- Docs folder: `docs/`

## High-Level Game Vision

The user wants an EarthBound-inspired RPG set in Taipei, especially Ximending for the first vertical slice. The desired vibe is cozy-strange, whimsical, warm, funny, and heartfelt, with iconic and lived-in Taipei details. The game should feel like a classic SNES RPG but be approachable for casual or longer play sessions.

Core decisions established through interview:

- Engine: Godot 4.x.
- Renderer: Compatibility.
- Primary platform: Steam first, with mobile adaptability in mind later.
- Tone: cozy-strange, teen-cozy, mild spookiness allowed.
- Visual direction: SNES Pixel Modern.
- Starting scope: vertical slice.
- Initial location: Ximending.
- Story hook: MRT weirdness near Ximen.
- Party: three school friends.
- Character setup: player names all three characters, chooses boy/girl presentation for each, and the story starts from one designated main character.
- Combat target: classic turn-based RPG with light modern flourishes.
- Signature system: `City Mood`, where neighborhood mood affects NPCs, encounters, music, and combat modifiers.
- First boss concept: mysterious transit spirit.
- Language: English first, Traditional Chinese localization-ready.

## Created Design Documents

- `docs/PRD.md`: vertical slice project requirements document.
- `docs/VISION.md`: broader long-term creative vision document for post-slice exploration.

Notable PRD requirements:

- One polished Ximending test district.
- Overworld exploration, NPC interaction, dialogue, combat, inventory/menu, save/load, City Mood, and boss encounter.
- Save anywhere with autosave.
- All visible text localization-ready.
- Data-driven content where practical.

## Godot Foundation Implemented

Milestone 1 was implemented inside the nested Godot project folder.

Important files:

- `taipei-rpg/project.godot`
- `taipei-rpg/scenes/main/Main.tscn`
- `taipei-rpg/scenes/world/TestXimending.tscn`
- `taipei-rpg/scenes/characters/Player.tscn`
- `taipei-rpg/scenes/ui/DialogueBox.tscn`
- `taipei-rpg/scripts/main/Main.gd`
- `taipei-rpg/scripts/world/TestXimending.gd`
- `taipei-rpg/scripts/characters/Player.gd`
- `taipei-rpg/scripts/ui/DialogueBox.gd`
- `taipei-rpg/scripts/interactions/InteractableNpc.gd`
- `taipei-rpg/scripts/autoload/GameState.gd`

Implemented behavior:

- Main scene launches a placeholder Ximending blockout.
- Player can move with keyboard/controller input.
- Camera follows player.
- Player detects nearby interactable areas.
- One NPC can trigger dialogue.
- Dialogue box pauses player input and advances/closes with interact/cancel.
- `GameState` autoload exists as a stub for future flags, party setup, and City Mood.

Controls:

- Move: `WASD` or arrow keys.
- Interact/advance dialogue: `Space` or `Enter`.
- Cancel: `Escape`.
- Menu: `Tab`.
- Pause: `P`.
- Controller bootstrap exists for D-pad, A, B, Y, and Start.

Display/camera:

- Project viewport was increased from `640x360` to `1280x720`.
- Camera zoom was adjusted from `1.0` to `1.3` after user feedback.

## Current Prototype Map

`TestXimending.gd` procedurally creates a larger placeholder map with:

- Dark ground.
- Horizontal and vertical street areas.
- MRT Exit 6.
- Cinema Street.
- Snack Alley.
- Neon Crossing.
- Shopfronts, tea shop row, neon sign stack, scooter line, poster kiosk, and alley blocks.

Labels were initially covered by blocks; fix applied:

- Labels now use `z_index = 20`.
- Labels have dark outlines for readability.

## Character Sprite Work

Several sprite attempts happened:

1. AI-generated concept sprite sheet:
   - `taipei-rpg/assets/characters/sample-main-character-spritesheet.png`
   - Looked better visually but had a solid gray background.

2. Hand-built transparent technical placeholder:
   - `taipei-rpg/assets/characters/main-character-playable-48x48.png`
   - Technically usable but visually poor. User disliked it.

3. Better AI-generated chroma-key sheet:
   - `taipei-rpg/assets/characters/main-character-generated-chromakey.png`
   - Generated with green chroma-key background.

4. Transparent version of better generated sheet:
   - `taipei-rpg/assets/characters/main-character-generated-transparent.png`
   - Alpha was verified.
   - Useful for visual direction, but not perfectly grid-aligned.

5. Normalized runtime sheet derived from the better generated sheet:
   - `taipei-rpg/assets/characters/main-character-runtime-48x48.png`
   - Transparent PNG.
   - Size: `192x192`.
   - Frame size: `48x48`.
   - Grid: 4 columns x 4 rows.
   - Rows: down, left, right, up.
   - Columns: idle, walk A, idle/recovery, walk B.
   - Currently used by `Player.tscn`.

Sprite metadata files:

- `taipei-rpg/assets/characters/main-character-playable-48x48.md`
- `taipei-rpg/assets/characters/main-character-generated-transparent.md`
- `taipei-rpg/assets/characters/main-character-runtime-48x48.md`

## Player Animation

`Player.tscn` now uses `Sprite2D` instead of the original blue `ColorRect`.

Current player sprite setup:

- Texture: `res://assets/characters/main-character-runtime-48x48.png`
- `hframes = 4`
- `vframes = 4`
- `frame = 0`
- Visual scale: `Vector2(1.25, 1.25)`

`Player.gd` implements simple direction-aware walking animation:

- Down row = 0.
- Left row = 1.
- Right row = 2.
- Up row = 3.
- While moving, columns cycle at `walk_frames_per_second = 8.0`.
- When stopped or dialogue locks input, sprite returns to the idle frame for the current facing direction.

## Errors Encountered And Fixed

Godot compile/runtime issues encountered:

- `Cannot infer the type of "dialogue"` in `Main.gd`.
  - Fixed by declaring `var dialogue: Dictionary = interactable.get_dialogue()`.

- Invalid assignment to `dialogue_lines` on `Area2D (InteractableNpc.gd)`.
  - Fixed by loosening `dialogue_lines` to `Array` and setting dynamic NPC properties via `set(...)`.

- User noted labels were covered by blocks.
  - Fixed with `z_index` and label outline styling.

## Git Setup

The repo was initialized with:

```powershell
git init
```

Root `.gitignore` was replaced with a Godot 4 game-project ignore file. It ignores:

- `.godot/`
- Android/export/build outputs.
- Godot Mono/C# generated files.
- Logs and runtime output.
- temp/backup/editor/OS files.

It intentionally does **not** ignore `*.import`, because Godot import metadata can be useful project metadata depending on engine version and workflow.

## Suggested Next Steps

Recommended implementation order:

1. Verify current project runs cleanly in Godot after Git initialization.
2. Commit current baseline.
3. Add better import settings for pixel art textures, especially nearest filtering and no mipmaps.
4. Add an `AnimatedSprite2D` or `AnimationPlayer` if the script-based Sprite2D animation becomes too limiting.
5. Add a simple character setup screen for naming the three friends and selecting boy/girl presentation.
6. Begin replacing procedural placeholder map blocks with editable Godot scenes or TileMap layers.
7. Add a data-driven dialogue format with localization keys.

## User Preferences Observed

- User prefers one step at a time when learning Godot setup.
- User responds well to direct implementation plus concise explanation.
- User cares about visual charm; purely technical placeholder art was not acceptable.
- User wants assets that can actually be used in-game, not just concept art.
- User is building with Godot and wants Codex to do as much setup as possible.

