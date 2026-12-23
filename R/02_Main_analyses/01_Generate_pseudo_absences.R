#----------------------------------------------------------#
#
#
#                    SPROuT: Showcase
#
#               Generate pseudo-absences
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
  here::here(
    paste0(
      "Data/Processed/Species/data_species_",
      janitor::make_clean_names(selected_species),
      "_filtered.rds"
    )
  ) %>%
  readr::read_rds()


#----------------------------------------------------------#
# 2. Generate raster to be sampled from -----
#----------------------------------------------------------#

rast_empty <- terra::rast()

ext(rast_empty) <- c(
  x_lim[1],
  x_lim[2],
  y_lim[1],
  y_lim[2]
)


#----------------------------------------------------------#
# 3. Generate pseudo-absences -----
#----------------------------------------------------------#

set.seed(1234)

data_pseudo_absences <-
  terra::spatSample(
    x = rast_empty,
    size = nrow(data_selected_species), # same number as our observed points
    xy = TRUE,
    values = FALSE,
    method = "random"
  )

data_pseudo_absences_coords <-
  data_pseudo_absences %>%
  as.data.frame() %>%
  tibble::as_tibble() %>%
  dplyr::rename(
    long = x,
    lat = y
  )

#----------------------------------------------------------#
# 4. Save -----
#----------------------------------------------------------#

readr::write_rds(
  x = data_pseudo_absences_coords,
  file = here::here(
    paste0(
      "Data/Processed/Species/data_species_",
      janitor::make_clean_names(selected_species),
      "_absences.rds"
    )
  ),
  compress = "gz"
)
