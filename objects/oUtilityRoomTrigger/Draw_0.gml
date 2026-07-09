/// @description Debug visualisation: destination and door pairing

// Fully visible when debug mode AND show_triggers are on
if (debug_is_enabled() && debug_setting_get("show_triggers")) {
    draw_self();

    if (destination_room != -1) {
        draw_set_font(fnt_body);
        draw_set_halign(fa_center);
        draw_set_valign(fa_bottom);
        draw_set_color(c_white);

        // "LivingRoom : living_main" above the trigger
        var room_name = room_get_name(destination_room);
        if (string_pos("rm", room_name) == 1) {
            room_name = string_delete(room_name, 1, 2);
        }
        var label = room_name + " : " + target_door;

        draw_text((bbox_left + bbox_right) / 2, y - 5, label);

        // Cross-hair at the arrival spawn point of THIS door
        var sx = get_spawn_x();
        var sy = get_spawn_y();
        draw_set_color(armed ? c_lime : c_orange);
        draw_line(sx - 3, sy, sx + 3, sy);
        draw_line(sx, sy - 3, sx, sy + 3);

        draw_set_halign(fa_left);
        draw_set_valign(fa_top);
        draw_set_color(c_white);
    }
}
else if (debug_is_enabled()) {
    // Debug on but triggers hidden: faint outline only
    draw_set_color(c_red);
    draw_set_alpha(0.3);
    draw_rectangle(bbox_left, bbox_top, bbox_right, bbox_bottom, true);
    draw_set_alpha(1.0);
}
