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
- [ ] standardize plotting syntax and naming
- [ ] write background
- [ ] write about my results
- [ ] export result notebook to html
- [ ] Spellcheck notebook
- [ ] Check store cells
- [ ] update readme documentation
- [ ] write the index blurb
- [ ] push and test links to post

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
│   ├── 01_ndvi/                    # MODIS NDVI rasters clipped to the boundary (AppEEARS download)
│   ├── 02_germination-data/        # germination success + collection-location data, and derived-data/
│   └── 03_dem/                     # 10m Niwot LTER digital elevation model (EDI download)
├── figures/                        # generated map outputs excluding those saved directly to the website section of the repo
├── notebooks/                      # numbered analysis notebooks, run in order
│   ├── 01_get-NDVI.ipynb
│   ├── 02_prepare-germ-data.ipynb
│   ├── 03_calculate-coord-atributes.ipynb
│   ├── 04_analyze-germ-ndvi.ipynb
│   ├── 05_model-germ-ndvi.R
│   ├── 99_results.ipynb
│   └── scratch.ipynb / scratch.md  # exploratory, not run-order dependent
└── README-germination.md
```

### Item Descriptions
*One-line description of each folder/file above.*

| Item | Description |
| --- | --- |
| `data/` | Gitignored data folder; prefixes map each subfolder to the script that first processes it. |
| `data/01_boundary/` | Niwot Ridge LTER project-extent shapefile, produced/unzipped by `01_get-NDVI.ipynb`. |
| `data/01_ndvi/` | MODIS NDVI GeoTIFFs downloaded via AppEEARS, produced by `01_get-NDVI.ipynb`. |
| `data/02_germination-data/` | Germination success and collection-location data, including `derived-data/`, prepared by `02_prepare-germ-data.ipynb`. |
| `data/03_dem/` | 10m Niwot LTER DEM, unzipped by `03_calculate-coord-atributes.ipynb`. |
| `figures/` | Model-check plot and parameter table written by `05_model-germ-ndvi.R`. |
| `notebooks/` | All analysis notebooks and the R modeling script for this assignment. |
| `99_results.ipynb` | 


### Script Descriptions

| Script | Description |
| --- | --- |
| `01_get-NDVI.ipynb` | Downloads Niwot boundary and MODIS NDVI via AppEEARS, stacks rasters into one xarray dataset. |
| `02_prepare-germ-data.ipynb` | Loads germination success and collection-location data, joins coordinates, maps collection sites. |
| `03_calculate-coord-atributes.ipynb` | Samples elevation, slope, and aspect from the DEM at a list of coordinate points. |
| `04_analyze-germ-ndvi.ipynb` | Joins germination data to NDVI rasters, averages by site/date, builds exploratory trend plots. |
| `05_model-germ-ndvi.R` | Fits a binomial GLMM of germination success on mean NDVI, checks fit, writes the parameter table. |
| `99_results.ipynb` | Assembles final portfolio figures and text for the class presentation and write-up. |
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
| `niwot_ndvi_2025_avg_xr` | `02_prepare-modis-ndvi.ipynb` | `niwot_ndvi_2025_xr` Averaged May-August. | `<xarray.Dataset> (date, y, x); NDVI` |
| `germ_gdf` | `03_prepare-germ-data.ipynb` | Dish-level constant-treatment germination data joined to collection-site coordinates. | GeoDataFrame; CRS EPSG:4326 |
| `germ_spp_gdf` | `03_prepare-germ-data.ipynb` | Germination proportion stats aggregated by location × species. | GeoDataFrame; CRS EPSG:4326 |
| `germ_loc_gdf` | `03_prepare-germ-data.ipynb` | Germination proportion stats aggregated by location only. | GeoDataFrame; CRS EPSG:4326 |
| `location_gdf` | `03_prepare-germ-data.ipynb` | Collection-location table (site codes, species present, coordinates) as a GeoDataFrame. | GeoDataFrame; CRS EPSG:4326 |
| `fig_dir` | `03_prepare-germ-data.ipynb` | Folder for generated map/figure outputs for this assignment. | `.../04_germination/figures` |
| `boundary_outline` | `03_prepare-germ-data.ipynb` | hvplot layer: Niwot boundary outline over Esri satellite tiles, zoomed to the collection-site extent. | `hv.Overlay` (WMTS + Polygons) |
| `location_points` | `03_prepare-germ-data.ipynb` | hvplot layer: collection-site points (yellow squares) with location-code hover text. | `hv.Points` |
| `location_labels` | `03_prepare-germ-data.ipynb` | hvplot layer: location-code text labels at each site. | `hv.Labels` |
| `nwt_ylim` | `03_prepare-germ-data.ipynb` | Latitude bounds for a zoomed-in map extent, tighter than the full Niwot boundary so collection points are easier to see. | `(40.045, 40.065)` |
| `nwt_xlim` | `03_prepare-germ-data.ipynb` | Longitude bounds for a zoomed-in map extent, tighter than the full Niwot boundary so collection points are easier to see. | `(-105.62, -105.58)` |

