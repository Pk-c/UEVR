# Compiling UEVR

## Necessary prerequisites

Your GitHub account must have access to the [EpicGames](https://github.com/EpicGames/) GitHub organization. If you do not have access, you will not be able to compile UEVR.

This is because the [UESDK](https://github.com/praydog/UESDK) submodule is a fork of the [EpicGames/UnrealEngine](https://github.com/EpicGames/UnrealEngine) repository. You must have an SSH key set up with your GitHub account and an SSH agent running in order to clone the UESDK submodule.

A C++23 compatible compiler is required. The release workflow uses Visual Studio 2026 and MSVC.

CMake is required.

## Compiling

###  Clone the repository

#### SSH
```
git clone git@github.com:praydog/UEVR.git
```

#### HTTPS
```
git clone https://github.com/praydog/UEVR
```

### Initialize the submodules

```
git submodule update --init --recursive
```

### Set up CMake

#### Command line

```
cmake -S . -B build -G "Visual Studio 18 2026" -A x64 -DCMAKE_BUILD_TYPE=Release
cmake --build build --config Release --target uevr
```

The DLL for an embedded launcher is `build/bin/uevr/UEVRBackend.dll`. The build also copies `openvr_api.dll` to that directory. Use `Visual Studio 17 2022` as the generator if you have Visual Studio 2022 installed.

### Embedded settings menu

This fork builds with `UEVR_CUSTOM_MENU=ON` by default. The in-game overlay starts closed, and L3+R3 toggles a Lua settings panel once per press. The shortcut is available on XInput gamepads and VR controllers mapped through UEVR's XInput path. Set `-DUEVR_CUSTOM_MENU=OFF` at CMake configure time for the upstream menu behavior.

Copy [custom_config_menu.lua](lua-api/examples/custom_config_menu.lua) to `%APPDATA%\UnrealVRMod\<GameExeName>\scripts`, using the executable name without `.exe`. Change the title and controls inside `uevr.lua.set_config_menu(title, draw)`. Register one menu per game and call ImGui widget functions directly inside `draw`. UEVR provides the window and calls `draw` on the game thread while the panel is open. A profile with no registered menu uses normal gameplay input for L3+R3.

The example stores settings under the same profile's `data` directory. Replace the sample checkbox and slider with calls into your mod to apply its settings.

#### VSCode

1. Install the [CMake Tools](https://marketplace.visualstudio.com/items?itemName=ms-vscode.cmake-tools) extension
2. Open the UEVR folder in VSCode
3. Press `Ctrl+Shift+P` and select `CMake: Configure`
4. When "Select a kit" appears, select `Visual Studio Community 2022 Release - amd64`
5. Select the desired build config (usually `Release` or `RelWithDebInfo`)
6. You should now be able to compile UEVR by pressing `Ctrl+Shift+P` and selecting `CMake: Build` or by pressing `F7`
