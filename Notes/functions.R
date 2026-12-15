


#to get the citation for R
citation()

library(ggplot2)

citation("ggplot2")

?lm

data(penguins)
View(penguins)

# Second column 
sec.colum <- penguins[,2]
sec.colum
mean(penguins$body_mass, na.rm = TRUE)
median(penguins$body_mass, na.rm = TRUE)

table(penguins$island)

prop.table(table(penguins$island))
summary(penguins)


my_function <- function(input) {
    body(
    return(output)
}

fahrenheit_to_celsius <- function(temp_F) {
    temp_C <- (temp_F - 32) * 5 / 9
    return(temp_C)
}

fahrenheit_to_celsius(100)    

storm <- read.csv("storms.csv")
data_storm <- read.csv("storms.csv")
head(data_storm)
summary(data_storm)
hurricanes <- storm[storm$status == "hurricanes"]
head(hurricanes)
View(storms)
View(hurricanes)

storm <- storm[, c("name", "year", "category")]
storm
hurricanes <- storm[, c("name", "year", "category")]
hurricanes
head(hurricanes)x

#create a function to classify wind velocity:

classify_wind <- function(wind) {
  if(wind<80){ "low"
  }else if(wind<100){ "moderate"
}else { "high"}
  }

hurricanes$windclass <- sapply(
    hurricane$wind, 
    classify_wind
)

head(hurricanes)
table(hurricanes)
  