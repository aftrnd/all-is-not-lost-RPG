/// @description Door trigger logic

// Keep debug visibility in sync with debug settings
visible = debug_is_enabled() && debug_setting_get("show_triggers");

// Re-arm once the player has stepped off this door
// (doors start disarmed when the player spawns on them)
if (!armed && !place_meeting(x, y, oPlayer)) {
    armed = true;
}

// Fire the transition when an armed door is touched
if (armed && !triggered && destination_room != -1) {
    if (place_meeting(x, y, oPlayer)) {
        triggered = true;

        // Tell the destination room which door to spawn the player at
        global.transition_target_door = target_door;

        show_debug_message("======= DOOR TRANSITION =======");
        show_debug_message("  Door '" + door_id + "' -> room " + room_get_name(destination_room) +
                           ", door '" + target_door + "'");

        if (instance_exists(oPlayer)) {
            oPlayer.debug_log("Door '" + door_id + "' -> " +
                              room_get_name(destination_room) + ":" + target_door, c_lime);
        }

        // Initialize transition system if needed (failsafe)
        if (!variable_global_exists("room_transition_state")) {
            room_transition_init();
        }

        room_transition_start(destination_room, transition_speed);
    }
}
