package main

GameState :: struct
{
    entities: [dynamic]^Entity,
    entity_map: map[u64]^Entity,
    player: ^Entity
}

init_gamestate :: proc(state: ^GameState)
{
    state.entities = make([dynamic]^Entity, 0, 100)
    state.entity_map = make(map[u64]^Entity)
}

free_gamestate :: proc(state: ^GameState)
{
    for entity in state.entities
    {
        free(entity)
    }
    delete(state.entities)
    delete(state.entity_map)
}
