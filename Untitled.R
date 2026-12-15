library(ggplot2)
install.packages("patchwork")
library(patchwork)
en_just <- read.csv("Environmental Justice.csv")
head(en_just)

summary(en_just)

#Cancer risk by Income:

a <- ggplot(en_just, aes(Income_class, Cancer_risk_mil)) +
    geom_boxplot()

a

#Cancer risk by Ethnicity:

b <- ggplot(en_just, aes(Ethnicity, Cancer_risk_mil)) + 
    geom_boxplot()

b

(a+b)

mod1 <- aov(Cancer_risk_mil ~ Income_class, data = en_just)

summary(mod1)
plot(mod1)
par(mfrow= c(2,2))

shapiro.test(residuals(mod1))
bartlett.test(Cancer_risk_mil ~ Income_class, data= en_just

              
              
model2 <- aov(Cancer_risk_mil ~ Ethnicity, data = en_just)              

summary(model2)              

par(mfrow= c(2,2))              

plot(model2)

shapiro.test(residualds(model2))
bartlett.test(Cancer_risk_mil ~ Ethnicity, data = en_just)

summary.lm(model2)$r.squared

TukeyHSD(model2)
plot(TukeyHSD(model2))


