# NIGHTFALL-HORROR

A first-person atmospheric horror game built with Godot 4 and GDScript.

## Project status

The repository starts with a clean, modular foundation. The first milestone is a small playable greybox: first-person movement, mouse look, interaction, flashlight, and a simple test room. Art assets and advanced effects will be added only after the core systems are stable.

## Requirements

- Godot 4.3 or newer (Forward+ renderer)
- Git

## Open the project

1. Download or clone this repository.
2. Open Godot Project Manager.
3. Import the folder containing `project.godot`.
4. Run the project with F6/F5.

## Architecture

- `scenes/`: reusable scene files
- `scripts/player/`: first-person controller and camera
- `scripts/interactions/`: interactable contract and raycast interaction
- `scripts/systems/`: shared game systems such as flashlight
- `scripts/ui/`: HUD logic
- `assets/`: imported models, textures, audio and fonts
- `docs/`: project decisions and development notes

## Development rules

- Keep gameplay systems small and independent.
- Use typed GDScript and clear node paths.
- Avoid giant all-in-one scripts and unnecessary plugins.
- Build and test one feature at a time.
- Prefer baked or carefully budgeted lighting where appropriate; do not add expensive post-processing before profiling.

See `docs/ARCHITECTURE.md` for the initial design.