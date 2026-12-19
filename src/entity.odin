package main

import "core:math/rand"

Entity :: struct
{
    id: u64,
    transform: Transform,
    speed: f32,
}

create_entity :: proc(state: ^GameState) -> ^Entity
{
    entity: ^Entity = new(Entity)
    entity.id = rand.uint64()
    entity.speed = 1

    append(&state.entities, entity)
    state.entity_map[entity.id] = entity

    return entity
}

delete_entity :: proc(state: ^GameState, entity: ^Entity)
{
    delete_key(&state.entity_map, entity.id)
    
    index := 0
    for item in state.entities
    {
        if item.id == entity.id
        {
            unordered_remove(&state.entities, index)
            free(entity)
            break
        }

        index += 1
    }
}
