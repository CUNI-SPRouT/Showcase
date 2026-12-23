#----------------------------------------------------------#
#
#
#                    SPROuT: Showcase
#
#               Download the Species data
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


#----------------------------------------------------------#
# 1. Get selected species -----
#----------------------------------------------------------#

selected_species <-
  readr::read_rds(
    here::here("Data/Processed/Species/selected_species.rds")
  )

data_selected_species <-
  paste0(
    "Data/Processed/Species/data_species_",
    janitor::make_clean_names(selected_species),
    ".rds"
  ) %>%
  here::here() %>%
  readr::read_rds()


#----------------------------------------------------------#
# 2. Filter -----
#----------------------------------------------------------#

data_selected_species_filtered <-
  data_selected_species %>%
  dplyr::filter(
    coordinateUncertaintyInMeters < 100 | is.na(coordinateUncertaintyInMeters)
  ) %>%
  janitor::clean_names()

#----------------------------------------------------------#
# 3. Save -----
#----------------------------------------------------------#

readr::write_rds(
  x = data_selected_species_filtered,
  file = here::here(
    paste0(
      "Data/Processed/Species/data_species_",
      janitor::make_clean_names(selected_species),
      "_filtered.rds"
    )
  ),
  compress = "gz"
)
