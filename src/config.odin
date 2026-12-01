package main

import rl "vendor:raylib"

DEBUG :: true

// Game setup
WINDOW_WIDTH :: 800
WINDOW_HEIGHT :: 800

// Player movement
// PLAYER_FORWARD :: [?]rl.KeyboardKey{rl.KeyboardKey.W, rl.KeyboardKey.UP}
// PLAYER_BACKWARD :: [?]rl.KeyboardKey{rl.KeyboardKey.S, rl.KeyboardKey.DOWN}
// PLAYER_LEFT :: [?]rl.KeyboardKey{rl.KeyboardKey.A, rl.KeyboardKey.LEFT}
// PLAYER_RIGHT :: [?]rl.KeyboardKey{rl.KeyboardKey.D, rl.KeyboardKey.RIGHT}
PLAYER_FORWARD :: rl.KeyboardKey.UP
PLAYER_BACKWARD :: rl.KeyboardKey.DOWN
PLAYER_LEFT :: rl.KeyboardKey.LEFT
PLAYER_RIGHT :: rl.KeyboardKey.RIGHT

PLAYER_MOVEMENT_TIME :: 0.1

PLAYER_FORWARD_SPEED :: 1
PLAYER_BACKWARD_SPEED :: 1
PLAYER_ORIENTATION_SPEED :: 1

// Raycastin
PLAYER_FOV :: 90
RAYCASTING_INCREMENT_ANGLE :: PLAYER_FOV / WINDOW_WIDTH
RAYCASTING_PRECISION :: 64
