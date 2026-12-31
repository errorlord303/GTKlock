SUNNY Sakura - GTKLock (GTK 3, 1920x1080)
=========================================

Files
-----
config.ini        GTKLock settings (only art-size changed: 64 -> 84)
layout.ui         Widget positions
style.css         Colours, glow and animations
lock.sh           Blurs your wallpaper, then starts gtklock
assets/           Frame, fog, ornament and frosted grain

Install
-------
1. Back up the current setup:
     cp -a ~/.config/gtklock ~/.config/gtklock.backup.$(date +%Y%m%d-%H%M%S)
2. Extract into ~/.config:
     unzip -o sunny-sakura-gtklock.zip -d ~/.config
3. Try it safely first. In preview mode ANY password unlocks:
     ~/.config/gtklock/lock.sh --preview
4. Then use it normally:
     ~/.config/gtklock/lock.sh

Never bind --preview to a key or idle daemon; it is for testing only.

Needs (same as before)
----------------------
gtklock, gtklock-playerctl-module, ImageMagick (for the extra blur),
JetBrains Mono, and ~/Pictures/wallhaven-ogv997.jpg.

Common changes
--------------
Centre the password: in layout.ui, on "body-revealer", set halign to
  center and margin-right to 0.
Smoother glow (uses much more CPU): in style.css, raise steps(10).
Stronger or weaker blur: in lock.sh, change BLUR=0.8 near the top.

What behaves differently from a mock-up
---------------------------------------
- GTK 3 cannot blur what is behind a widget. The player card looks frosted
  because it is translucent, grained, and sits on the blurred wallpaper.
- The whole password field jumps on each key, not the individual dots.
- The player card appears only while a media player is running.
