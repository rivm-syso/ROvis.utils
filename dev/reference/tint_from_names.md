# Resolve color names to hex codes

Resolve color names to hex codes

## Usage

``` r
tint_from_names(palette_names, base_colors)
```

## Arguments

- palette_names:

  Character vector of color names, with or without a `_tint<number>`
  suffix.

- base_colors:

  Optional named character vector of base colors. If `NULL`, colors are
  read from the package configuration.

## Value

A named character vector of hex colors.
