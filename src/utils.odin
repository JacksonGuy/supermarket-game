package main

import "core:fmt"
import "core:time"

ENABLE_LOGS :: #config(ENABLE_LOGS, true)
TRACK_MEM :: #config(TRACK_MEM, false)

debug_log :: proc(format: string, args: ..any)
{
    if ENABLE_LOGS {
        loc := #location()
        fmt.printf("[DEBUG][%s: %d] ", loc.file_path, loc.line)
        fmt.printfln(format, ..args)
    }
}

debug_error :: proc(format: string, args: ..any)
{
    if ENABLE_LOGS {
        loc := #location()
        fmt.printf("[ERROR][%s: %d] ", loc.file_path, loc.line)
        fmt.printfln(format, ..args)
    }
}

debug_warn :: proc(format: string, args: ..any)
{
    if ENABLE_LOGS {
        loc := #location()
        fmt.printf("[WARNING][%s: %d] ", loc.file_path, loc.line)
        fmt.printfln(format, ..args)
    }
}

get_timestamp :: proc() -> i64
{
    now := time.now()
    unix_ms: i64 = time.time_to_unix_nano(now) / i64(time.Millisecond)
    return unix_ms
}

Vector2 :: struct
{
	x: f32,
	y: f32,
}

Transform :: struct
{
    position: Vector2,
    size: Vector2,
    rotation: f32,
}
