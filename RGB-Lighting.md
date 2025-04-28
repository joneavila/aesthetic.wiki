
## The `rgb/rgbconf.sh` file

- A theme sets RGB lighting using a `rgbconf.sh` file, located `rgb/rgbconf.sh`
- Aesthetic creates this file depending on the user's selections in the `rgb.lua` screen

An example, sourced from the default muOS Pixie theme:

```bash
/opt/muos/device/current/script/led_control.sh 1 76 225 173 1 225 173 1
```

- The config file references muOS `led_control.sh` script, used to set RGB lighting
- The script arguments depend on the LED mode

## RGB Modes

- **LED Mode 1: Solid Color (No Effects)**
  - Usage: `$0 1 <brightness_value> <right_joystick_r> <right_joystick_g> <right_joystick_b> <left_joystick_r> <left_joystick_g> <left_joystick_b>`
  - Example: `$0 1 255 255 0 0 0 0 255` (Right joystick color red, left joystick color blue)
  - Randomize: `$0 1 <brightness_value> randomize` (Randomize RGB values and send to /dev/ttyS5 until stopped)
- **LED Mode 2: Solid Color (Breathing, Fast)**
  - Usage: `$0 2 <brightness_value> <r_value> <g_value> <b_value>`
  - Example: `$0 2 255 0 255 0` (Green color at maximum brightness with fast breathing effect)
- **LED Mode 3: Solid Color (Breathing, Medium)**
  - Usage: `$0 3 <brightness_value> <r_value> <g_value> <b_value>`
  - Example: `$0 3 255 0 0 255` (Blue color at maximum brightness with medium breathing effect)
- **LED Mode 4: Solid Color (Breathing, Slow)**
  - Usage: `$0 4 <brightness_value> <r_value> <g_value> <b_value>`
  - Example: `$0 4 255 255 255 0` (Yellow color at maximum brightness with slow breathing effect)
- **LED Mode 5: Monochromatic Rainbow (Cycle Between RGB Colors)**
  - Usage: `$0 5 <brightness_value> <speed_value>`
  - Example: `$0 5 255 100` (Monochromatic rainbow effect at maximum brightness with speed 100)
- **LED Mode 6: Multicolor Rainbow (Rainbow Swirl Effect)**
  - Usage: `$0 6 <brightness_value> <speed_value>`
  - Example: `$0 6 255 100` (Multicolor rainbow swirl effect at maximum brightness with speed 100)

## References

- [MustardOS/application](https://github.com/MustardOS/application) > [RGB Controller application](https://github.com/MustardOS/application/tree/main/RGB%20Controller) – The built-in RGB controller application
