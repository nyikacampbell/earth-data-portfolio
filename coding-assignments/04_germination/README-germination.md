# README: earth-data-portfolio/coding-assignments/04_germination

Final portfolio assignment investigating NDVI as a predictor of seed germination success on Niwot Ridge, Colorado.

##  To Do
*Assignment-level to-do list*
- [x] download the germ data
- [x] clean the NDVI data
- [x] graph germ collection locations
- [x] graph germ on the NDVI map (by cell?)
- [x] pick 2 interactive plots
- [x] make an all-species composite plot
- [x] do some kind of statistical test
- [x] standardize plotting syntax and naming
- [x] write background
- [x] write about my results
- [x] export result notebook to html
- [x] Spellcheck notebook
- [x] Check store cells
- [x] update readme documentation
- [x] write the index blurb
- [x] push and test links to post

*Longer-term Project to do*
- [ ] get elevation data?
- [ ] calculate topo lines to overlay
- [ ] get slope and TPI from DEM
- [ ] bing in 10m LANDSAT NDVI
- [ ] attach more ndvi col (not just mean) to the `germ_gdf` to use in the R analysis


## Repository layout

### File Structure
*Map of each folder in the first three levels and major files. Placeholders for repetitive naming ok.*

```
04_germination/
├── data/                          # gitignored raw + derived inputs (tracked via data/.keep)
│   ├── 01_boundary/                # Niwot LTER project-extent boundary (EDI download)
│   ├── 02_ndvi/                    # MODIS NDVI rasters clipped to the boundary (AppEEARS download)
│   ├── 03_germination/             # germination success + collection-location data, and derived-data/
│   └── 04_dem/                     # 10m Niwot LTER digital elevation model (EDI download)
├── figures/                        # generated map/model-check outputs excluding those saved directly to the website section of the repo
├── notebooks/                      # numbered analysis notebooks, run in order
│   ├── 01_prepare-boundary-shapefile.ipynb
│   ├── 02_prepare-modis-ndvi.ipynb
│   ├── 03_prepare-germ-data.ipynb
│   ├── 04_prepare-dem-atributes.ipynb
│   ├── 05_analyze-germ-ndvi.ipynb
│   ├── 06_model-germ-ndvi.R
│   ├── 99_report.ipynb
│   └── scratch.ipynb / scratch.md  # exploratory, not run-order dependent
└── README-germination.md
```

### Item Descriptions
*One-line description of each folder/file above.*

| Item | Description |
| --- | --- |
| `data/` | Gitignored data folder; prefixes map each subfolder to the script that first processes it. |
| `data/01_boundary/` | Niwot Ridge LTER project-extent shapefile, produced/unzipped by `01_prepare-boundary-shapefile.ipynb`. |
| `data/02_ndvi/` | MODIS NDVI GeoTIFFs downloaded via AppEEARS, produced by `02_prepare-modis-ndvi.ipynb`. |
| `data/03_germination/` | Germination success and collection-location data, including `derived-data/`, prepared by `03_prepare-germ-data.ipynb`; also holds the dish-level NDVI+germination csv exported by `05_analyze-germ-ndvi.ipynb` for `06_model-germ-ndvi.R`. |
| `data/04_dem/` | 10m Niwot LTER DEM, unzipped by `04_prepare-dem-atributes.ipynb`. |
| `figures/` | Map/plot outputs from `03_prepare-germ-data.ipynb` and `05_analyze-germ-ndvi.ipynb`, plus the model-check plot and parameter tables written by `06_model-germ-ndvi.R`. |
| `notebooks/` | All analysis notebooks and the R modeling script for this assignment. |
| `99_report.ipynb` | Assembles final portfolio figures and text for the class presentation and write-up; exports itself to HTML in `portfolio-posts/`. |


### Script Descriptions

