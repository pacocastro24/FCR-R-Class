

install.packages("tidyverse")
library(tidyverse)
library(lessR)
install.packages("BSDA")
library(BSDA)


ice <- read.csv("ice_storm_data_before_and_after.csv")
head(ice)

pivot(ice, c(IQR, mean, sd), Ice)
pivot(ice, c(IQR, mean, sd), Control)

shapiro.test(ice$Ice)
shapiro.test(ice$Control)

var.test(ice$Control, ice$Ice)


t.test(
  ice$Contro, ice$Ice,
  alternative= c("two.side"),
  mu=0, 
  paired=T,
  var.equal=T
)

new_ice <- ice |> 
  pivot_longer(cols= c("Control", "Ice"),
               names_to= "condition",
               values_to= "values")

head(ice)
head(new_ice)

ggplot(new_ice, aes(x=condition, 
                    y=values)) + 
  geom_boxplot()



#============================================================


cannabis <- read_excel("cannabis.xlsx")
head(cannabis)

install.packages("RVAideMemoire")
library(RVAideMemoire)
byf.shapiro(iq_change~canabis_dep, cannabis)


t.test(filter(cannabis, cannabis_dep=="Adult")$iq_change,
       filter(cannabis, cannabis_dep=="Teen")$iq_change, 
       alternative = 'two.side',
       mu=0,
       var.equal = T)
