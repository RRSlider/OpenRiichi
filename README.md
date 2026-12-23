# OpenRiichi

[Download Linux or Windows builds](https://github.com/RRSlider/OpenRiichi/releases/latest)

AI-assisted desktop fork of [FluffyStuff/OpenRiichi](https://github.com/FluffyStuff/OpenRiichi), an open-source Japanese riichi mahjong client. This build includes updated menus, player setup, a local table shortcut and [matching Engine controls](https://github.com/RRSlider/Engine/tree/c597de7a727972ffea6c4622f7585f6570c20520).

## Play
Extract the whole download for your platform. Keep the Data folder next to the executable.

- **Windows x64** — Open OpenRiichi.exe from the extracted folder.
- **Linux x86-64** — In the extracted folder, run `./OpenRiichi`. Requires GTK 3, libgee, SDL2, SDL2_image, SDL2_mixer, Pango and OpenGL. Built on Ubuntu 24.04. The archive includes its GLEW 2.2 runtime in the lib folder.

Add `--local-table` to open a local table directly. Set the environment variable `OPENRIICHI_PLAYER` to prefill a player name. For rebuilding, use the attached source bundle with Engine included or clone recursively. GitHub’s automatic source ZIP omits the submodule contents.

## Table finishes and offline setup

| Jade | Indigo | Wine |
| --- | --- | --- |
| [![Jade felt](docs/jade.png)](docs/jade.png) | [![Indigo felt](docs/indigo.png)](docs/indigo.png) | [![Wine felt](docs/wine.png)](docs/wine.png) |

Captured during local games on Linux. Select a screenshot to see the table at full size.

New local tables fill the three guest seats with SimpleBot opponents. Use the seat menus to change them before pressing Start. Replay and online seats keep their original behavior.

Choose Settings → Appearance → Next felt to cycle between Jade, Indigo, Wine and Classic. Browse still accepts a custom PNG. The woven textures and gold borders are generated offline with `node tools/felt.mjs` (Node 22.15+). The game loads one surface at a time.

## Changes from [FluffyStuff’s client](https://github.com/FluffyStuff/OpenRiichi/tree/0cd99b9db48b42b2661c0c53a4fd841dd5e4feed)

![Desktop release main menu with English and Japanese labels](docs/riichi.png)

The desktop edition groups the main choices in a vertical menu with English and Japanese labels. The player setup uses the forked Engine’s captioned text fields and revised selection controls. Local play, bots, multiplayer and replay support originate upstream.

Single player remembers the last local name in `local-player.txt` in the OpenRiichi config folder. Online fields never use this file. A valid `OPENRIICHI_PLAYER` overrides it. Without either, local tables use **Player**. Press Ctrl+A to replace a name.

To skip the menus on Linux, run `OPENRIICHI_PLAYER=Alex ./OpenRiichi --local-table`. On Windows, run `.\OpenRiichi.exe --local-table` in PowerShell from the game folder. Multiplayer requires a reachable host.

For the intended serif typeface, place `NotoSerifCJK-Bold.ttc` in `Data/Fonts`. Font availability can change how labels appear.

## Upstream gameplay and build notes

The following table screenshots are from FluffyStuff’s project. Use the download link above for this desktop edition.

OpenRiichi is an open source [Japanese Mahjong](https://en.wikipedia.org/wiki/Japanese_Mahjong)
client written in the [Vala](https://wiki.gnome.org/Projects/Vala) programming language.
The client is cross platform, with official builds for Windows, Linux, and MacOS. It supports singleplayer and multiplayer, with or without bots.
It features all the standard riichi rules, as well as some optional ones. It also supports game logging, so games can be viewed again.

Original upstream binaries for Windows can be found in the [release](https://github.com/FluffyStuff/OpenRiichi/releases) section.

<div style="text-align:center">
<img src ="https://raw.githubusercontent.com/FluffyStuff/riichi-data/master/screenshots/screenshot1.png" />
<img src ="https://raw.githubusercontent.com/FluffyStuff/riichi-data/master/screenshots/screenshot5.png" />
</div>

More screenshots can be found [here](https://github.com/FluffyStuff/riichi-data).

# Building

## Setup

### Windows

The easiest way to build the client on Windows is to use the MSYS2 environment with a MinGW toolchain.

You need to start off by installing [MSYS2](https://msys2.github.io).
Once that is done, open up your MSYS2-mingw64 shell and run the following commands:

```
pacman --noconfirm -S pacman
pacman --noconfirm -Syu
pacman --noconfirm -S \
git \
mingw64/mingw-w64-x86_64-vala \
mingw64/mingw-w64-x86_64-pkg-config \
mingw64/mingw-w64-x86_64-gcc \
mingw64/mingw-w64-x86_64-meson \
mingw64/mingw-w64-x86_64-libgee \
mingw64/mingw-w64-x86_64-gtk3 \
mingw64/mingw-w64-x86_64-glew \
mingw64/mingw-w64-x86_64-SDL2_image \
mingw64/mingw-w64-x86_64-SDL2_mixer \
mingw64/mingw-w64-x86_64-pango
```

### MacOS

On MacOS the client can be built using [Command Line Tools for macOS](https://developer.apple.com/download/more) and [MacPorts](https://www.macports.org/install.php).

Start by installing MacPorts and the developer tools.

Then run the following commands:
```
sudo port selfupdate
sudo port install \
git \
vala \
pkgconfig \
meson \
libgee \
gtk3 \
libsdl2 \
libsdl2_image \
libsdl2_mixer \
glew \
pango
```

### Linux (Debian based)

Run the following commands:
```
sudo aptitude install -y \
git \
valac \
gcc \
meson \
libgee-0.8-dev \
libgtk-3-dev \
libglew-dev \
libpango1.0-dev \
libsdl2-image-dev \
libsdl2-mixer-dev \
libsdl2-dev
```

## Build

Start by cloning the OpenRiichi repository with: ```git clone --recurse-submodules https://github.com/RRSlider/OpenRiichi.git```

Next, generate a build target with meson using `meson build -Dbuildtype=release` or `meson build -Dbuildtype=debug` depending on whether you want a release or debug build.

Build the target with ninja using: `ninja -C build`

You can also install the target by running: `ninja -C build install`

You can remove the installed target by running: `ninja -C build uninstall`

If the installation build succeeded, you should be able to launch the application by running `OpenRiichi`.

OpenRiichi requires the `Data` folder (found inside the `bin` folder) to be in the one of the search directories. OpenRiichi will add the `OpenRiichi` subdirectory of the default data directory of the OS (usually `/usr/share/OpenRiichi`) to the search path, along with the the current working directory and the executable directory.
An additional search path can be added during runtime by running OpenRiichi with the `--search-directory some_custom_directory` flag.

## IDE

The preferred editor to use is [Visual Studio Code](https://code.visualstudio.com).
It works on all operating systems which are supported for OpenRiichi, and has several extensions for Vala in the Visual Studio Marketplace.

### Windows

Setting up building and debugging for VSCode in windows requires a few tweaks. 

First we need to add these MSYS2 directories to our `path` environment variable (in case of the default MSYS2 install path): `C:\msys64\usr\bin` and `C:\msys64\mingw64\bin`

Create or edit your `tasks.json` file and add the following build command:
```
{
    "version": "2.0.0",
    "command": "bash",
    "args": [
        "-l",
        "-c",
        "ninja -C build"
    ],
    "problemMatchers": [
        "$valac"
    ],
    "group": {
        "kind": "build",
        "isDefault": true
    }
}
```

This should allow you to run incremental builds from within VSCode.

For debugging you will need a MinGW-w64 version of GDB. A release package can be found [here](https://sourceforge.net/projects/mingw-w64/files/Toolchains%20targetting%20Win64/Personal%20Builds/mingw-builds). Go to the latest release folder and download the `x64_64-posix-seh` package. Extract the containing `mingw64` folder to a location of your choice.

Your `launch.json` should look like the following:
```
{
    "version": "0.2.0",
    "configurations": [
        {
            "name": "Debug",
            "type": "cppdbg",
            "request": "launch",
            "program": "${workspaceRoot}/build/OpenRiichi.exe",
            "args": ["--debug", "--working-directory", "${workspaceFolder}/bin"],
            "cwd": "${workspaceFolder}",
            "MIMode": "gdb",
            "miDebuggerPath": "path_to_your_mingw64/bin/gdb.exe",
            "setupCommands": [
                {
                    "description": "Enable pretty-printing for gdb",
                    "text": "-enable-pretty-printing",
                    "ignoreFailures": false
                }
            ]
        }
    ]
}
```

Where you should replace `path_to_your_mingw64` with the path to the `mingw64` folder you extracted earlier. You should now be able to debug the application with features such as breakpoints, callstacks, threads, and, variable inspection.

# License

OpenRiichi is licensed under [GPLv3](https://www.gnu.org/licenses/quick-guide-gplv3.en.html).
Feel free to make any changes and submit a pull request.
