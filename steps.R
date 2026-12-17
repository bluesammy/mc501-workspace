# ---- Load the tidyverse, the course package, and your saved analysis file ----
library(tidyverse)
library(v2v)

# Print big numbers in full (20000000, not 2e+07) for the rest of this session. Very small
# p-values still print the usual way (< 2e-16), so test results look like the course pages.
options(scipen = 10)

# Read the RDS file you saved in the wrangling step and name it analysis. Prints nothing.
analysis <- read_rds("data/twitch_analysis.RDS")

# Look at every column: its name, its type, and its first values.
glimpse(analysis)

# ---- Settings block: load the data and name the variables the tests use ----
# To run this script on other data, change only this block. effectsize adds the effect
# sizes (Cohen's d, Cramer's V, eta squared) the tests below report.
library(effectsize)

# Load the analysis file, then keep the columns the tests use under the names they use.
# outcome is a number; group2 has two groups; group3 has three or more; predictor is a
# number; cat_a and cat_b are categories. factor() makes a column a category.
analysis <- read_rds("data/x_replies.RDS") %>%
  transmute(
    outcome = connection,
    group2 = factor(team),
    group3 = factor(full_text),
    predictor = command,
    cat_a = factor(team),
    cat_b = factor(full_text)
  )

# Check the names and types.
glimpse(analysis)
