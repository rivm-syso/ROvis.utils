# ro_color_palette wrapper

This function is a wrapper for the function ro_get_color_palette This
function will likely be phased out in the future.

## Usage

``` r
ro_color_palette(palette_name = "categorical", custom_colors = NULL)
```

## Arguments

- palette_name:

  one of:

  - "full": all 18 RIVM colors (full color, 100% tint)

  - "categorical": best palette for visualizing categories (no variation
    in tint, good contrast differences)

  - "gender_con": gender conventional

  - "gender_unc": gender unconventional

  - "greys": all 7 grey tints

- custom_colors:

  default = NULL, only used when custom palette_name is defined. handy
  for
  [`ro_show_colors()`](https://rivm-syso.github.io/ROvis.utils/dev/reference/ro_show_colors.md).

## Value

named vector with hex color codes @param palette_name

named vector with hex color codes

## See also

Other ggplot2:
[`get_color_palette()`](https://rivm-syso.github.io/ROvis.utils/dev/reference/get_color_palette.md),
[`ro_check_if_font_available()`](https://rivm-syso.github.io/ROvis.utils/dev/reference/ro_check_if_font_available.md),
[`ro_color_categorical()`](https://rivm-syso.github.io/ROvis.utils/dev/reference/ro_color_categorical.md),
[`ro_color_seq()`](https://rivm-syso.github.io/ROvis.utils/dev/reference/ro_color_seq.md),
[`ro_color_seq_named()`](https://rivm-syso.github.io/ROvis.utils/dev/reference/ro_color_seq_named.md),
[`ro_color_validate()`](https://rivm-syso.github.io/ROvis.utils/dev/reference/ro_color_validate.md),
[`ro_get_color_palette()`](https://rivm-syso.github.io/ROvis.utils/dev/reference/ro_get_color_palette.md),
[`ro_gg_create_palette()`](https://rivm-syso.github.io/ROvis.utils/dev/reference/ro_gg_create_palette.md),
[`ro_show_colors()`](https://rivm-syso.github.io/ROvis.utils/dev/reference/ro_show_colors.md),
[`ro_show_colors_get_df()`](https://rivm-syso.github.io/ROvis.utils/dev/reference/ro_show_colors_get_df.md)

Other ggplotly:
[`ro_check_if_font_available()`](https://rivm-syso.github.io/ROvis.utils/dev/reference/ro_check_if_font_available.md),
[`ro_color_categorical()`](https://rivm-syso.github.io/ROvis.utils/dev/reference/ro_color_categorical.md),
[`ro_color_seq()`](https://rivm-syso.github.io/ROvis.utils/dev/reference/ro_color_seq.md),
[`ro_color_seq_named()`](https://rivm-syso.github.io/ROvis.utils/dev/reference/ro_color_seq_named.md),
[`ro_get_color_palette()`](https://rivm-syso.github.io/ROvis.utils/dev/reference/ro_get_color_palette.md)

Other plotly:
[`ro_check_if_font_available()`](https://rivm-syso.github.io/ROvis.utils/dev/reference/ro_check_if_font_available.md),
[`ro_color_categorical()`](https://rivm-syso.github.io/ROvis.utils/dev/reference/ro_color_categorical.md),
[`ro_color_seq()`](https://rivm-syso.github.io/ROvis.utils/dev/reference/ro_color_seq.md),
[`ro_color_seq_named()`](https://rivm-syso.github.io/ROvis.utils/dev/reference/ro_color_seq_named.md),
[`ro_get_color_palette()`](https://rivm-syso.github.io/ROvis.utils/dev/reference/ro_get_color_palette.md)

## Examples

``` r
ROvis.utils::ro_color_palette("categorical")
#>        hemelblauw        donkergeel        robijnrood      paars_tint90 
#>         "#007bc7"         "#ffb612"         "#ca005d"         "#542b6f" 
#> mintgroen_tint110            oranje             groen       donkerbruin 
#>         "#6abca3"         "#e17000"         "#39870c"         "#673327" 
```
