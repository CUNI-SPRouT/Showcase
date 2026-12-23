#----------------------------------------------------------#
#
#
#                    SPROuT: Showcase
#
#                    run the project
#
#
#                       O. Mottl
#                         2025
#
#----------------------------------------------------------#

# Run the whole project by sourcing all the necessary scripts


#----------------------------------------------------------#
# 0. Selected species -----
#----------------------------------------------------------#

# You can look up if your species is available on GBIF here:
# https://powo.science.kew.org/

selected_species <-
  "Arnica montana"

source(
  here::here("R/01_Data_processing/00_Set_selected_species.R")
)


#----------------------------------------------------------#
# 1. Setup -----
#----------------------------------------------------------#

library(here)

source(
  here::here("R/___setup_project___.R")
)


#----------------------------------------------------------#
# 2. Regenerate report -----
#----------------------------------------------------------#

source(
  here::here("R/03_Report/01_Generate_report.R")
)
