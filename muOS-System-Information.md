## muOS Theme Structure

Custom themes must follow the muOS theme structure to ensure compatibility. For details, see the [muOS Themes documentation](https://muos.dev/themes).

## muOS System Scripts

muOS uses various scripts to perform system actions on the fly. For example, `extract.sh` extracts archives and installs packages.

Available scripts in `/opt/muos/script/mux/`:

```text
|-- extract.sh
|-- find.sh
|-- frontend.sh
|-- hotkey.sh
|-- idle.sh
|-- launch.sh
|-- metacut.sh
|-- migrate.sh
|-- playbgm.sh
|-- quit.sh
|-- screenshot.sh
|-- sdl_map.sh
|-- sync.sh
|-- track.sh
`-- tweak.sh
```

## Environment Variables

You can set environment variables in your launch script and access them in your application. This is useful, for example, for setting directories or reading device information.

```bash
# Get screen dimensions from device configuration
SCREEN_WIDTH=$(GET_VAR device mux/width)
SCREEN_HEIGHT=$(GET_VAR device mux/height)
```

To view all available environment variables:

```bash
printenv | sort
```

## Configuration Files

muOS uses two main configuration files, one for device-specific settings and one for global settings.

```bash
DEVICE_CONFIG=/opt/muos/device/rgcubexx-h/config.ini
GLOBAL_CONFIG=/opt/muos/config/config.ini
```

