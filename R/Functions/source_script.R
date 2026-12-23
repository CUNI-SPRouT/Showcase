source_script <- function(script_path_full) {
  assertthat::assert_that(
    is.character(script_path_full),
    msg = "'script_path_full' must be a character string."
  )

  usethis::ui_info(
    paste0("Sourcing script '", script_path_full, "'.")
  )

  source(
    script_path_full
  )
}
