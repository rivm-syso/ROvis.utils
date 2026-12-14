# Get ROVIS-related environment variables

Convenience wrapper around
[`Sys.getenv()`](https://rdrr.io/r/base/Sys.getenv.html) to fetch
`ROVIS_STYLE` and `ROVIS_STYLE_LOCATION` (or any subset).

## Usage

``` r
ro_get_config_env(var = c("ROVIS_STYLE", "ROVIS_STYLE_LOCATION"))
```

## Arguments

- var:

  Character vector of environment variable names to fetch. Defaults to
  `c("ROVIS_STYLE", "ROVIS_STYLE_LOCATION")`.

## Value

A named character vector with the values of the requested environment
variables. Missing variables are returned as `NA`.

To easily update these variables in your `.Renviron` file, you can use:


    usethis::edit_r_environ()

and then add or edit the lines:


    ROVIS_STYLE=...
    ROVIS_STYLE_LOCATION=...

After saving, restart R so the changes take effect.

## Examples

``` r
if (FALSE) { # \dontrun{
ro_get_rovis_env("ROVIS_STYLE")
ro_get_rovis_env(c("ROVIS_STYLE", "ROVIS_STYLE_LOCATION"))
} # }
```
