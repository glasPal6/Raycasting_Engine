package main

import "core:fmt"
import rl "vendor:raylib"

reset_game :: proc() {}

input_playing_selection :: proc() {
	#partial switch rl.GetKeyPressed() {
	// Overview states
	case rl.KeyboardKey.ESCAPE:
		when DEBUG {
			rl.TraceLog(rl.TraceLogLevel.INFO, "Game State: Pause Screen")
		}
		gameState = .Pause_Screen

	// Player Movement
	case PLAYER_LEFT:
	case PLAYER_RIGHT:
	case PLAYER_FORWARD:
	case PLAYER_BACKWARD:
	}
}

update_player :: proc() {}
