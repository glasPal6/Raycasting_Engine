package main

import rl "vendor:raylib"

main :: proc() {
	rl.InitWindow(800, 450, "raylib [core] example - basic window")
	defer rl.CloseWindow()

	rl.SetTargetFPS(60)

	for !rl.WindowShouldClose() {
		// Update phase
		switch gameState {
		case .Start_Page:
		case .Playing:
		case .Pause_Screen:
		case .Score_Page:
		}

		// Draw Phase
		{
			rl.BeginDrawing()
			defer rl.EndDrawing()

			rl.ClearBackground(rl.RAYWHITE)
		}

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
