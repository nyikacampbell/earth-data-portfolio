# PURPOSE AND USE:
# Fits a binomial GLMM of germination success on mean NDVI, with crossed
# random intercepts for location and species, checks model fit with
# easystats::performance, and writes the tidy coefficient table with
# easystats::parameters.
#
# family = binomial, NOT quasibinomial: lme4::glmer requires a true
# likelihood to integrate the random effects over, and quasi-families
# (quasibinomial/quasipoisson) don't define one -- glmer errors with
# "quasi-families cannot be used in glmer" if you try. Instead, dish-level
# over-dispersion is absorbed with an observation-level random intercept,
# (1 | row_id) -- one random effect per row -- which is the standard glmer
# substitute for a quasi-family. check_overdispersion() below confirms it
# worked.
#
# INPUT CONTRACT (produced by scratch.ipynb -- see the "Export dish-level
# data for the R GLM" cell there):
#   data/02_germination-data/derived-data/germ_ndvi_dish.csv :
#     location, species, dish, num_germ, total_seeds, ndvi_mean
#
# This script never writes to data/. Outputs go to output/tables/ and
# output/figures/ and are reproducible by re-running this script.

# PART 1: SETUP ----
librarian::shelf(here, readr, dplyr, lme4, performance, parameters, see, clubSandwich)

# PART 2: USER INPUTS ----
dish_ndvi_path  <- here("coding-assignments", "04_germination", "data", "02_germination-data", "derived-data", "germ_ndvi_dish.csv")
out_params_path <- here("coding-assignments", "04_germination", "figures", "germ_ndvi_glm_parameters.csv")
out_check_path  <- here("coding-assignments", "04_germination", "figures", "germ_ndvi_glm_check-model.png")

# PART 3: READ IN FILE ----
germ_ndvi_dish_raw <- read_csv(dish_ndvi_path, show_col_types = FALSE)
cat("Read", nrow(germ_ndvi_dish_raw), "dish-level rows from:\n ", dish_ndvi_path, "\n")

# not_germinated is derived here (rather than stored in the csv) so the
# input contract only has to carry the two raw counts. row_id gives every
# dish its own random-effect level (the observation-level random effect
# used below in place of a quasibinomial family).
germ_ndvi_dish_working <- germ_ndvi_dish_raw %>%
  mutate(
    not_germinated = total_seeds - num_germ,
    row_id          = row_number()
  )

# PART 4: FIT THE GLMM ----
# cbind(successes, failures) is glm's binomial-count syntax -- this compares
# num_germ to not_germinated out of each dish's total_seeds trials.
# species and location are CROSSED (each species spans several locations),
# so both get their own random intercept; (1 | row_id) is the
# observation-level random effect standing in for quasibinomial dispersion.
model <- glmer(
  cbind(num_germ, not_germinated) ~ ndvi_mean + (1 | species) + (1 | row_id),
  data   = germ_ndvi_dish_working,
  family = binomial(link = "logit")
)

# PART 5: CHECK MODEL FIT (easystats::performance) ----
# confirms the observation-level random effect actually soaked up the
# over-dispersion (ratio should now sit close to 1)
print(check_overdispersion(model))
print(model_performance(model))

check_plot <- check_model(model)
#ggplot2::ggsave(out_check_path, plot = check_plot, width = 10, height = 10)
#cat("Saved model-check plot to:\n ", out_check_path, "\n")

# PART 6: WRITE RESULTS (easystats::parameters) ----
# ndvi_mean is constant within a location, so (1 | location) had to come
# out of the formula (PART 4) -- but that also means the 120 dish-level
# rows really only carry 12 independent NDVI observations, and the model's
# own SE doesn't know that. Cluster-robust (CR2) SEs, clustered by
# location, correct for it after the fact. CR2 is clubSandwich's small-
# cluster correction (recommended under ~20-50 clusters, and we have 12).
# glmer support in clubSandwich is less mature than for lm/glm, so this
# falls back to the model's own (uncorrected) SE if it errors -- check the
# printed message to see which one actually ran.
results_table <- tryCatch(
  {
    clustered_vcov <- vcovCR(model, cluster = germ_ndvi_dish_working$location, type = "CR2")
    clustered_table <- model_parameters(model, vcov = clustered_vcov)
    cat("Using location-clustered (CR2) standard errors.\n")
    clustered_table
  },
  error = function(e) {
    cat(
      "Cluster-robust SEs failed (", conditionMessage(e), ") -- falling back to the ",
      "model's own (uncorrected) SEs. The 12-independent-locations caveat still applies.\n",
      sep = ""
    )
    model_parameters(model)
  }
)
print(results_table)

write_csv(as.data.frame(results_table), out_params_path)
cat("Saved parameter table to:\n ", out_params_path, "\n")

# PART 7: RUN SUMMARY ----
message("Script done. Fit a binomial GLMM on ", nrow(germ_ndvi_dish_working), " dishes.")
