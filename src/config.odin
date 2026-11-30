package main

import rl "vendor:raylib"

DEBUG :: true

WINDOW_WIDTH :: 800
WINDOW_HEIGHT :: 800

GRID :: 20
TILE_WIDTH :: WINDOW_WIDTH / GRID
TILE_HEIGHT :: WINDOW_HEIGHT / GRID
BUFFER :: 1

when TILE_WIDTH <= BUFFER || TILE_HEIGHT <= BUFFER {
	#panic("GRID too large: tile dimensions must be bigger than BUFFER")
}

PLAYER_FORWARD :: [?]rl.KeyboardKey{rl.KeyboardKey.W, rl.KeyboardKey.UP}
PLAYER_BACKWARD :: [?]rl.KeyboardKey{rl.KeyboardKey.S, rl.KeyboardKey.DOWN}
PLAYER_LEFT :: [?]rl.KeyboardKey{rl.KeyboardKey.A, rl.KeyboardKey.LEFT}
PLAYER_RIGHT :: [?]rl.KeyboardKey{rl.KeyboardKey.D, rl.KeyboardKey.RIGHT}

PLAYER_MOVEMENT_TIME :: 0.1
