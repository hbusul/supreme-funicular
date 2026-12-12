# supreme-funicular

What is supreme funicular? Not a single clue.

This repo is my own configs so I don't lose them.
I'm no expert in any of these things, use it if it benefits you.

I believe my kitty config is nearly the default config with some minor changes.

Some of the software that I usually use and like:

- kitty
- neovim (vim plug as package manager)
- ag (the silver searcher)
- wl-copy on wayland (or xclip on X11)

I don't like when a keyboard reacts slow that's why I usually decrease the delay
to react and increase the rate. On Hyprland, it includes:

```
...
        repeat_delay = 250,
        repeat_rate = 50,
...
```

which is usually next to other settings:
```
hl.config({
    input = {
        kb_layout  = "us",
        kb_variant = "",
        kb_model   = "",
        kb_options = "",
        kb_rules   = "",
        repeat_delay = 250,
        repeat_rate = 50,

        follow_mouse = 1,

        sensitivity = 0, -- -1.0 - 1.0, 0 means no modification.

        touchpad = {
            natural_scroll = false,
        },
    },
})
```

In Gnome, if not mistaken, that could be achieved by calling:
```
gsettings set org.gnome.desktop.peripherals.keyboard delay 250
gsettings set org.gnome.desktop.peripherals.keyboard repeat-interval 20
```

My hyprland config is also pretty vanilla since I'm learning it.
