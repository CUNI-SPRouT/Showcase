<div align="center">

<a href="https://cuni-sprout.github.io/"><img src="https://cuni-sprout.github.io/assets/logo/sprout_wordmark.webp" width="320" alt="SPROuT logo: the word SPROuT in green and blue letters with leaves growing from them"></a>

# SPROuT Showcase

**A complete example project, from raw data to a report.**

**SPROuT: Science Powered through Reproducibility, Openness, and Teamwork** (MB120C26), a course of the Faculty of Science, Charles University. This repository holds the Showcase, a species distribution modelling project that runs from one script and writes its own report.

**[Course website](https://cuni-sprout.github.io/)** · [Day 1 slides](https://cuni-sprout.github.io/SPROuT-Day1/) · [Day 1 slides (PDF)](https://cuni-sprout.github.io/SPROuT-Day1/current/presentation.pdf) · [Set up your computer](https://cuni-sprout.github.io/setup/) · [Forum](https://github.com/orgs/CUNI-SPRouT/discussions)

| **📚 Course** | **⚙️ Technical** | **🔗 Open** |
|:---:|:---:|:---:|
| ![type: example project](https://img.shields.io/badge/type-example_project-1A5E58?style=flat-square&labelColor=1E2A22) | ![language: R](https://img.shields.io/badge/language-R-226F87?style=flat-square&labelColor=1E2A22&logo=r&logoColor=F3EFE3) | [![Licence: CC BY 4.0 for content, MIT for code](https://img.shields.io/badge/CC_BY_4.0_%C2%B7_MIT_code-1E2A22?style=flat-square)](LICENSE.md) |
| ![topic: Species distribution modelling](https://img.shields.io/badge/topic-Species_distribution_modelling-1A5E58?style=flat-square&labelColor=1E2A22) | ![tools: terra · rgbif · Quarto](https://img.shields.io/badge/tools-terra_%C2%B7_rgbif_%C2%B7_Quarto-226F87?style=flat-square&labelColor=1E2A22) | |

</div>

## About this project

The Showcase models where a species can live in Czechia, from where it was observed (GBIF) and the climate there (WorldClim), with *Arnica montana* as the default species. It shows in one small project what the course teaches: data processing, modelling, evaluation and an automated Quarto report. On Day 1 you run it, to see where the five days lead. It is a teaching example, not a model to base decisions on.

The report of one run is included: [`Outputs/Reports/Showcase_Report.html`](Outputs/Reports/Showcase_Report.html). Download the file and open it in a browser. Your own run replaces it, and its numbers will differ, because GBIF adds and changes records.

## Learning outcome

With this project you can:

- run a complete project from one script and find its output;
- change one value (the species) and get a new report;
- see how data, code and outputs are kept apart in folders.

## How to start

You need R, RStudio and Quarto ([set up your computer](https://cuni-sprout.github.io/setup/)) and an internet connection. No GBIF account is needed.

1. Download the project (**Code** > **Download ZIP**) and unzip it, or clone it with `git clone https://github.com/CUNI-SPRouT/Showcase.git`.
2. Open `SPROuT-Showcase.Rproj`.
3. Open `R/Run_project.R`. To model another species, change the name in quotes ([POWO](https://powo.science.kew.org/) has the names).
4. Click **Source**. The first run installs the packages and downloads the data, so it takes several minutes.
5. Find the report in `Outputs/Reports/`.

This project does not use `{renv}`: it installs the current versions of its packages with `{pak}`.

## Project structure

```
├─ Data/
│   ├─ Input/          # downloaded raw data (not stored here)
│   ├─ Processed/      # data and models made by the scripts (not stored here)
│   └─ Temp/
├─ Outputs/
│   ├─ Figures/
│   ├─ Reports/        # the report
│   └─ Tables/
├─ R/
│   ├─ ___setup_project___.R   # packages and settings
│   ├─ Run_project.R           # the one script to run
│   ├─ 01_Data_processing/     # select the species, download and filter data
│   ├─ 02_Main_analyses/       # pseudo-absences, model data, model, evaluation
│   ├─ 03_Report/              # Quarto report and the script that renders it
│   └─ Functions/
├─ SPROuT-Showcase.Rproj
└─ README.md
```

The report (`R/03_Report/_Report.qmd`) runs each step whose output does not exist yet. To run a step again, delete its files in `Data/Processed/`.

## Data

No data files are stored in this repository; the scripts download them.

- **Climate:** WorldClim 2.1 bioclimatic variables for Czechia, 30 arc-seconds. Fick SE, Hijmans RJ (2017), *International Journal of Climatology*, doi:[10.1002/joc.5086](https://doi.org/10.1002/joc.5086). [Terms of use](https://worldclim.org/about.html): free for academic and other non-commercial use; no redistribution without permission.
- **Species occurrences:** [GBIF](https://www.gbif.org/), retrieved with `rgbif::occ_data()`. Each GBIF dataset keeps its own licence (CC0, CC BY or CC BY-NC). If you use the records beyond this exercise, download them with a DOI and [cite it](https://www.gbif.org/citation-guidelines).

## Contributing

This repository is public. If you find a mistake or have an idea, [open an issue](https://github.com/CUNI-SPRouT/Showcase/issues), or fork the repository, make your change and open a pull request. Questions about the course go to the [forum](https://github.com/orgs/CUNI-SPRouT/discussions). You are also welcome to fork it and adapt it for your own teaching, under the licence below.

## Licence

The original text of the project and of the report is licensed under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/), and the code under the MIT Licence; see [LICENSE.md](LICENSE.md). Third-party material and the downloaded data are not covered and keep their own terms; see [SOURCES.md](SOURCES.md). The SPROuT logo and Ondřej Mottl's personal photos are not covered either.

When reusing this material, please credit:

> SPROuT: Science Powered through Reproducibility, Openness, and Teamwork (MB120C26), Ondřej Mottl and contributors, Charles University, with a link to https://cuni-sprout.github.io/
