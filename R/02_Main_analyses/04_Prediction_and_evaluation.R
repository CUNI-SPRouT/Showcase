#----------------------------------------------------------#
#
#
#                    SPROuT: Showcase
#
#                      Run a model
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


data_to_model <-
  paste0(
    "Data/Processed/Modeling/data_to_model_",
    janitor::make_clean_names(selected_species),
    ".rds"
  ) %>%
  here::here() %>%
  readr::read_rds()

mods <-
  paste0(
    "Data/Processed/Modeling/model_",
    janitor::make_clean_names(selected_species),
    ".rds"
  ) %>%
  here::here() %>%
  readr::read_rds()


data_bioclim <-
  readr::read_rds(
    here::here("Data/Processed/Climate/data_bioclim.rds")
  )



data_bioclim_raster <-
  here::here("Data/Processed/Climate/data_bioclim_raster.tif") %>%
  terra::rast()

#----------------------------------------------------------#
# 2. Evaluate model -----
#----------------------------------------------------------#

data_testting <-
  data_to_model %>%
  purrr::chuck("testing") %>%
  split(.$presence)

mod_eval <-
  predicts::pa_evaluate(
    p = data_testting[["1"]],
    a = data_testting[["0"]],
    model = mods$full_model,
    type = "response"
  )


#----------------------------------------------------------#
# 3. Predict model -----
#----------------------------------------------------------#

data_predict <-
  data_bioclim %>%
  dplyr::mutate(
    predict_probability = predict.glm(mods$full_model,
      newdata = data_bioclim_raster,
      type = "response"
    ),
    predict_binary = dplyr::case_when(
      .default = 0,
      predict_probability >= mod_eval@thresholds$max_spec_sens ~ 1
    )
  ) %>%
  dplyr::select(
    long, lat, predict_probability, predict_binary
  )



#----------------------------------------------------------#
# 4. Save -----
#----------------------------------------------------------#

paste0(
  "Data/Processed/Modeling/model_eval_",
  janitor::make_clean_names(selected_species),
  ".rds"
) %>%
  here::here() %>%
  readr::write_rds(
    x = mod_eval,
    file = .
  )


paste0(
  "Data/Processed/Prediction/data_predict_",
  janitor::make_clean_names(selected_species),
  ".rds"
) %>%
  here::here() %>%
  readr::write_rds(
    x = data_predict,
    file = .
  )
