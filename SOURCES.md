# Sources of third-party and generated material

Material in this repository that is not Ondřej Mottl's own work, or that was generated with AI, and the data that the pipeline downloads. These items are not covered by the licence of this repository (`LICENSE.md`); each keeps its own terms.

## Files in this repository

| File | Source | Author or owner | Licence or reuse basis | Date |
| --- | --- | --- | --- | --- |
| `Outputs/Reports/Showcase_Report.html`: climate map and the values derived from it | WorldClim 2.1, https://worldclim.org/ ; Fick SE, Hijmans RJ (2017), International Journal of Climatology, https://doi.org/10.1002/joc.5086 | WorldClim | Free for academic and other non-commercial use; no redistribution or commercial use without permission (https://worldclim.org/about.html). The report shows maps made from the data; the data are not stored here | terms checked 2026-12-17 |
| `Outputs/Reports/Showcase_Report.html`: species occurrences | GBIF, https://www.gbif.org/ , retrieved with `rgbif::occ_data()`; no download DOI | The publishers of the GBIF datasets | Each dataset CC0, CC BY or CC BY-NC (https://www.gbif.org/citation-guidelines) | report rendered 2025-11-13 |
| `Outputs/Reports/Showcase_Report.html`: country borders | `world` database of the R package {maps}, made from Natural Earth data, https://www.naturalearthdata.com/ | Natural Earth | Public domain | checked 2026-12-23 |
| `Outputs/Reports/Showcase_Report.html`: embedded scripts, styles and icon font | Quarto and the libraries it embeds (Bootstrap, Bootstrap Icons and others), https://quarto.org/license.html | Posit (Quarto) and the authors of the libraries | MIT and other open-source licences | checked 2026-12-23 |

## Data downloaded when the pipeline runs

| Data | Downloaded by | Terms |
| --- | --- | --- |
| WorldClim 2.1 bioclimatic variables, Czechia, 30 arc-seconds | `R/01_Data_processing/01_Download_data_climate.R` (R package {geodata}) | Free for academic and other non-commercial use; no redistribution or commercial use without permission |
| GBIF species occurrences | `R/01_Data_processing/02_Download_data_species.R` (R package {rgbif}) | CC0, CC BY or CC BY-NC, per dataset; cite a download DOI if you use the records beyond this exercise |
