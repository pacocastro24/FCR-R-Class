


#==================================================================

#Intro to R lesson 
#Date: Thu Aug 27 2026

#==================================================================

3 + 4
14 + 14
20 * 4

#Objects

greet <- function(name) {
  message <- paste("Hola,", name)  # paste() combines text
  return(message)
}
# Call the function using = for the argument
greet(name = "Paco")

# "option" + "_" te da "<-"

#Data Types:

#1.numeric: for any numerical value
#2.interger: fpr whole numbers (eg. 5 leaves) you can put an "L" after a number so that R knows it's interger. 
#3. logical: for TRUE and FALSE statements
#4:characters:
#5. complex: imaginry number

#Vectors in R: sequence of elements of the same type

a <- c(1,2,3,4,5)
b <- c(6,7,8,9,10)

a + b
a * b

c <- (a+b)
c

#Matrices: A matrix is a tro-dimensional rectangular data set. 
#It can be created using vector input to the matrix funcion. 

my_matrix <-  matrix(
  data = 1:9,
  nrow = 3,
  ncol = 3,
  byrow = TRUE)
my_matrix


#Data Frames: Data frames are tabular data objects. 
#unlike a matrix, in a data frame each column can contain different modes of data. 

getwd() #will give you your path. Same as pwd
setwd() #will set your path. Kinda like changing directories.

#There's no "cd" here. You have to set the wd everytime. 

#Session, Set Working Directory, Choose Directory

#Reading Data:

df[,1] #Will print the first column from the object data. 

df[1,] #Will print the first row of the object data. 

df[1,1] #Gets the first row and first column from the object data. 


# In: greet <- function(name)
#       ^
# Is the R object 

#R is a function based language whee a "function" takes in some input and produces some output. 
#What happens in a function, stays in a function. 

#Data Visualization in R:
#Most powerful approach to statistical graphs, based in the Grammar of Graphics
#A graphics language, composed of layers, geoms (points, lines, regions), each with grraphical aesthetics(color, size, shape)

install.packages("ggplot2")
install.packages("palmerpenguins")

library(palmerpenguins)
library(ggplot2)
data(penguins)

ggplot(data = penguins,
       aes(x = flipper_length_mm,
           y = body_mass_g)) +
  geom_point(aes(color = species, shape = species))

#===============================================================================

