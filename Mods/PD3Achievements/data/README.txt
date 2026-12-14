PD3 Achievements: collected data (written by the mod by itself, no keys needed)

This folder must exist: the mod writes everything here (Lua cannot create folders).
Recording starts by itself when a heist starts and stops when you leave it. Nothing is ever overwritten:
every file carries the start time of its heist / game session in its name.

  heist_<heist>_<date>_<time>.lua   one heist played: what happened, timeline, result (completed / left), duration

  session_<date>_<time>.lua     what that game session recorded (events, game functions, heists, arguments)
  log_<date>_<time>.txt         every [PD3Ach] log line of that session (UE4SS.log is replaced at each start)
  functions_<date>_<time>.txt   every game function, written when the game changed (update)
  classes_<heist>.txt           blueprint classes loaded in that heist (written once per heist)
  collected.lua                 everything so far, merged (the DEBUG tab reads it)
  state.lua                     crash protection of the automatic recording
  *.2.lua                       second copy of a file, used if the first one is damaged
  ui_trace_*, trace_*, widgets_*, player_*, overlay_*, discovery_*, classdump_*   debug key outputs (F2/F3/F4/Ctrl+1-3)

To share: zip and send this whole folder. Account ids are removed; player names may appear in samples.
To start over: delete everything here except this README.
