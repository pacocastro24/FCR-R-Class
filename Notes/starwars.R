library("dyplr")
install.packages(tidyverse)
library(dplyr)
head(starwars)
data("starwars")

starwars |> 
  filter(species== "Droid")

filter <- starwars |> 
  filter(skin_color== "light",
        eye_color== "brown")


View(starwars)

View(filter)
starwars |>  arrange(height)

starwars |>  arrange(desc(height))


col <- starwars %>%
  select(hair_color, 
         skin_color, 
         eye_color)

starwars %>% select(contains('c'))

starwars |> 
  rename(piel= skin_color)


news_s <- starwars |> 
  mutate(mass_new = mass * 1000)

news_s

news_s |> 
  select(mass_m, mass, everything())

new_s2 <- starwars |> 
  mutate(mass_new2 = mass /10, 
         .keep="none")
new_s2


new_s3 <- starwars |> 
  mutate(mass_new2 = mass /50) |> 
  select(mass_new2)
new_s3
