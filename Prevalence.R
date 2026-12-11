install.packages("openxlsx")
library(openxlsx)

team.data <- read.csv("Wizards_data.csv")

a.data <- read.xlsx("A.xlsx")
b.data <- read.xlsx("B.xlsx")
p.data <- read.xlsx("P.xlsx")
south.data <- read.xlsx("SouthEast.xlsx")

View(team.data)
View(a.data)
View(b.data)
View(p.data)
View(south.data)

#assess mental health in each cohort
#a data
hist(a.data$MH)
as.numeric(a.data$MH)
#converting mental health data to dummy binomial variables
a.data$MH <- ifelse(a.data$MH=="Y",1, 0) #1 if yes to mental health, 0 otherwise

hist(a.data$MH, 
    breaks = 2,
    ylim = c(0,50),
     main = "a data mental health frequencies", 
     xlab = "no mental health issues vs mental health issues")

#ideally should be binary and x axis not be continuous

#b data
#converting mental health data to dummy binomial variables
b.data$MH <- ifelse(b.data$MH=="Y",1, 0) #1 if yes to mental health, 0 otherwise
#converint to numeric to make histogram
as.numeric(b.data$MH)
hist(b.data$MH, 
     breaks = 2,
     ylim = c(0,50),
     main = "b data mental health frequencies", 
     xlab = "no mental health issues vs mental health issues")

##p data
#converting mental health data to dummy binomial variables
p.data$MH <- ifelse(p.data$MH=="Y",1, 0) #1 if yes to mental health, 0 otherwise
#convert to numeric to make histogram
as.numeric(p.data$MH)
hist(p.data$MH, 
     breaks = 2,
     ylim = c(0,50),
     main = "p data mental health frequencies", 
     xlab = "no mental health issues vs mental health issues")

#south data
#converting mental health data to dummy binomial variables
south.data$Mental <- ifelse(south.data$Mental=="Y",1, 0) #1 if yes to mental health, 0 otherwise
#convert to numeric to make histogram
as.numeric(south.data$Mental)
hist(south.data$Mental, 
     breaks = 2,
     ylim = c(0,300),
     main = "south data mental health frequencies", 
     xlab = "no mental health issues vs mental health issues")
#no mental health issues in the data, but does not show in histogram



#ASSESS PHYSICAL HEALTH IN EACH COHORT
#a data
as.numeric(a.data$PH)
#converting mental health data to dummy binomial variables
a.data$PH <- ifelse(a.data$PH=="Y",1, 0) #1 if yes to physical health issues, 0 otherwise

hist(a.data$PH, 
     breaks = 2,
     ylim = c(0,50),
     main = "a data physical health frequencies", 
     xlab = "no physical health issues vs physical health issues")

#ideally should be binary and x axis not be continuous

#b data
#converting mental health data to dummy binomial variables
b.data$PH <- ifelse(b.data$PH=="Y",1, 0) #1 if yes to mental health, 0 otherwise
#converint to numeric to make histogram
as.numeric(b.data$PH)
hist(b.data$PH, 
     breaks = 2,
     ylim = c(0,50),
     main = "b data physical health frequencies", 
     xlab = "no physical health issues vs physical health issues")

#all have no physical health issues

##p data
#converting mental health data to dummy binomial variables
b.data$PH <- ifelse(b.data$PH=="Y",1, 0) #1 if yes to mental health, 0 otherwise
#converint to numeric to make histogram
as.numeric(b.data$PH)
hist(p.data$PH, 
     breaks = 2,
     ylim = c(0,50),
     main = "b data physical health frequencies", 
     xlab = "no physical health issues vs mental health issues")






