#----------------------------------------------------------#
#
#
#                    SPROuT: Showcase
#
#                Render the QUARTO report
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
# 1. Render report -----
#----------------------------------------------------------#

quarto::quarto_render(
  input = here::here("R/03_Report/_Report.qmd"),
  output_file = "Showcase_Report",
  output_format = "html",
  execute_params = list(
    selected_species = selected_species
  )
)

#----------------------------------------------------------#
# 2. Move the report -----
#----------------------------------------------------------#

fs::file_copy(
  path = here::here("R/03_Report/Showcase_Report.html"),
  new_path = here::here("Outputs/Reports/Showcase_Report.html"),
  overwrite = TRUE
)

fs::file_delete(
  path = here::here("R/03_Report/Showcase_Report.html")
)

#----------------------------------------------------------#
# 3. Say where the report is -----
#----------------------------------------------------------#

message(
  "The report is saved in ",
  here::here("Outputs/Reports")
)
