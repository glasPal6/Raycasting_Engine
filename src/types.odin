package main

Game_State :: enum {
	Start_Page,
	Playing,
	Pause_Screen,
	Score_Page,
}

Player :: struct {
	x:           f32,
	y:           f32,
	orientation: f32,
	score:       int,
}

Ray :: struct {
	x: f32,
	y: f32,
}

// Package-level game state
gameState := Game_State.Start_Page
player := Player {
	x           = 0,
	y           = 0,
	orientation = 0,
	score       = 0,
}
