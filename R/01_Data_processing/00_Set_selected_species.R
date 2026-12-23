#----------------------------------------------------------#
#
#
#                    SPROuT: Showcase
#
#                 Set the selected species
#
#
#                       O. Mottl
#                         2025
#
#----------------------------------------------------------#

#----------------------------------------------------------#
# 0. Setup -----
#----------------------------------------------------------#

library(here)

source(
  here::here("R/___setup_project___.R")
)

if (
  !exists("selected_species")
) {
  usethis::ui_oops(
    paste(
      "No species selected, using default: 'Arnica montana'.",
      "To select another species,",
      "please define 'selected_species' variable in `R/Run_project.R`",
      " before running this script."
    )
  )
  selected_species <-
    "Arnica montana"
}

#----------------------------------------------------------#
# 1. Save -----
#----------------------------------------------------------#

readr::write_rds(
  x = selected_species,
  file = here::here("Data/Processed/Species/selected_species.rds"),
  compress = "gz"
)
