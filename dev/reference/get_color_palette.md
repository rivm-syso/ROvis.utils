# Return a color palette

This function returns a predefined color palette based on the specified
palette name. Custom color palettes can also be provided using
hexadecimal color codes. If `custom_colors` is unnamed, this function
names the colors by position (from 1 to `length(custom_colors)`).

## Usage

``` r
get_color_palette(palette_name, custom_colors = NULL)
```

## Arguments

- palette_name:

  A string specifying the name of the palette. Valid options are "full",
  "categorical", "gender_con", "gender_unc", "greys", and "custom".
  Note, these might differ for other themes.

- custom_colors:

  An optional character vector of hexadecimal color codes. This
  parameter is required if `palette_name` is "custom".

## Value

A named character vector of hexadecimal color codes representing the
selected color palette.

## See also

Other ggplot2:
[`ro_check_if_font_available()`](https://rivm-syso.github.io/ROvis.utils/dev/reference/ro_check_if_font_available.md),
[`ro_color_categorical()`](https://rivm-syso.github.io/ROvis.utils/dev/reference/ro_color_categorical.md),
[`ro_color_palette()`](https://rivm-syso.github.io/ROvis.utils/dev/reference/ro_color_palette.md),
[`ro_color_seq()`](https://rivm-syso.github.io/ROvis.utils/dev/reference/ro_color_seq.md),
[`ro_color_seq_named()`](https://rivm-syso.github.io/ROvis.utils/dev/reference/ro_color_seq_named.md),
[`ro_color_validate()`](https://rivm-syso.github.io/ROvis.utils/dev/reference/ro_color_validate.md),
[`ro_get_color_palette()`](https://rivm-syso.github.io/ROvis.utils/dev/reference/ro_get_color_palette.md),
[`ro_gg_create_palette()`](https://rivm-syso.github.io/ROvis.utils/dev/reference/ro_gg_create_palette.md),
[`ro_show_colors()`](https://rivm-syso.github.io/ROvis.utils/dev/reference/ro_show_colors.md),
[`ro_show_colors_get_df()`](https://rivm-syso.github.io/ROvis.utils/dev/reference/ro_show_colors_get_df.md)

## Examples

``` r
# Examples with a predefined palette
(ROvis.utils:::ro_get_color_palette("full"))
#>          lintblauw              paars       paars_tint90             violet 
#>          "#154273"          "#42145f"          "#542b6f"          "#a90061" 
#>         robijnrood               roze       roze_tint110               rood 
#>          "#ca005d"          "#f092cd"          "#d783b8"          "#d52b1e" 
#>             oranje         donkergeel               geel        donkerbruin 
#>          "#e17000"          "#ffb612"          "#f9e11e"          "#673327" 
#>              bruin        donkergroen              groen           mosgroen 
#>          "#94710a"          "#275937"          "#39870c"          "#777b00" 
#>          mintgroen  mintgroen_tint110        donkerblauw         hemelblauw 
#>          "#76d2b6"          "#6abca3"          "#01689b"          "#007bc7" 
#>         lichtblauw lichtblauw_tint110 
#>          "#8fcae7"          "#80b5cf" 
(ROvis.utils:::ro_get_color_palette("gender_unc"))
#>      paars_tint90        donkergeel mintgroen_tint110 
#>         "#542b6f"         "#ffb612"         "#6abca3" 

# Example with a custom palette using hexcodes directly
(ROvis.utils:::ro_get_color_palette("custom", c("#FF5733", "#33FF57", "#3357FF")))
#>   #FF5733   #33FF57   #3357FF 
#> "#ff5733" "#33ff57" "#3357ff" 

# Example using 'ro_color()'
(ROvis.utils:::ro_get_color_palette("custom", ro_color_seq(ro_color("robijnrood_tint15"),
ro_color("robijnrood"), 12)))
#>   #F7D8E6   #F5C9D9   #F3B9CB   #F0AABE   #ED9AB1   #E98BA5   #E57B98   #E06A8C 
#> "#f7d8e6" "#f5c9d9" "#f3b9cb" "#f0aabe" "#ed9ab1" "#e98ba5" "#e57b98" "#e06a8c" 
#>   #DB5880   #D64574   #D02E68   #CA005D 
#> "#db5880" "#d64574" "#d02e68" "#ca005d" 
```
