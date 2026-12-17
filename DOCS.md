[INFO] How to use workflow ig

[tmux] (prefix = ctrl b)
```
prefix f : fzf for sessions # press enter for "empty search bar" if u dont know what to search
prefix t : terminal (opencode, build commands live here)
prefix g : lazygit
prefix m : ncmpcpp (mpd client;music player)
```

[nvim] (prefix = space)
```
prefix w : jump to a word
prefix g : grep picker
prefix f : file picker
prefix d : diagnostic
prefix o : Oil (file explorer)
prefix k : hover documentation
prefix r : rename symbol using LSP
prefix a : code action using LSP
prefix t : see TODOs (and others... folke/todo-comment)
g r      : find references
g d      : goto definition
C        : add cursor below
s        : add cursor to matching word
g c      : toggle comment
g s      : first word of line
g l      : end of line


Commands:
Sh     # run command and paste the output into buffer
Config # open nixos-config
```

[ncmpcpp] (in tmux, ctrl+b m) [run "mpc update" to update new music in ~/Music/]
```
y  # toggle Single mode (only plays current song)
r  # toggle Repeat mode (restarts after song ends)

Press both y and r to loop one song.
Note: r alone usually loops the whole playlist.

z  # toggle random/shuffle playback on/off
Z  # physically shuffle the current playlist order (default key)
>  # next track
<  # previous track
```
