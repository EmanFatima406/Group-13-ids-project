# Load the libraries
install.packages(c("readr", "dplyr"))  # run once
library(readr)
library(dplyr)

# Read the OWID Energy dataset
energy <- read_csv("data/raw/owid-energy-data.csv")

# Check the data structure
glimpse(energy)

# Count total missing values
sum(is.na(energy))

# Check % missing per column
colSums(is.na(energy)) / nrow(energy) * 100

#remove useless columns

energy_clean <- energy %>%
  select(where(~ mean(!is.na(.)) > 0.3))
#remove duplicates
energy_clean <- distinct(energy_clean)

#keep relevent columns
renewables <- energy_clean %>%
  select(country, year, renewables_electricity, renewables_share_elec, hydro_electricity, solar_electricity, wind_electricity)


write.csv(energy_clean, "data/clean/energy_cleaned.csv", row.names = FALSE)

# --- Step 7: Data Transformation ---

# 1. Create a new variable for total renewable generation
energy_clean <- energy_clean %>%
  mutate(total_renewables = hydro_electricity + solar_electricity + wind_electricity)

# 2. Calculate renewable share of total electricity generation (if total exists)
energy_clean <- energy_clean %>%
  mutate(renewables_percent = (total_renewables / electricity_generation) * 100)

# 3. Normalize numeric columns (scaling between 0 and 1)
num_cols <- sapply(energy_clean, is.numeric)
energy_normalized <- energy_clean
energy_normalized[num_cols] <- lapply(energy_clean[num_cols], function(x) (x - min(x, na.rm=TRUE)) / (max(x, na.rm=TRUE) - min(x, na.rm=TRUE)))

# 4. Save transformed dataset
write.csv(energy_normalized, "data/clean/energy_transformed.csv", row.names = FALSE)

