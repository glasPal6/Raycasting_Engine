package main

import "core:fmt"
import "core:math"
import rl "vendor:raylib"

draw_game :: proc(level_map: [][]int) {
	// Raycasting implementation
	rayAngle := player.orientation - PLAYER_FOV / 2
	rayAngle += RAYCASTING_INCREMENT_ANGLE
	rayAngle += RAYCASTING_INCREMENT_ANGLE
	rayAngle += RAYCASTING_INCREMENT_ANGLE
	rayAngle += RAYCASTING_INCREMENT_ANGLE

	// TODO: Update to a DDA algorithm to find intersections on the grid
	for width_line in 0 ..< WINDOW_WIDTH {
		// Create a ray
		ray := Ray {
			x = player.x,
			y = player.y,
		}

		// Angles for ray to move at
		ray_x_mov := math.cos(rayAngle * math.RAD_PER_DEG) / RAYCASTING_PRECISION
		ray_y_mov := math.sin(rayAngle * math.RAD_PER_DEG) / RAYCASTING_PRECISION

		// Hit a wall
		wall := 0
		for wall == 0 {
			ray.x += ray_x_mov
			ray.y += ray_y_mov
			wall = level_map[int(ray.y)][int(ray.x)]
		}

		// Dist to wall and wall height
		dist_to_wall := math.sqrt(math.pow(player.x - ray.x, 2) + math.pow(player.y - ray.y, 2))
		dist_to_wall = dist_to_wall * math.cos((rayAngle - player.orientation) * math.RAD_PER_DEG)
		wall_height := WINDOW_HEIGHT / dist_to_wall

		// Draw the wall
		rl.DrawLine(
			i32(width_line),
			0,
			i32(width_line),
			i32((WINDOW_HEIGHT - wall_height) / 2),
			rl.RAYWHITE,
		)
		rl.DrawLine(
			i32(width_line),
			i32((WINDOW_HEIGHT - wall_height) / 2),
			i32(width_line),
			i32((WINDOW_HEIGHT + wall_height) / 2),
			rl.BLUE,
		)
		rl.DrawLine(
			i32(width_line),
			i32((WINDOW_HEIGHT + wall_height) / 2),
			i32(width_line),
			i32(WINDOW_HEIGHT),
			rl.RED,
		)

		// Increment the ray angle
		rayAngle += RAYCASTING_INCREMENT_ANGLE
	}
}

draw_pause_screen :: proc() {
	rl.ClearBackground(rl.GREEN)
}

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

draw_score_page :: proc() {
	over: cstring = "GAME OVER"
	over_size :: 60
	over_width := rl.MeasureText(over, over_size)
	rl.DrawText(over, (WINDOW_WIDTH - over_width) / 2, 220, over_size, rl.RED)

	score_text := fmt.ctprintf("Score: %d", player.score)
	score_size :: 40
	score_width := rl.MeasureText(score_text, score_size)
	rl.DrawText(score_text, (WINDOW_WIDTH - score_width) / 2, 340, score_size, rl.RAYWHITE)

	hint: cstring = "Press ENTER to return"
	hint_size :: 24
	hint_width := rl.MeasureText(hint, hint_size)
	rl.DrawText(hint, (WINDOW_WIDTH - hint_width) / 2, 440, hint_size, rl.GRAY)
}