| Script | Description |
| --- | --- |
| `01_prepare-boundary-shapefile.ipynb` | Unzips the Niwot Ridge LTER project-extent boundary and reprojects it to EPSG:4326 to match MODIS/satellite tiles. |
| `02_prepare-modis-ndvi.ipynb` | Requests MODIS NDVI via the AppEEARS API clipped to the Niwot boundary, stacks the downloaded GeoTIFFs into one dated xarray dataset, slices to 2025, and averages May-August NDVI. |
| `03_prepare-germ-data.ipynb` | Loads germination success and collection-location data, joins coordinates, aggregates by location/species, and maps collection sites. |
| `04_prepare-dem-atributes.ipynb` | Samples elevation, slope, and aspect from the Niwot DEM at a list of coordinate points. **Currently runs on placeholder example points, not yet wired to the real germination collection sites** (see note below the inventory table). |
| `05_analyze-germ-ndvi.ipynb` | Joins mean NDVI onto each germination geodataframe, builds the exploratory/report figures addressing the three research questions, and exports the dish-level NDVI+germination csv for `06_model-germ-ndvi.R`. |
| `06_model-germ-ndvi.R` | Fits a binomial GLMM (and per-species GLMs) of germination success on mean NDVI, checks fit, and writes the parameter tables. |
| `99_report.ipynb` | Assembles final portfolio figures and text for the class presentation and write-up; exports itself to HTML in `portfolio-posts/`. |
| `scratch.ipynb` / `scratch.md` | Exploratory sandbox notebook and its to-do list; not part of the run-order sequence. |

## Style Guidelines

* **Scripts:** Follow `coding-assignments/00_coding-conventions.md` 

* **General:** Naming relies on slugs in `kebab-case` to carry nominal information about file contents or category, and prefixes or suffixes attached with `snake_case` to indicate ordinal metadata such as order, timing, provenance, or versioning.
  * Prefix `x_` indicates an optional or scratch file, not part of the main numbered sequence.

* **Data:** Subfolders of `data/` are prefixed with the zero-padded number of the script that **first** processes that data. Raw source data inside each subfolder is never edited in place.

* **Scripts:** Analysis scripts carry a zero-padded run-order prefix separated by `_` from a slug describing their purpose (e.g. `04_analyze-germ-ndvi`). `99_` indicates a script meant to run last. `scratch` files with no numeric prefix are exploratory and not run-order dependent.

* **README:** All READMEs should be named `README` and begin with `# README: {path}` so the file path indicates what the readme documents.

### Script Header Template


## Inventory of Restored Objects in the Germination Repo:
*Record stored objects here because I was getting confused and re-creating things*

