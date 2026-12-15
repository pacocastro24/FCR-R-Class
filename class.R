library(ggplot2)
library(readxl)
library(dplyr)

data <- read_xlsx("wine_quality.xlsx",
                  sheet = "white")


#Make R choose data at random for the plot and it's not biased. 

data_random <- data |> 
  slice_sample(n=200)

ggplot(data_random, aes(x=density, y=alcohol)) + geom_point() + geom_smooth(method= lm, se=F)

#Fit model 
mod <- lm(alcohol ~ density + pH, data= data_random)
summary(mod)

#Assumptions
par(mfrow=c(2,2))
plot(mod)

sum(red)
red <- resid(mod)
hist(red)
shapiro.test(red)
