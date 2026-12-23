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


#----------------------------------------------------------#
# 2. Run model -----
#----------------------------------------------------------#

data_to_fit <-
  data_to_model %>%
  purrr::chuck("training") %>%
  dplyr::select(
    -c(long, lat, fold_id, type)
  )

mod_1 <-
  stats::glm(
    data = data_to_fit,
    formula = presence ~ .,
    family = binomial(link = "logit")
  )

mod_0 <-
  stats::glm(
    data = data_to_fit,
    formula = presence ~ 1,
    family = binomial(link = "logit")
  )

mod_merge <-
  list(
    full_model = mod_1,
    null_model = mod_0
  )

#----------------------------------------------------------#
# 3. Save -----
#----------------------------------------------------------#

paste0(
  "Data/Processed/Modeling/model_",
  janitor::make_clean_names(selected_species),
  ".rds"
) %>%
  here::here() %>%
  readr::write_rds(
    x = mod_merge,
    file = .
  )