| Object | Creating Script | Description | Value |
|---|---|---|---|
| `portfolio_dir` | `setup-filepaths.ipynb` | Repository root directory, found via the `.git` folder. | `WindowsPath('C:/Users/nyca4176/Repos/earth-data-portfolio')` |
| `assignments_dir` | `setup-filepaths.ipynb` | The `coding-assignments` folder, parent of all assignments. | `.../earth-data-portfolio/coding-assignments` |
| `img_dir` | `setup-filepaths.ipynb` | Repo-wide image directory for portfolio-ready exports. | `.../earth-data-portfolio/img` |
| `posts_dir` | `setup-filepaths.ipynb` | The `portfolio-posts` folder for published write-ups. | `.../earth-data-portfolio/portfolio-posts` |
| `data_dir` | `01_prepare-boundary-shapefile.ipynb` | Directory for this assignment's data. | `coding-assignments\04_germination\data` |
| `boundary_dir` | `01_prepare-boundary-shapefile.ipynb` | Folder holding the extracted boundary shapefile and metadata. | `.../04_germination/data/01_boundary` |
| `niwot_gdf` | `01_prepare-boundary-shapefile.ipynb` | Niwot Ridge LTER project extent boundary polygon, native CRS. | 1 row × 2 cols (`Id`, `geometry`); CRS EPSG:26913 |
| `niwot_4326_gdf` | `01_prepare-boundary-shapefile.ipynb` | Boundary polygon reprojected to match MODIS/satellite tiles. | GeoDataFrame; CRS EPSG:4326 |
| `ndvi_dir` | `02_prepare-modis-ndvi.ipynb` | Destination folder for downloaded MODIS NDVI GeoTIFFs. | `.../04_germination/data/02_ndvi` |
| `project` | `02_prepare-modis-ndvi.ipynb` | `earthpy.Project` wrapping `ndvi_dir` for the downloader. | `Project(project_dir=.../04_germination/data/02_ndvi)` |
| `download_key` | `02_prepare-modis-ndvi.ipynb` | Label naming this AppEEARS request and its download subfolder. | `"niwot_modis_ndvi_JJA_2024_2027"` |
| `ndvi_downloader` | `02_prepare-modis-ndvi.ipynb` | AppEEARS downloader for MOD13Q1.061 NDVI (June-Aug, 2024-2027), clipped to `niwot_4326_gdf`. | `AppeearsDownloader(download_dir=.../02_ndvi/niwot_modis_ndvi_JJA_2024_2027)` |
| `niwot_ndvi_xr` | `02_prepare-modis-ndvi.ipynb` | Combined xarray Dataset stacking all downloaded NDVI rasters by date. | `<xarray.Dataset> (date, y, x); NDVI` |
| `niwot_ndvi_2025_xr` | `02_prepare-modis-ndvi.ipynb` | `niwot_ndvi_xr` sliced to 2025 dates only. | `<xarray.Dataset> (date, y, x); NDVI` |
| `niwot_ndvi_2025_avg_xr` | `02_prepare-modis-ndvi.ipynb` | `niwot_ndvi_2025_xr` averaged May-August. | `<xarray.Dataset> (date, y, x); NDVI` |
| `germ_gdf` | `03_prepare-germ-data.ipynb` | Dish-level constant-treatment germination data joined to collection-site coordinates. | GeoDataFrame; CRS EPSG:4326 |
| `germ_spp_gdf` | `03_prepare-germ-data.ipynb` | Germination proportion stats aggregated by location × species. | GeoDataFrame; CRS EPSG:4326 |
| `germ_loc_gdf` | `03_prepare-germ-data.ipynb` | Germination proportion stats aggregated by location only. | GeoDataFrame; CRS EPSG:4326 |
| `fig_dir` | `03_prepare-germ-data.ipynb` | Folder for generated map/figure outputs for this assignment. | `.../04_germination/figures` |
| `boundary_outline` | `03_prepare-germ-data.ipynb` | hvplot layer: Niwot boundary outline over Esri satellite tiles, zoomed to the collection-site extent. | `hv.Overlay` (WMTS + Polygons) |
| `location_points` | `03_prepare-germ-data.ipynb` | hvplot layer: collection-site points (yellow squares) with location-code hover text. | `hv.Points` |
| `location_labels` | `03_prepare-germ-data.ipynb` | hvplot layer: location-code text labels at each site. | `hv.Labels` |
| `nwt_ylim` | `03_prepare-germ-data.ipynb` | Latitude bounds for a zoomed-in map extent, tighter than the full Niwot boundary so collection points are easier to see. | `(40.045, 40.065)` |
| `nwt_xlim` | `03_prepare-germ-data.ipynb` | Longitude bounds for a zoomed-in map extent, tighter than the full Niwot boundary so collection points are easier to see. | `(-105.62, -105.58)` |
| `dem_dir` | `04_prepare-dem-atributes.ipynb` | Folder holding the extracted 10m Niwot DEM GeoTIFF. | `.../04_germination/data/04_dem` |
| `dem_path` | `04_prepare-dem-atributes.ipynb` | Path to the extracted DEM GeoTIFF. | `.../04_dem/nwt_dem_10/nwt_dem_10.tif` |
| `results_df` | `04_prepare-dem-atributes.ipynb` | Elevation/slope/aspect sampled at a list of coordinate points. **Currently the 3 placeholder `site_1`/`site_2`/`site_3` example points, not yet the real germination collection sites.** | DataFrame; 3 rows |

**Notes on this inventory (as of this check):**
* `location_gdf` is documented as an output of `03_prepare-germ-data.ipynb` in that notebook's own header and is listed as an input of `05_analyze-germ-ndvi.ipynb`, but the notebook never actually builds it — only the plain `location_df` DataFrame exists, and `germ_loc_gdf` is the GeoDataFrame actually used for mapping. One cell in `03_prepare-germ-data.ipynb` (the static matplotlib export) still references `location_gdf` directly and will raise `NameError` on a clean run.
* `boundary_outline`, `location_points`, and `location_labels` are stored by `03_prepare-germ-data.ipynb` but not currently recalled by any later notebook (`05_analyze-germ-ndvi.ipynb` rebuilds its own `boundary_outline` instead).
* `04_prepare-dem-atributes.ipynb`'s outputs (`dem_dir`, `dem_path`, `results_df`) are not yet recalled by any other notebook — matches the still-open to-dos "get elevation data?" and "get slope and TPI from DEM" above.

