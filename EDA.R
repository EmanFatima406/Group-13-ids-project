library(tidyverse)
library(ggplot2)
library(readr)
library(dplyr)
library(janitor)
library(corrplot)

df <- read_csv("Data/Clean/energy_cleaned.csv")
# Structure of dataset
glimpse(df)

# Summary statistics
summary(df)

# Missing values
colSums(is.na(df))

# Count duplicate rows
df %>% get_dupes()

# Clean column names (optional)
df <- df %>% clean_names()

#Univariate analysis (single variable)
# Example Numeric Distribution (Change column if needed)
ggplot(df, aes(x = coal_electricity)) +
  geom_histogram(bins = 30, fill = "skyblue") +
  theme_minimal() +
  labs(title = "Distribution of Coal Electricity",
       x = "Coal Electricity (TWh)", y = "Count")

# Boxplot for outliers
ggplot(df, aes(y = coal_electricity)) +
  geom_boxplot(fill = "orange") +
  theme_minimal() +
  labs(title = "Outlier Detection – Coal Electricity",
       y = "Coal Electricity")

#Multivariate Analysis

# Correlation Heatmap (numeric data only)
numeric_df <- df %>% select(where(is.numeric))

corrplot(
  cor(numeric_df, use = "pairwise.complete.obs"),
  method = "color",
  tl.cex = 0.7
)
write_csv(df, "Outputs/cleaned_for_EDA.csv")


