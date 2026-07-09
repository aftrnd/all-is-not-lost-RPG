/// @description Room Start — SINGLE AUTHORITY for post-transition player positioning
// Door-based arrivals: the departing door stored its target door's id in
// global.transition_target_door. We find that door here and spawn the player
// on it (disarmed until they step off, so no instant re-trigger).
// NOTE: this event MUST stay registered in oGameController.yy (eventType 7, eventNum 4).

show_debug_message("======= ROOM START: " + room_get_name(room) + " =======");

var target_door_id = "";
if (variable_global_exists("transition_target_door")) {
    target_door_id = global.transition_target_door;
}

if (target_door_id != "") {
    // Arriving via a door: find the matching door in this room
    var arrival_door = noone;
    with (oUtilityRoomTrigger) {
        if (door_id == target_door_id) {
            arrival_door = id;
            break;
        }
    }

    if (arrival_door != noone) {
        ensure_player_exists(arrival_door.get_spawn_x(), arrival_door.get_spawn_y());

        // Disarm so standing on the arrival door doesn't bounce us straight back;
        // it re-arms once the player steps off (see oUtilityRoomTrigger Step)
        arrival_door.armed = false;

        show_debug_message("Player spawned at door '" + target_door_id + "'");
    } else {
        // Door not found — configuration error. Fall back to room center.
        show_debug_message("WARNING: door '" + target_door_id + "' not found in " +
                           room_get_name(room) + " — falling back to room center");
        ensure_player_exists(room_width / 2, room_height / 2);

        if (instance_exists(oPlayer)) {
            oPlayer.debug_log("MISSING DOOR: '" + target_door_id + "' in " +
                              room_get_name(room), c_red);
        }
    }

    // Freeze the player's state for one frame so held movement input
    // doesn't carry into the new room on the same step
    with (oPlayer) {
        freeze_state = true;
    }

    // Snap the camera onto the player immediately so the fade-in reveals the
    // room already framed correctly (otherwise it lerps/swoops from the old spot)
    if (instance_exists(oPlayer) && variable_global_exists("camera_width")) {
        var cam = view_camera[0];
        var cam_x = oPlayer.x - global.camera_width / 2;
        var cam_y = clamp(oPlayer.y - global.camera_height / 2, 0, room_height - global.camera_height);
        camera_set_view_pos(cam, cam_x, cam_y);
    }

    // Consume the target — single use
    global.transition_target_door = "";
} else {
    // Fresh start (no door transition). Never reposition an existing player —
    // IDE-placed instances (e.g. oPlayer in rmBedroom) keep their room position.
    if (!instance_exists(oPlayer) && room != rmTitleScreen) {
        ensure_player_exists(room_width / 2, room_height / 2);
    }
}
