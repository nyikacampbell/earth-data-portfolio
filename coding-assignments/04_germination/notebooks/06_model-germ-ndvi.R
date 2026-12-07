# PURPOSE AND USE:
# Fits a binomial GLMM of germination success on mean NDVI
# easystats::performance, and writes the tidy coefficient table with
# easystats::parameters.
#
# INPUT CONTRACT (produced by 05_analyze-germ-ndvi.ipynb):
#   data/03_germination/05_dish-germination-ndvi.csv :
#     location, species, dish, num_germ, total_seeds, ndvi_mean (plus other
#     dish-level columns not used by this script)
#
# This script never writes to data/. Outputs go to output/tables/ and
# output/figures/ and are reproducible by re-running this script.

# PART 1: SETUP ----
librarian::shelf(here, readr, dplyr, lme4, performance, parameters, see, clubSandwich)

# PART 2: USER INPUTS ----
dish_ndvi_path  <- here("coding-assignments", "04_germination", "data", "03_germination", "05_dish-germination-ndvi.csv")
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
  cbind(num_germ, not_germinated) ~ ndvi_mean +  species + (1 | row_id),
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

# PART 7: PER-SPECIES MODELS ----
# Repeats PART 4 separately for each species -- pooling everyone into one
# ndvi_mean slope (PART 4) assumes that slope is the same across species,
# which may not hold. species drops out of each per-species formula since
# every loop iteration only sees one level of it. Uses the model's own
# (uncorrected) SEs -- no cluster-robust step here, unlike the pooled model.
out_species_params_path <- here("coding-assignments", "04_germination", "figures", "germ_ndvi_glm_parameters_by-species.csv")

species_list <- sort(unique(germ_ndvi_dish_working$species))
cat("\nFitting per-species models for", length(species_list), "species:", paste(species_list, collapse = ", "), "\n")

species_results <- lapply(species_list, function(sp) {
  species_data <- germ_ndvi_dish_working %>% filter(species == sp)

  species_model <- glm(
    cbind(num_germ, not_germinated) ~ ndvi_mean,
    data   = species_data,
    family = binomial(link = "logit")
  )

  cat("\n---", sp, "---\n")
  print(check_overdispersion(species_model))

  species_table <- model_parameters(species_model)
  as.data.frame(species_table) %>% mutate(species = sp, .before = 1)
})

species_results_table <- bind_rows(species_results)
print(species_results_table)

write_csv(species_results_table, out_species_params_path)
cat("Saved per-species parameter table to:\n ", out_species_params_path, "\n")

# PART 8: RUN SUMMARY ----
message(
  "Script done. Fit a pooled binomial GLMM and ", length(species_list),
  " per-species GLMMs on ", nrow(germ_ndvi_dish_working), " dishes."
)
