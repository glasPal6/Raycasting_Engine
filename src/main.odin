package main

import "core:fmt"
import rl "vendor:raylib"

main :: proc() {
	rl.InitWindow(WINDOW_HEIGHT, WINDOW_WIDTH, "RayCasting Engine")
	defer rl.CloseWindow()

	rl.SetTargetFPS(60)
	rl.SetExitKey(rl.KeyboardKey.KEY_NULL)

	// MAP
	// TODO: Load at runtime
	level_map := [][]int {
		{1, 1, 1, 1, 1, 1, 1, 1, 1},
		{1, 0, 0, 0, 0, 0, 0, 0, 1},
		{1, 0, 0, 0, 0, 0, 0, 0, 1},
		{1, 0, 0, 0, 0, 0, 0, 0, 1},
		{1, 0, 0, 0, 0, 0, 0, 0, 1},
		{1, 0, 0, 0, 1, 1, 0, 0, 1},
		{1, 0, 0, 0, 0, 0, 0, 0, 1},
		{1, 0, 0, 0, 0, 0, 0, 0, 1},
		{1, 0, 0, 0, 0, 0, 0, 0, 1},
		{1, 1, 1, 1, 1, 1, 1, 1, 1},
	}
	// level_map := [][]int {
	// 	{1, 1, 1, 1, 1, 1, 1, 1, 1, 1},
	// 	{1, 0, 0, 0, 0, 0, 0, 0, 0, 1},
	// 	{1, 0, 0, 0, 0, 0, 0, 0, 0, 1},
	// 	{1, 0, 0, 1, 1, 0, 1, 0, 0, 1},
	// 	{1, 0, 0, 1, 0, 0, 1, 0, 0, 1},
	// 	{1, 0, 0, 1, 0, 0, 1, 0, 0, 1},
	// 	{1, 0, 0, 1, 0, 1, 1, 0, 0, 1},
	// 	{1, 0, 0, 0, 0, 0, 0, 0, 0, 1},
	// 	{1, 0, 0, 0, 0, 0, 0, 0, 0, 1},
	// 	{1, 0, 0, 0, 1, 1, 0, 0, 0, 1},
	// 	{1, 0, 0, 0, 0, 0, 0, 0, 0, 1},
	// 	{1, 1, 1, 1, 1, 1, 1, 1, 1, 1},
	// }

	for !rl.WindowShouldClose() {
		// Update phase
		switch gameState {
		case .Start_Page:
			if rl.GetKeyPressed() == rl.KeyboardKey.ENTER {
				when ODIN_DEBUG {
					rl.TraceLog(rl.TraceLogLevel.INFO, "Game State: Playing")
				}
				reset_game()
				gameState = .Playing
			}
		case .Playing:
			update_player()
		case .Pause_Screen:
			if rl.GetKeyPressed() == rl.KeyboardKey.ESCAPE {
				when ODIN_DEBUG {
					rl.TraceLog(rl.TraceLogLevel.INFO, "Game State: Playing")
				}
				gameState = .Playing
			}
		case .Score_Page:
			if rl.GetKeyPressed() == rl.KeyboardKey.ENTER {
				when ODIN_DEBUG {
					rl.TraceLog(rl.TraceLogLevel.INFO, "Game State: Start Screen")
				}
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
			draw_game(level_map)
		case .Pause_Screen:
			draw_pause_screen()
		case .Score_Page:
			draw_score_page()
		}
	}
}
