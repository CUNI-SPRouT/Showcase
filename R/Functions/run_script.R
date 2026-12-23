run_script <- function(
    script_path,
    quit_if_detected = NULL) {
  assertthat::assert_that(
    is.character(script_path),
    msg = "'script_path' must be a character string."
  )

  script_path_full <- here::here(script_path)

  if (
    is.null(quit_if_detected) == TRUE
  ) {
    source_script(
      script_path_full
    )

    return(NULL)
  }

  quit_path_full <- here::here(quit_if_detected)

  if (
    file.exists(quit_path_full)
  ) {
    return(NULL)
  }


  source_script(
    script_path_full
  )

  return(NULL)
}
