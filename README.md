# terminal-fun 🎬

A tiny toolkit of fun terminal animations — and **`insta`**, a one-word launcher
that fires a random one as ambient B-roll for your screen recordings.

Type `insta`, hit record. Every run is a different effect that auto-stops after
15 seconds and cleanly restores your terminal. No flags to memorize, no repeats
of the same old `cmatrix`.

```bash
insta            # random ambient effect for 15s, then stops
insta 20         # run for 20 seconds instead
insta -l         # list the effects you have installed
```

## Quick start

```bash
git clone https://github.com/CastilloworksAi/terminal-fun.git
cd terminal-fun
./install.sh        # Ubuntu/Debian: installs every effect + the `insta` command
insta
```

The installer is idempotent — safe to re-run, and it skips anything already
installed.

## What's in the box

| Command | Effect |
|---|---|
| `nms` | Sneakers-style "decrypt" reveal — pipe any text in |
| `sneakers` | Standalone homage to the movie *Sneakers* |
| `hollywood` | Fake "hacker at work" split-pane montage |
| `cmatrix` | The classic green matrix rain (and other colors) |
| `pipes` | The 3D-pipes screensaver in ASCII |
| `asciiquarium` | An animated ASCII fish tank |
| `cbonsai` | A bonsai tree that grows live |
| `tty-clock` | A big centered digital clock |
| `cacafire` / `aafire` | Roaring ASCII fire (color / mono) |
| `bb` | The legendary aalib audiovisual demo |
| `sl` | A steam locomotive drives across the screen |
| `nyancat` | Nyan cat, in the terminal |
| `figlet` / `toilet` | Big ASCII text with color/metal/rainbow fills |

See **[cheatsheet.txt](cheatsheet.txt)** for every command, flags, fonts,
quit keys, and combo recipes that chain effects into a full intro sequence.

## Customizing `insta`

```bash
# Pick your own length for the whole session
export INSTA_SECS=10

# Use your own brand/text in the big-text effects (comma-separated)
export INSTA_TEXT="ACME CORP,SHIP IT,LET'S GO"
```

To change the effect pool itself, edit the `ALL=( … )` array in
`/usr/local/bin/insta`. Effects whose command isn't installed are skipped
automatically, so it degrades gracefully on a partial install.

## Quit keys

| Key | Stops |
|---|---|
| `q` | cmatrix, pipes, asciiquarium, tty-clock, bb |
| `Ctrl+C` | hollywood, nyancat, anything stuck |
| any key | cacafire, aafire |

(`insta` auto-stops on its own, so you usually don't need these.)

## Notes

- `nms`, `sneakers`, and `hollywood` only run in a **real terminal** — they
  can't render when piped to a file. That's expected.
- `hollywood` needs `byobu`/`tmux` (pulled in by the installer).

## Credits

This repo bundles and credits these excellent open-source tools — all rights
belong to their authors:

- [no-more-secrets](https://github.com/bartobri/no-more-secrets) — Brian Barto (GPL-3.0)
- [asciiquarium](https://robobunny.com/projects/asciiquarium/) — Kirk Baucom
- [cmatrix](https://github.com/abishekvashok/cmatrix), `pipes-sh`, `cbonsai`,
  `tty-clock`, `hollywood`, `sl`, `nyancat`, `figlet`, `toilet`, `aalib`/`bb`,
  `libcaca`/`cacafire` — their respective authors.

The `insta` launcher, `install.sh`, and `cheatsheet.txt` in this repo are
licensed under the [MIT License](LICENSE).

## License

MIT © Castilloworks
