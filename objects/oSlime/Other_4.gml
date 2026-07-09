/// @description Ensure pathfinding is initialized
// You can write your code in this editor

// Check if pathfinding grid exists, if not, initialize it
if (!variable_global_exists("pathfinding_initialized") || !global.pathfinding_initialized) {
    // Initialize the motion planning grid for this room
    mob_pathfinding_init();
}

// Ensure debug system exists (read-only consumer — never writes global.debug_mode)
game_debug_system_init();

// Log slime spawn in debug mode if enabled
if (debug_is_enabled()) {
    var debug_msg = "Slime spawned at room position: [" + string(x) + ", " + string(y) + "]";
    show_debug_message(debug_msg);
    
    // Use player's debug log if available
    var player_obj = instance_find(oPlayer, 0);
    if (player_obj != noone && variable_instance_exists(player_obj, "debug_log")) {
        player_obj.debug_log(debug_msg, c_aqua);
    }
    
    // Additional message to confirm debug state
    show_debug_message("Slime debug visuals ENABLED in room: " + room_get_name(room));
} else {
    // Explicit message when debug is disabled
    show_debug_message("Slime debug visuals DISABLED in room: " + room_get_name(room));
} 