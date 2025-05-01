## muOS Theme Structure

Custom themes must follow the muOS theme structure to ensure compatibility. For details, see the [muOS Themes documentation](https://muos.dev/themes).

## Support for Alternate Themes

To enable alternates for your theme, create an `active.txt` file. For details, see the [muOS Themes documentation](https://muos.dev/themes/theme_alternative.html#active-text).

## Support for Different Resolutions

Your theme can target various devices with these supported screen resolutions:

- **640x480** – RG35X and RG40XX devices (standard base resolution)
- **720x720** – RG CubeXX
- **720x480** – RG34XX/480p HDMI
- **720x576** – 576p HDMI
- **1280x720** – TrimUI Smart Pro/720p HDMI
- **1024x768** – TrimUI Brick

*Source: [Discord discussion thread](https://discord.com/channels/1152022492001603615/1183965106988666980/1355274684199079946)*

### Implementation Methods

There are two main approaches to handle different screen resolutions:

See the application's LÖVE configuration file. The LÖVE configuration file sets the default resolution to 640x480, but the additional settings allow the application to scale to different resolutions. The `love.load`function stores the actual dimensions to state by reading them using `love.graphics`:

```lua
state.screenWidth, state.screenHeight = love.graphics.getDimensions()
```

Alternatively, you can use the muOS `GET_VAR` function to get the screen dimensions when launching the application then pass the width and height as arguments:

```bash
WIDTH=$(GET_VAR device mux/width)
HEIGHT=$(GET_VAR device mux/height)
love . --screen-width $WIDTH --screen-height $HEIGHT
```

### UI Scaling Considerations

In addition, certain UI elements must be drawn considering the screen resolution, for example, font size is calculated based on the screen resolution.
