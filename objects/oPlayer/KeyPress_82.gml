/// @description Restart Game (Developer Only)
// Only active while debug mode is on (toggle with J) so players
// can't wipe their session with an accidental keypress.

if (debug_is_enabled()) {
    debug_log("DEBUG: Restarting game (R)", c_red);
    game_restart();
}
