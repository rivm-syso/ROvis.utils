#' Initialize and read ROvis style (brand) color configuration
#'
#' Initializes the ROvis configuration by reading a YAML file containing
#' institute-specific style colors. The institute and config file
#' location can be overwritten via environment variables, unless
#' `ignore_env = TRUE`.
#'
#' Environment variables used:
#' \itemize{
#'   \item `ROVIS_STYLE` — Style name (e.g. `"RIVM"`, `"RIVM_ALT"`, ...)
#'   \item `ROVIS_STYLE_LOCATION` — path to the YAML config file (only folder)
#' }
#'
#' @param institute Character string giving the institute name to use.
#'   Defaults to `"RIVM"`. Overridden by `ROVIS_STYLE` if present and
#'   `ignore_env = FALSE`.
#' @param config_path Character string giving the path to the YAML
#'   configuration file. Defaults to `"inst/extdata/RIVM.yaml"`.
#'   Overridden by `ROVIS_STYLE_LOCATION` if present and `ignore_env = FALSE`.
#'   `ROVIS_STYLE_LOCATION` and `config_path` should be a folder.
#' @param ignore_env Logical, default `FALSE`. If `TRUE`, environment
#'   variables are ignored and only the function arguments are used.
#'
#' @param .from_load Boolean, internal use only.
#'
#' @return Invisibly returns the institute-specific configuration list
#'   (colors, palettes, etc.), and also stores it in the package-level
#'   environment `.ro_env` as:
#'   \itemize{
#'     \item `.ro_env$institute_config`
#'     \item `.ro_env$base_colors`
#'     \item `.ro_env$palettes`
#'   }
#'
#' @examples
#' \dontrun{
#'   # Default institute and default config path
#'   ro_init_config()
#'
#'   # Explicit institute and config path
#'   ro_init_config(institute = "RIVM", config_path = "path/to/config.yaml")
#'
#'   # Ignore environment variables and use only function arguments
#'   ro_init_config(ignore_env = TRUE)
#' }
#'
#' @export
ro_init_config <- function(
  institute = "RIVM",
  config_path = system.file("extdata", package = "ROvis.utils"),
  ignore_env = FALSE,
  .from_load = FALSE
) {
  cli_inform(
    "Initialising ROvis...",
    .frequency = if (.from_load) "once" else "always",
    .frequency_id = "rovis_init_welcome",
    class = "packageStartupMessage"
  )


  if (ignore_env) {
    cli_inform(
      "{.var ignore_env} has been set to {.val TRUE}, ignoring possible environment variables...",
      class = "packageStartupMessage"
    )
    env_institute <- NA
    env_config_path <- NA
  } else {
    env_institute <- Sys.getenv("ROVIS_STYLE", unset = NA)
    env_config_path <- Sys.getenv("ROVIS_STYLE_LOCATION", unset = NA)
  }
  # Check if environment variables are detected, if so overwrite function variables.
  if (!is.na(env_config_path) && env_config_path != "") {
    cli_inform(
      "Environment variable {.var ROVIS_STYLE_LOCATION} detected.",
      .frequency = if (.from_load) "once" else "always",
      .frequency_id = "rovis_init_env_path_detected",
      class = "packageStartupMessage"
    )
    config_path <- env_config_path
  }

  if (!is.na(env_institute)) {
    cli_inform(
      "Environment variable {.var ROVIS_STYLE} detected.",
      .frequency = if (.from_load) "once" else "always",
      .frequency_id = "rovis_init_env_inst_detected",
      class = "packageStartupMessage"
    )
    institute <- env_institute
  }

  file_location <- file.path(
    Sys.getenv("ROVIS_STYLE_LOCATION", unset = NA)
    , paste0(Sys.getenv("ROVIS_STYLE", unset = NA), ".yaml")
  )
  if (!utils::file_test("-f", file_location) && !is.na(Sys.getenv("ROVIS_STYLE_LOCATION", unset = NA))) {
    cli_inform(
      "ROVIS_STYLE_LOCATION and ROVIS_STYLE ({file_location}) do not make an existing file.
      Make sure that ROVIS_STYLE_LOCATION is a folder, and ROVIS_STYLE is the filename without.yaml",
      class = "packageStartupMessage"
    )
    env_institute <- NA
    env_config_path <- NA
  }

  tryCatch(
    {
      whole_config <- yaml::read_yaml(file.path(
        config_path,
        paste0(toupper(institute), ".yaml")
      ))
    },
    error = function(e) {
      cli_warn(
        c(
          "!" = "Something went wrong whilst trying to read {.val {institute}}
                 config file in location {.val {config_path}}",
          "i" = "Default institute (RIVM) has been loaded instead."
        )
      )

      institute <<- "RIVM"
      whole_config <<- yaml::read_yaml(
        file.path(system.file("extdata", package = "ROvis.utils"), "RIVM.yaml")
      )
    }
  )

  local_institute_config <- whole_config[[toupper(institute)]]

  if (is.null(local_institute_config)) {
    cli_inform(
      "{toupper(institute)} cannot be found in the list, using default (RIVM) instead",
      class = "packageStartupMessage"
    )
    local_institute_config <- whole_config[["RIVM"]]
  }

  .ro_env$institute_config <- local_institute_config
  .ro_env$base_colors <- .ro_env$institute_config$colors$base_colors
  .ro_env$palettes <- .ro_env$institute_config$colors$palettes

  cli_inform(
    c(
      "Successfully initialized ROvis for institute: {.val {institute}}, from location {.file {config_path}}.",
      "Want to change institute? See documentation for {.fn ro_init_config}."
    ),
    .frequency = if (.from_load) "once" else "always",
    .frequency_id = "rovis_init_completion",
    class = "packageStartupMessage"
  )
}


#' Get ROVIS-related environment variables
#'
#' Convenience wrapper around [Sys.getenv()] to fetch
#' `ROVIS_STYLE` and `ROVIS_STYLE_LOCATION` (or any subset).
#'
#' @param var Character vector of environment variable names to fetch.
#'   Defaults to `c("ROVIS_STYLE", "ROVIS_STYLE_LOCATION")`.
#'
#' @return A named character vector with the values of the requested
#'   environment variables. Missing variables are returned as `NA`.
#'
#' To easily update these variables in your `.Renviron` file, you can use:
#' \preformatted{
#' usethis::edit_r_environ()
#' }
#' and then add or edit the lines:
#' \preformatted{
#' ROVIS_STYLE=...
#' ROVIS_STYLE_LOCATION=...
#' }
#' After saving, restart R so the changes take effect.
#'
#' @examples
#' \dontrun{
#' ro_get_rovis_env("ROVIS_STYLE")
#' ro_get_rovis_env(c("ROVIS_STYLE", "ROVIS_STYLE_LOCATION"))
#' }
#'
#' @export
ro_get_config_env <- function(var = c("ROVIS_STYLE", "ROVIS_STYLE_LOCATION")) {
  Sys.getenv(var, unset = NA)
}
