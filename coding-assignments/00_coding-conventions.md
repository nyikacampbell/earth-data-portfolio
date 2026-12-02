# Coding Conventions
For notebooks in the coding-assignments folder

* write out results using the shared paths from `setup-filepaths.ipynb` (`portfolio_dir`, `assignments_dir`, `img_dir`, `posts_dir`) instead of hardcoded or home-relative paths
* name variables `..._dir` for a folder/directory and `..._path` (or `..._paths` when there are several) for a path to a specific file, e.g. `ndvi_dir` (a folder) vs `ndvi_path` (one file inside it)
* a `pathlib.Path` is an object representing a filesystem path, not just text. It behaves like a string but also understands path operations directly, such as joining segments with `/`, checking `.exists()`, or searching with `.rglob()`. A plain string has none of that — it has to be passed through functions like `os.path.join()` to be treated as a path, so convert strings to `pathlib.Path` once a path is finalized.
  * example to create a folder if it doesn't already exist
  ```python
  ### make path
  ndvi_dir = os.path.join(
    portfolio_dir, "coding-assignments", "03_vegetation", "data", "06_ndvi"
  )
  ### then make the folder if it doesn't already exist
  os.makedirs(ndvi_dir, exist_ok=True)

  ### make it a pathlib object, since os.path.join returns a plain string
  ndvi_dir = pathlib.Path(ndvi_dir)

  ndvi_dir
  ```
  * example of a hardcoded file path (use when you already know exactly where the file lives)
  ```python
  ### specify the file path directly
  germ_path = pathlib.Path('coding-assignments/04_final/data/05_germination-data/L1_2025_germination_total-success.csv')

  germ_path
  ```
  * example of a file path built from an existing folder variable (preferred over hardcoding when the folder is already a variable)
  ```python
  ### specify the file path relative to an existing folder path, rather than hardcoding the whole thing
  shp_path = boundary_dir / "nwt_project_extent.shp"

  shp_path
  ```
* read downloaded or generated data into the assignment's own `data/` folder
  * create the folder by adding a `data/.keep` file — the folder itself is tracked in git, but everything else inside `data/` is git-ignored
* end every notebook with a `%store` of any variables later notebooks will need, followed by a run timestamp:
  ```python
  ## Wrap up: store and report
  %store var1 var2
  print(f"Code Done as of: {pd.Timestamp.now()}")
  ```
  * retrieve with
  ```python
  %store -r portfolio_dir assignments_dir img_dir posts_dir
  ```

## Resources
* *Hv plot color map options: * https://holoviews.org/user_guide/Colormaps.html


## Tips
* Line to fix bokeh not displaying #hvplot.extension("bokeh")

* 