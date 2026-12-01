package main

import "core:fmt"
import "core:math"
import rl "vendor:raylib"

reset_game :: proc() {
	gameState := Game_State.Start_Page
	player = {
		x           = 4,
		y           = 1,
		orientation = 90,
	}
}

update_player :: proc() {
	#partial switch rl.GetKeyPressed() {
	// Overview states
	case rl.KeyboardKey.ESCAPE:
		when ODIN_DEBUG {
			rl.TraceLog(rl.TraceLogLevel.INFO, "Game State: Pause Screen")
		}
		gameState = .Pause_Screen

	// Player Movement
	case PLAYER_LEFT:
		player.orientation = math.mod(player.orientation + PLAYER_ORIENTATION_SPEED, 360.0)
		when ODIN_DEBUG {
			rl.TraceLog(rl.TraceLogLevel.INFO, fmt.ctprintf("orientation: %d", player.orientation))
		}
	case PLAYER_RIGHT:
		player.orientation = math.mod(player.orientation - PLAYER_ORIENTATION_SPEED, 360.0)
		when ODIN_DEBUG {
			rl.TraceLog(rl.TraceLogLevel.INFO, fmt.ctprintf("orientation: %d", player.orientation))
		}
	case PLAYER_FORWARD:
		// TODO: Fix the movement
		player.x += PLAYER_FORWARD_SPEED * math.cos(player.orientation * math.RAD_PER_DEG)
		player.y += PLAYER_FORWARD_SPEED * math.sin(player.orientation * math.RAD_PER_DEG)
		when ODIN_DEBUG {
			rl.TraceLog(
				rl.TraceLogLevel.INFO,
				fmt.ctprintf("position x: %d - y: %d", player.x, player.y),
			)
		}
	case PLAYER_BACKWARD:
		// TODO: Fix the movement
		player.x -= PLAYER_BACKWARD_SPEED * math.cos(player.orientation * math.RAD_PER_DEG)
		player.y -= PLAYER_BACKWARD_SPEED * math.sin(player.orientation * math.RAD_PER_DEG)
		when ODIN_DEBUG {
			rl.TraceLog(
				rl.TraceLogLevel.INFO,
				fmt.ctprintf("position x: %d - y: %d", player.x, player.y),
			)
		}
	}
}
