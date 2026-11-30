package main

import "core:fmt"
import rl "vendor:raylib"

draw_start_page :: proc() {
	title: cstring = "RayCasting Engine"
	title_size :: 60
	title_width := rl.MeasureText(title, title_size)
	rl.DrawText(title, (WINDOW_WIDTH - title_width) / 2, 200, title_size, rl.GREEN)

	subtitle: cstring = "Press ENTER to play"
	sub_size :: 30
	sub_width := rl.MeasureText(subtitle, sub_size)
	rl.DrawText(subtitle, (WINDOW_WIDTH - sub_width) / 2, 340, sub_size, rl.RAYWHITE)

	controls: cstring = "WASD or Arrow Keys to move      ESC to quit"
	ctrl_size :: 20
	ctrl_width := rl.MeasureText(controls, ctrl_size)
	rl.DrawText(controls, (WINDOW_WIDTH - ctrl_width) / 2, 420, ctrl_size, rl.GRAY)
}

draw_game :: proc() {
	rl.ClearBackground(rl.WHITE)
}

draw_pause_screen :: proc() {
	rl.ClearBackground(rl.GREEN)
}

draw_score_page :: proc() {
	rl.ClearBackground(rl.WHITE)
}
