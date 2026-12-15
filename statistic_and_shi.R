



# statistics and shi

# Scatter plots are use to dispplay the relationship bewteen town continuos variables. 

# Each point representes one obeservation. 

# They're used to detet. patterns, clusters, trends, or outliers. 

plot()

View(coronary)

plot(coronary)

install.packages("readxl")
library(readxl)

coronary <- read_excel("coronary.xlsx")
head(coronary)


plot(
  coronary$dbp ~ coronary$chol, 
  type = "p",
  col = "gray",
  lwd = 100,
  xlab = "Total Cholesterol (mmol/L)",
  ylab = "Disatolic Blood Pressure (mmHg)",
  main = "Relationship between Cholesterol and Diastolic BP"
)


abline(lm(dbp ~ chol, data = coronary),
       col = "red", lwd = 2,lty = 1)


# "Correlation does not mean causation"

# I can't do a linear model to explain the correlation of presence of viral families and colony outcome


### Spearman Corrrelation: 

#     evaluates the monotonic (rank-based) relationship between cholesterol and diastolic blood pressure. 

spearman_result <- cor.test(
  coronary$chol,
  coronary$dbp,
  method = "spearman",
  exact = FALSE 
)

spearman_result


# distribucion normal = campana de gauss

#Pearson correlation = Parametric

#Spearman correlatio = Non-Parametric

#Shapiro-Wilk normality Test

# a significant value p < 0.05 = normal distribution 


shapiro.test(coronary$chol)
shapiro.test(coronary$dbp)

hist(coronary$dbp)



#Line Charts:

plot()

plot(v, type, col, xlab, ylab, main)


coronary <- coronary[order(coronary$age), ]

plot(coronary$age, coronary$chol,
     type ="l", 
     col = "red", 
     lwd = 2, 
     xlab = "Age (years)",
     ylab = "Cholesterol (mmol/L)",
     main = "Cholesterol vs Age")

#Send coral larvae data to Pablo 

#Histograms: used to visualize the distribution of a single continous variable. 

hist(coronary$chol, 
     main = "Distribution of Cholesterol",
     xlab = "Cholesterol (mmol/L)",
     col = "lightblue", 
     border = "black", 
     )


# Boxplots:

# they display:
#  median 
# interquartile range (IQR)
# Whiskers
# Points beyond whiskers represent potential outliers

boxplot(coronary$chol,
  col = "green",
  )

#========================================================

#non-metric multimention scailing
#gganimate
library(ggplot2)

tyre <- read.csv("tyre.csv")

tyre

summary(tyre)

ggplot(tyre,
       aes(Brands, Mileage)) + 
  geom_boxplot(aes(fill = Brands)) +
theme_bw() + 
  theme(legend.position = 'none') + 
  theme(
    plot.title = element_text(size = 18, face = "bold", hjust = 0.5),
    axis.title.x = element_text(size = 14, face = "bold"),
    axis.title.y = element_text(size = 14, face = "bold"),
    axis.text.x = element_text(size = 12),
    axis.text.y = element_text(size = 12)
  )

mod <- aov(Mileage ~ Brands, data = tyre)
mod

resid_anova <- residuals(mod)
resid_anova

shapiro.test(resid_anova)

TukeyHSD(mod)
plot(TukeyHSD(mod))



#=============================================================================


View(fish_data)

install.packages("lessR")
library(lessR)

fish <- read.csv("fish_data.csv")

?pivot
fish

hist(fish$Length)

pivot(fish, c(IQR, skew, kurtosis, max, min, mean, sd, var), Length)

#--------------------Quantiles--------------------------------------------------

q25 <- quantile(fish$Length,prob=(0.25))
q75 <- quantile(fish$Length,prob=(0.75))

iqr <- q75 - q25x
low <- q25 - (1.4*iqr)
upper <- q75 + (1.5*iqr)


head(pivot)


#------------------------ z test ---------------------------------------

install.packages("BSDA")
library(BSDA)

sample_mean <- c(15.84, 15.33, 15.58)

z.test(sample_mean,
       alternative = "greater", 
       mu = 15,
       sigma.x = 0.25)
