#----------------------------------------------------------#
#
#
#                    SPROuT: Showcase
#
#                  Set up the environment
#
#
#                       O. Mottl
#                         2025
#
#----------------------------------------------------------#
# Configuration script with the variables that should be consistent throughout
#   the whole repo. It loads packages, defines important variables,
#   authorises the user, and saves config file.


#----------------------------------------------------------#
# 1. Load packages -----
#----------------------------------------------------------#

#--------------------------------------------------#
## 1.1 Install {here} for file navigation -----
#--------------------------------------------------#

if (
  "here" %in% utils::installed.packages()
) {
  library(here)
} else {
  # install package
  utils::install.packages("here")

  # load the package
  library(here)
}

#--------------------------------------------------#
## 1.2 Install {pak} for package management -----
#--------------------------------------------------#

if (
  "pak" %in% utils::installed.packages()
) {
  library(pak)
} else {
  # install package
  install.packages("pak", repos = "https://cran.rstudio.com")

  # load the package
  library(pak)
}


#--------------------------------------------------#
## 1.3 Install packages to the project ------
#--------------------------------------------------#

# install all packages in the lst from CRAN
sapply(
  c(
    "assertthat",
    "geodata",
    "here",
    "janitor",
    "knitr",
    "maps",
    "predicts",
    "quarto",
    "report",
    "rgbif",
    "rlang",
    "roxygen2",
    "terra",
    "tidyverse",
    "tinytable",
    "usethis"
  ),
  function(x) {
    if (
      x %in% utils::installed.packages()
    ) {
      library(x, character.only = TRUE)
    } else {
      message(paste0("Installing package: ", x))
      pak::pkg_install(x)
      # load the package
      library(x, character.only = TRUE)
    }
  }
)

#----------------------------------------------------------#
# 2. Define space -----
#----------------------------------------------------------#

current_date <- Sys.Date()

# project directory is set up by 'here' package, Adjust if needed
current_dir <- here::here()


#----------------------------------------------------------#
# 3. Load functions -----
#----------------------------------------------------------#

# get vector of general functions
fun_list <-
  list.files(
    path = here::here("R/Functions"),
    pattern = "*.R",
    recursive = TRUE
  )

# source them
if (
  length(fun_list) > 0
) {
  sapply(
    fun_list,
    function(x) {
      paste0("R/Functions/", x, sep = "") %>%
        here::here() %>%
        source()
    }
  )
}


#----------------------------------------------------------#
# 4. Define variables -----
#----------------------------------------------------------#

# geographical extent for climate data download
x_lim <-
  c(12, 18.9)

y_lim <-
  c(48.5, 51.5)


#----------------------------------------------------------#
# 5. Graphical options -----
#----------------------------------------------------------#

## examples
# set ggplot output
ggplot2::theme_set(
  ggplot2::theme_classic()
)

# define general
text_size <- 10
line_size <- 0.1

# define output sizes
image_width <- 16
image_height <- 12
image_units <- "cm"

# define pallets

# define common color
