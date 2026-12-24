# Spectra

A live audio spectrum drawn over the artwork of whatever you are playing.

![Spectra on Linux](screenshots/linux.png)

## Features

- Smooth spectrum powered by [cava](https://github.com/karlstav/cava), 40 Hz to 16 kHz
- Album art behind the graph, blurred more towards the bottom
- Spectrum colour picked from the artwork
- Lines and text switch between light and dark to stay readable
- Song title in the bottom left corner
- Thumbnails for videos longer than 3 minutes, none for Shorts
- Plain grey background when nothing is playing

## Install on Linux

For Ubuntu, Debian, Zorin and other apt based distros:

```bash
curl -fsSL https://raw.githubusercontent.com/farhanishrakjess-web/spectra/main/linux/install.sh | bash
```

The installer asks for your password to install dependencies with apt, then puts the app in `~/.local/bin`.

## Run

Open **Spectra** from the app menu, or:

```bash
~/.local/bin/spectra
```

## Requirements

- PulseAudio or PipeWire
- An MPRIS media player (most players and browsers) or MPD, for artwork and titles

## Reading the graph

The bottom axis is frequency in Hz. The left axis is level as a percentage of cava's auto-adjusted range, so it is not a calibrated decibel reading. The white or black curve is a decorative reference line.

## Uninstall

```bash
rm ~/.local/bin/spectra ~/.local/share/applications/spectra.desktop
```

## Roadmap

- Android app
