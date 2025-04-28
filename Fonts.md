# Fonts

## Font Selection

When choosing fonts for applications or themes, consider fonts that support multiple languages beyond English. Check [muOS translation status](https://hosted.weblate.org/projects/muos/mux/) for supported languages and translation status.

## Header and Footer Fonts

To set different fonts for the header and footer sections, add the font files `font/footer/default.bin` and `font/header/default.bin` to your generated themes. See: [muOS Themes > Custom Fonts](https://muos.dev/themes/fonts.html)

## Font Conversion

Convert font files to the required binary format using the provided [script](https://todo-link.com):

```bash
./utils/convert_font_to_binary.sh <path-to-font> [size]
```

## Font Size Optimization

Reduce font file sizes by including only the necessary glyphs:

```bash
# Install the required tools
pip install fonttools

# Create a subset with only specified characters
pyftsubset font.otf --output-file=font-subset.otf --text="abc123"

# Inspect the resulting font
ttx -l font-subset.otf
```

- [Fonttools Installation](https://github.com/fonttools/fonttools?tab=readme-ov-file#installation)
