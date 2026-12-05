library(tidyverse)

sd_rent <- read_csv(
  "data/clean/san_diego_rent_clean.csv",
  col_types = cols(zip = col_character())
)

# Question 1: yearly average rent and year-over-year change
yearly <- sd_rent |>
  mutate(year = year(date)) |>
  group_by(year) |>
  summarise(avg_rent = mean(rent)) |>
  mutate(pct_change = (avg_rent / lag(avg_rent) - 1) * 100)
print(yearly)

# Question 2: most and least expensive ZIP codes in the latest month
latest_date <- max(sd_rent$date)
latest <- sd_rent |> filter(date == latest_date)
top5    <- latest |> arrange(desc(rent)) |> slice_head(n = 5)
bottom5 <- latest |> arrange(rent)       |> slice_head(n = 5)
print(top5)
print(bottom5)

# Question 2: growth since the first month (only ZIP codes with data from the start)
first_date <- min(sd_rent$date)
full_zips  <- sd_rent |> filter(date == first_date) |> pull(zip)

growth <- sd_rent |>
  filter(zip %in% full_zips) |>
  group_by(zip, City) |>
  summarise(
    first_rent = rent[which.min(date)],
    last_rent  = rent[which.max(date)],
    .groups = "drop"
  ) |>
  mutate(pct_growth = (last_rent / first_rent - 1) * 100) |>
  arrange(desc(pct_growth))
print(slice_head(growth, n = 5))
print(slice_tail(growth, n = 5))

write_csv(growth, "data/clean/zip_growth.csv")