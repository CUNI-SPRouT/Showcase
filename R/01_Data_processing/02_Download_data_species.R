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


#----------------------------------------------------------#
# 2. Data download -----
#----------------------------------------------------------#

data_species_raw <-
  rgbif::occ_data(
    scientificName = selected_species,
    hasCoordinate = TRUE,
    decimalLongitude = paste0(x_lim, collapse = ","),
    decimalLatitude = paste0(y_lim, collapse = ","),
    limit = 10e3,
    year = "1999,2020",
    basisOfRecord = "HUMAN_OBSERVATION"
  )


#----------------------------------------------------------#
# 2. Data wrangling -----
#----------------------------------------------------------#

set.seed(1234)
# extract data
data_species <-
  data_species_raw %>%
  purrr::pluck("data") %>%
  dplyr::select(
    key,
    decimalLatitude,
    decimalLongitude,
    occurrenceStatus,
    coordinateUncertaintyInMeters
  ) %>%
  dplyr::slice_sample(
    n = 1e3
  )


#----------------------------------------------------------#
# 3. Save -----
#----------------------------------------------------------#

readr::write_rds(
  x = data_species,
  file = here::here(
    paste0(
      "Data/Processed/Species/data_species_",
      janitor::make_clean_names(selected_species),
      ".rds"
    )
  ),
  compress = "gz"
)
