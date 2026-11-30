package main

import rl "vendor:raylib"

main :: proc() {
	rl.InitWindow(WINDOW_HEIGHT, WINDOW_WIDTH, "RayCasting Engine")
	defer rl.CloseWindow()

	rl.SetTargetFPS(60)
	rl.SetExitKey(rl.KeyboardKey.KEY_NULL)

	for !rl.WindowShouldClose() {
		// Update phase
		switch gameState {
		case .Start_Page:
			if rl.GetKeyPressed() == rl.KeyboardKey.ENTER {
				when DEBUG {
					rl.TraceLog(rl.TraceLogLevel.INFO, "Game State: Playing")
				}
				reset_game()
				gameState = .Playing
			}
		case .Playing:
			input_playing_selection()
			update_player()
		case .Pause_Screen:
			if rl.GetKeyPressed() == rl.KeyboardKey.ESCAPE {
				when DEBUG {
					rl.TraceLog(rl.TraceLogLevel.INFO, "Game State: Playing")
				}
				reset_game()
				gameState = .Playing
			}
		case .Score_Page:
			if rl.GetKeyPressed() == rl.KeyboardKey.ENTER {
				when DEBUG {
					rl.TraceLog(rl.TraceLogLevel.INFO, "Game State: Start Screen")
				}
				reset_game()
				gameState = .Start_Page
			}
		}

		// Draw Phase
		rl.BeginDrawing()
		defer rl.EndDrawing()

		rl.ClearBackground(rl.BLACK)

		switch gameState {
		case .Start_Page:
			draw_start_page()
		case .Playing:
			draw_game()
		case .Pause_Screen:
			draw_pause_screen()
		case .Score_Page:
			draw_score_page()
		}
	}
}
