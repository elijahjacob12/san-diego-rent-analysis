library(tidyverse)

list.files("data/raw")   # shows the exact file name

rent_raw <- read_csv("data/raw/Zip_zori_uc_sfrcondomfr_sm_month.csv")

dim(rent_raw)                      # rows and columns
glimpse(rent_raw)                  # column names and types
unique(rent_raw$CountyName)[1:10]  # sample of counties in the file
