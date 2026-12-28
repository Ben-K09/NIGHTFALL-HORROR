# Architecture

## Technical direction
- Engine: Godot 4.x
- Language: typed GDScript
- Renderer: Compatibility renderer for the first prototype; evaluate Forward+ after profiling.
- Perspective: first-person, single-player.
- Art goal: realistic materials and restrained cinematic lighting.

## Scene ownership
- scenes/levels: level composition.
- scenes/player: player body, head, camera, raycast and flashlight.
- Future reusable scenes: interactables, enemies and UI.

## Script responsibilities
- player/player_controller.gd: movement, mouse look and interaction requests.
- interactions/interactable.gd: shared contract for usable world objects.
- systems/flashlight.gd: flashlight state and battery drain.
- ui/hud.gd: display-only UI coordination.

## Input map
| Action | Default |
| --- | --- |
| move_forward / move_back / move_left / move_right | W / S / A / D |
| sprint | Shift |
| interact | E |
| toggle_flashlight | F |
| ui_cancel | Escape |

## Project rules
1. One script owns one gameplay responsibility.
2. Use typed variables and exported tuning values.
3. Reusable gameplay objects are scenes, not duplicated code.
4. Avoid scene-wide hard-coded paths outside the owning scene.
5. Record the origin and license of external assets.
6. Test each feature in a small greybox before building the full level.
7. Keep horror atmospheric rather than graphic.

## Milestones
1. Foundation: project config, player controller, flashlight, interaction contract, test room.
2. Greybox: modular room pieces, doors, keys and simple puzzle.
3. Atmosphere: lighting, audio zones and environmental storytelling.
4. Enemy prototype: navigation, perception and readable chase behavior.
5. Polish: settings, save points, accessibility and performance profiling.
