/// @description Initialize Door Trigger
// A "door": a paired transition point between rooms.
//
// Instance properties (set per-instance in the room editor):
//   door_id          - unique name of THIS door within its room (e.g. "bedroom_main")
//   destination_room - room this door leads to
//   target_door      - door_id of the door to arrive at in the destination room
//   transition_speed - fade speed (default 0.05)
//   spawn_offset_x/y - fine-tune where the player appears relative to this
//                      door's center when ARRIVING here (default 0,0)
//
// Arrival position is derived from the target door's own location, so moving
// a door in the room editor never breaks transitions. On arrival the player
// spawns on the target door, which stays disarmed until they step off it —
// that's what lets you walk back through the same door without an instant loop.

// Ensure debug system exists before we read its settings (idempotent)
game_debug_system_init();

// Visible only when debug mode AND trigger visualisation are on
visible = debug_is_enabled() && debug_setting_get("show_triggers");

// Armed = will fire when the player touches it.
// Disarmed by the game controller when the player spawns on this door;
// re-arms automatically once the player is no longer overlapping (see Step).
armed = true;

// Prevents double-firing while a transition fade is already in progress
triggered = false;

/// @function get_spawn_x()
/// @description World x where an arriving player should be placed at this door
get_spawn_x = function() {
    return round((bbox_left + bbox_right) / 2 + spawn_offset_x);
}

/// @function get_spawn_y()
/// @description World y where an arriving player should be placed at this door
get_spawn_y = function() {
    return round((bbox_top + bbox_bottom) / 2 + spawn_offset_y);
}
