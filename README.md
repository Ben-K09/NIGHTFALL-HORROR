# NIGHTFALL-HORROR

A first-person atmospheric horror game built with Godot 4 and GDScript.

## Current milestone: Hospital blockout

The first environment is an abandoned hospital reception and ward corridor. The current scene is a procedural greybox built from Godot primitives:
- Reception counter and entrance threshold
- Main corridor with ceiling and four low-intensity ceiling fixtures
- Two patient rooms with simple bed and cabinet blockout props
- Collision on all generated room geometry

These are gameplay blockout meshes, not final art assets. The scene has not yet been validated in a local Godot runtime.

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
- `scripts/levels/`: level construction
- `scripts/interactions/`: interactable contract
- `scripts/systems/`: shared game systems such as flashlight
- `scripts/ui/`: HUD logic
- `assets/`: imported models, textures, audio and fonts
- `docs/`: design decisions and development notes

## Development rules

- Keep gameplay systems small and independent.
- Use typed GDScript and clear node paths.
- Build and test one feature at a time.
- Prefer baked or carefully budgeted lighting; profile before adding expensive effects.
