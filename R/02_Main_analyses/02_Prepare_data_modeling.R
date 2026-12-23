#----------------------------------------------------------#
#
#
#                    SPROuT: Showcase
#
#               Prepare data for modeling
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
# 1. load data -----
#----------------------------------------------------------#

selected_species <-
  readr::read_rds(
    here::here("Data/Processed/Species/selected_species.rds")
  )

data_species_presence <-
  selected_species %>%
  janitor::make_clean_names() %>%
  paste0(
    "Data/Processed/Species/data_species_",
    .,
    "_filtered.rds"
  ) %>%
  here::here() %>%
  readr::read_rds()

data_species_absences <-
  selected_species %>%
  janitor::make_clean_names() %>%
  paste0(
    "Data/Processed/Species/data_species_",
    .,
    "_absences.rds"
  ) %>%
  here::here() %>%
  readr::read_rds()

data_bioclim_raster <-
  here::here("Data/Processed/Climate/data_bioclim_raster.tif") %>%
  terra::rast()

#----------------------------------------------------------#
# 2. Merge Species data -----
#----------------------------------------------------------#

data_species_merged <-
  data_species_presence %>%
  dplyr::mutate(
    presence = dplyr::case_when(
      .default = 0,
      occurrence_status %in% c("PRESENT", "DETECTED") ~ 1
    )
  ) %>%
  dplyr::select(,
    long = decimal_longitude,
    lat = decimal_latitude,
    presence
  ) %>%
  dplyr::bind_rows(
    data_species_absences %>%
      dplyr::mutate(presence = 0)
  )

#----------------------------------------------------------#
# 3. Extract climate data -----
#----------------------------------------------------------#

data_bioclim_extracted <-
  terra::extract(
    x = data_bioclim_raster,
    y = terra::vect(
      data_species_merged %>%
        dplyr::select(long, lat),
      geom = c("long", "lat"),
      crs = "EPSG:4326"
    )
  ) %>%
  as.data.frame() %>%
  tibble::as_tibble()


data_species_and_climate <-
  data_species_merged %>%
  dplyr::bind_cols(
    data_bioclim_extracted %>%
      dplyr::select(-ID)
  )

#----------------------------------------------------------#
# 4. Split into training and testing sets -----
#----------------------------------------------------------#

set.seed(1234)
vec_fold_ids <-
  predicts::folds(
    x = data_species_and_climate,
    k = 5,
    by = data_species_and_climate$presence
  )

data_to_model <-
  data_species_and_climate %>%
  dplyr::mutate(
    fold_id = vec_fold_ids,
    type = dplyr::case_when(
      .default = "training",
      fold_id == 1 ~ "testing"
    )
  ) %>%
  base::split(.$type)



#----------------------------------------------------------#
# 5. Save -----
#----------------------------------------------------------#

paste0(
  "Data/Processed/Modeling/data_to_model_",
  janitor::make_clean_names(selected_species),
  ".rds"
) %>%
  here::here() %>%
  readr::write_rds(
    x = data_to_model,
    file = .
  )
