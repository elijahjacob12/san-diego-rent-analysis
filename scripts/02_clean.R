library(tidyverse)

rent_raw <- read_csv("data/raw/Zip_zori_uc_sfrcondomfr_sm_month.csv")

sd_rent <- rent_raw |>
  filter(str_detect(CountyName, "San Diego")) |>
  pivot_longer(
    cols = matches("^[0-9]{4}-[0-9]{2}-[0-9]{2}$"),
    names_to = "date",
    values_to = "rent"
  ) |>
  mutate(
    date = ymd(date),
    zip = as.character(RegionName)
  ) |>
  select(zip, City, CountyName, date, rent) |>
  filter(!is.na(rent))

nrow(sd_rent)
n_distinct(sd_rent$zip)
range(sd_rent$date)
summary(sd_rent$rent)

write_csv(sd_rent, "data/clean/san_diego_rent_clean.csv")
