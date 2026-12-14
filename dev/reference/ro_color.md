# Return hex code of selected theme color names

Accepts base color names such as `"hemelblauw"` and tint names such as
`"hemelblauw_tint75"` By default, base colors are read from the package
configuration. You can optionally supply `base_colors` to override them,
which is useful for testing. Also accepts valid R color names (e.g.
`"red"`, `"steelblue"`) and hex codes (e.g. "#FF0000"), optionally with
a `_tintXX` suffix, e.g. `"red_tint50"`

## Usage

``` r
ro_color(color_name = "hemelblauw", base_colors = NULL)
```

## Arguments

- color_name:

  Character vector of color names.

- base_colors:

  Optional named character vector of base colors. If `NULL`, colors are
  read from the package configuration.

## Value

A named character vector of hex colour codes.
