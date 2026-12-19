package main

import "core:fmt"
import "core:mem"

import rl "vendor:raylib"

main :: proc()
{
    when TRACK_MEM
    {
        track: mem.Tracking_Allocator
        mem.tracking_allocator_init(&track, context.allocator)
        context.allocator = mem.tracking_allocator(&track)

        defer
        {
            if len(track.allocation_map) > 0 {
                fmt.eprintf("\n=== %v allocations not freed: ===\n", len(track.allocation_map))
                for _, entry in track.allocation_map {
                    fmt.eprintf("- %v bytes @ %v\n", entry.size, entry.location)
                }
                fmt.println()
            }
            if len(track.bad_free_array) > 0 {
                fmt.eprintf("\n=== %v incorrect frees: ===\n", len(track.bad_free_array))
                for entry in track.bad_free_array {
                    fmt.eprintf("- %p @ %v\n", entry.memory, entry.location)
                }
                fmt.println()
            }
            mem.tracking_allocator_destroy(&track)
        }
    } 

    state: GameState
    init_gamestate(&state)
    defer free_gamestate(&state)

    rl.InitWindow(1280, 720, "Supermarket Roguelike")
    defer rl.CloseWindow()
    rl.SetTargetFPS(256)

    for !rl.WindowShouldClose()
    {
        delta_time: f32 = rl.GetFrameTime()

        rl.BeginDrawing()
        rl.ClearBackground(rl.GRAY)
        rl.DrawFPS(10, 10)

        rl.EndDrawing()
    }
}
