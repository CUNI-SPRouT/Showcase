#----------------------------------------------------------#
#
#
#                    SPROuT: Showcase
#
#                Download the climatic data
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
# 1. Data download -----
#----------------------------------------------------------#

data_bioclim_raster <-
  geodata::worldclim_country(
    country = "CZE",
    var = "bio",
    res = 5,
    path = here("Data/Input")
  )

#----------------------------------------------------------#
# 2. Data wrapping -----
#----------------------------------------------------------#

data_bioclim_raster_crop <-
  terra::crop(
    x = data_bioclim_raster,
    y = terra::ext(
      x_lim[1],
      x_lim[2],
      y_lim[1],
      y_lim[2]
    )
  )


data_bioclim <-
  data_bioclim_raster_crop %>%
  as.data.frame(xy = TRUE) %>%
  tibble::as_tibble() %>%
  dplyr::rename(
    long = x,
    lat = y
  ) %>%
  janitor::clean_names()


#----------------------------------------------------------#
# 2. Save -----
#----------------------------------------------------------#

terra::writeRaster(
  x = data_bioclim_raster_crop,
  filename = here::here("Data/Processed/Climate/data_bioclim_raster.tif"),
  overwrite = TRUE
)

readr::write_rds(
  x = data_bioclim,
  file = here::here("Data/Processed/Climate/data_bioclim.rds"),
  compress = "gz"
)
