## Building and Deploying

1. Connect your handheld to your network via *Configuration* > *Wi-Fi Network* and note its IP address.
1. Enable SFTP access via *Configuration* > *Web Services* > *SFTP + Filebrowser*. The default credentials are `root` for both username and password.
1. Enable SSH access via *Configuration* > *Web Services* > *Secure Shell*.
1. Generate your private key

    ```bash
    ssh-keygen -t ed25519 ~/.ssh/id_ed25519

    # Optionally, specify filename with `-f` and a passphrase with `-N`
    ssh-keygen -t ed25519 -f ~/.ssh/my_key -N "my_passphrase"
    ```

1. Find your handheld's IP address via *Configuration* > *Connectivity* > *Wi-Fi Network*
1. Upload the public key to the remote machine (handheld) to enable passwordless authentication:

    ```bash
    ssh-copy-id -i ~/.ssh/id_ed25519.pub root@<HANDHELD-IP>
    ```

1. Run the build script to package the application and optionally deploy to your handheld (if you provide path to private key and handheld IP) and optionally clean files from previous installation before deploying. See build script documentation for more information. Usage:

    ```bash
    ./build.sh [--clean] [<PRIVATE_KEY_PATH>] [<HANDHELD_IP>]

    # Examples
    ./build.sh
    ./build.sh ~/.ssh/id_ed25519 192.168.68.123
    ./build.sh --clean ~/.ssh/id_ed25519 192.168.68.123
    ```

## Clean Installation

When installing a new version of the application, old files are not automatically removed from the handheld. While this typically does not cause issues (as the new code no longer references these files), you can perform a clean installation using the `--clean` flag with the build script, e.g.:

```bash
./build.sh --clean ~/.ssh/id_ed25519 192.168.68.123
```

The files to be deleted during clean installation are specified in the build script, covering both SD1 and SD2 locations.

To manually identify *most* files from previous installations, SSH into the handheld and use `find` to list all files and directories containing `aesthetic` in their name (case-insensitive):

```bash
find / \( -type f -o -type d \) -iname "*aesthetic*" 2>/dev/null
```

## Local Development on macOS

**Note:** Running the application on Windows or Linux is not documented here, but should be a similar process.

Aesthetic can be tested locally on any platform with LÖVE installed. Set up your development environment as follows:

```bash
# Clone the repository
git clone http://github.com/joneavila/aesthetic
cd aesthetic/src

# Create a symlink to `assets`
ln -s ../assets assets

# Export required environment variables
export ROOT_DIR="some/path"
export TEMPLATE_DIR="some/path"

# Launch the application
cd ..
love src
```

**Note:** Environment variables are defined in the [launch script](https://github.com/joneavila/aesthetic/blob/main/mux_launch.sh). The theme creation feature expects muOS system paths and thus is only functional on muOS handhelds, although you may debug other UI aspects and functionality on your machine.

## Utility Scripts

The `utils/` directory contains several scripts, including:

- `compare_themes.sh` - Compares two muOS themes by analyzing directory structures and file contents
- `convert_font_to_binary.sh` - Converts font files to binary format for muOS
- `generate_template_glyphs.py` - Converts SVG icons to PNG format using the glyph map `glyph_map.txt`, which maps output paths for glyph images to input SVG files
- `print_average_glyph_dimensions.sh` - Calculates the average dimensions of PNG glyphs in a directory, useful for setting the size of generated glyphs

See their documentation for more information.

## Recommended Code Quality Tools

- [Lua Language Server](https://luals.github.io) – IDE/text editor integration
- [Luacheck](https://github.com/mpeterv/luacheck) – Static analysis, linting
- [Stylua](https://github.com/JohnnyMorganz/StyLua) – Code formatting

Add libraries to `.luacheckrc` to ignore these files and keep them as-is. You can also add `---@diagnostic disable: <warning-name>` to specific files to suppress language server warnings.

## Logging and Debugging

The application sets up logging by redirecting output to a text file, this is done in the launch script. To print the latest log:

```bash
ssh root@<DEVICE-IP> "cd /mnt/mmc/MUOS/application/Aesthetic/.aesthetic/logs && cat \"\$(ls -t | head -n1)\""
```
