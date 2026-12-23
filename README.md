# Angry Animals

A small Angry Birds-style physics game made with Godot. Drag the bird back, let go and knock down the structure to get the cows.

## Screenshots

| Level result | Aiming | Gameplay | 
|:---:|:---:|:---:|
| ![Level result](screenshots/level_result.png) | ![Aiming](screenshots/aiming.png) | ![Gameplay](screenshots/gameplay.png) |

## Features

- Drag-and-release slingshot controls
- Physics-based destruction of wood, ice and rock blocks
- A queue of animated birds waiting for their turn
- Camera that follows the launched bird
- Score counter with pop-up points
- Level completed and level failed screens
- Restart button and sound effects

## Controls

| Input | Action |
|---|---|
| Left mouse button (drag and release) | Aim and launch the bird |
| Left / Right arrow keys | Pan the camera |

## Getting started

You need [Godot 4.8](https://godotengine.org/download).

```bash
git clone https://github.com/ChamalInd/AngryAnimals.git
```

1. Open Godot and click **Import**.
2. Select `project.godot` in the `AngryAnimals` folder.
3. Press **F5** to run the game.

## How to play

Drag the bird down and to the left, then release to launch it. Break blocks and cows to earn points. Get all the cows before you run out of birds.

## Project structure

```
AngryAnimals/
├── assets/      # Audio, fonts and images
├── globals/     # Autoloads: score manager and signal hub
└── scenes/      # Game scenes and their scripts
```

## Credits

- Music: "Goblin Tinker Soldier Spy" by Kevin MacLeod ([incompetech.com](https://incompetech.com)), licensed under [CC BY 4.0](http://creativecommons.org/licenses/by/4.0/)
- [Goblins Sound Pack](https://opengameart.org/content/goblins-sound-pack)
- [75 CC0 breaking, falling and hit SFX](https://opengameart.org/content/75-cc0-breaking-falling-hit-sfx)
- [Sound by C_Rogers](https://freesound.org/people/C_Rogers/sounds/203377)
- [Sound by LittleRobotSoundFactory](https://freesound.org/people/LittleRobotSoundFactory/sounds/274183/)
- [SFXMint](https://sfxmint.com/sounds)
- [Free Game GUI](https://opengameart.org/content/free-game-gui)