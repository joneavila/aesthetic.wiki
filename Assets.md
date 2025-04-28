The animated preview in `README.md` shows muOS with various theme settings, now available as built-in presets.

To create a new preview:

1. Capture screenshots using `Menu` + `Power` on handheld
2. Assemble screenshots in video editor, such as iMovie, 1 second per image
3. Process with FFmpeg to crop to display dimensions, loop, and convert to WEBP:

```bash
ffmpeg -i input.mp4 -vf "setpts=0.5*PTS,crop=in_h*4/3:in_h" -r 10 -loop 0 output.webp
```

**Note:** The preview can be created using only images and FFmpeg if you are an FFmpeg wizard. If you have a script to do this, please submit a PR!
