# Initialize and read ROvis huisstijl (brand) color configuration

Initializes the ROvis configuration by reading a YAML file containing
institute-specific huisstijl colors. The institute and config file
location can be overwritten via environment variables, unless
`ignore_env = TRUE`.

## Usage

``` r
ro_init_config(
  institute = "RIVM",
  config_path = system.file("extdata", package = "ROvis.utils"),
  ignore_env = FALSE,
  .from_load = FALSE
)
```

## Arguments

- institute:

  Character string giving the institute name to use. Defaults to
  `"RIVM"`. Overridden by `ROVIS_STYLE` if present and
  `ignore_env = FALSE`.

- config_path:

  Character string giving the path to the YAML configuration file.
  Defaults to `"inst/extdata/RO_instituten.yaml"`. Overridden by
  `ROVIS_STYLE_LOCATION` if present and `ignore_env = FALSE`.

- ignore_env:

  Logical, default `FALSE`. If `TRUE`, environment variables are ignored
  and only the function arguments are used.

- .from_load:

  Boolean, internal use only.

## Value

Invisibly returns the institute-specific configuration list (colors,
palettes, etc.), and also stores it in the package-level environment
`.ro_env` as:

- `.ro_env$institute_config`

- `.ro_env$base_colors`

- `.ro_env$palettes`

## Details

Environment variables used:

- `ROVIS_STYLE` — institute name (e.g. `"Default"`, `"RIVM"`, ...)

- `ROVIS_STYLE_LOCATION` — path to the YAML config file

## Examples

``` r
if (FALSE) { # \dontrun{
  # Default institute and default config path
  ro_init_config()

  # Explicit institute and config path
  ro_init_config(institute = "RIVM", config_path = "path/to/config.yaml")

  # Ignore environment variables and use only function arguments
  ro_init_config(ignore_env = TRUE)
} # }
```
