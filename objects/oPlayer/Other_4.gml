/// @description Room Start — logging + transition-system failsafe only
// NOTE: post-transition positioning is owned exclusively by
// oGameController's Room Start event (door-based spawn system).
// This event must NOT touch x/y or global.transition_target_door.

debug_log("Entered room: " + room_get_name(room), c_aqua);

// Failsafe: make sure the transition system exists
if (!variable_global_exists("room_transition_state")) {
    room_transition_init();
    debug_log("Room transition system initialized (failsafe)", c_orange);
}
