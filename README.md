# Jetpack Joyride

A 2D OpenGL implementation of the classic Jetpack Joyride game.

## Game Description

A Jetpack Joyride / flappy-bird style 2D game written in OpenGL. Navigate through a hazardous laboratory, collect coins, and avoid deadly zappers while trying to achieve the highest score possible!

![Jetpack Joyride gameplay](assets/gameplay.png)


## Play in the browser

The game is compiled to WebAssembly with Emscripten and hosted on GitHub Pages:

**https://ishwarbb.github.io/JetpackJoyride/**

No install needed &mdash; click the canvas, press <kbd>Enter</kbd>, and hold <kbd>&uarr;</kbd> to fly. Every push to `main` rebuilds and redeploys the web version automatically. See [Building for the web](#building-for-the-web) to build it yourself.


## Installation and Running

### Prerequisites
- OpenGL
- CMake
- C++ compiler

### Building the Game

1. Clone the repository:
```bash
git clone https://github.com/ishwarbb/JetpackJoyride.git
cd JetpackJoyride
```

2. Create and enter build directory:
```bash
mkdir build
cd build
```

3. Generate build files:
```bash
cmake ..
```

4. Compile the game:
```bash
make
```

5. Run the game:
```bash
./app
```

### Building for the web

The same sources also compile to WebAssembly / WebGL2 with [Emscripten](https://emscripten.org):

```bash
# with the emsdk toolchain installed and activated (emcc on PATH)
bash web/build_web.sh
```

This produces `build_web/index.html` alongside the `.js`, `.wasm`, and `.data` files. Serve that folder over HTTP (for example `python -m http.server -d build_web`) and open it in a browser. The desktop CMake build above is unaffected.


## Features

### Core Gameplay
- Three progressively challenging levels
- Physics-based movement system with gravity and jetpack thrust
- Randomly generated obstacles (zappers) and collectible coins
- Lives system with 9 lives
- Score tracking based on coins collected
- Distance-based level progression (1000 units per level)

### Visual Elements
- Glowing effects for zappers and active jetpack
- Visual cues for level progression (laboratory environment)
- On-screen HUD displaying:
  - Current level
  - Distance traveled
  - Coin count/score
  - Lives remaining

### Controls
- UP ARROW: Activate jetpack to move upward
- Natural falling motion when key is released
- Character runs automatically when on ground

### Game Rules
- Complete 1000 distance units to advance to the next level
- Collect coins to increase your score
- Avoid zappers - each collision costs one life
- Starting lives: 9
- Respawn position: Top-left of screen
- Game ends when all lives are depleted or upon completing all levels


## Credits
- Core game engine components adapted from learnopengl tutorials
- Original game concept by Halfbrick Studios

## Known Issues
- Be cautious when respawning, as immediate zapper contact will result in consecutive life loss

## Development Notes
- Implements core Jetpack Joyride mechanics while maintaining playability
- Features physics-based movement system
- Includes dynamic obstacle generation

Have fun!
