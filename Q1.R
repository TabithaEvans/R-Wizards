
# QUESTION 1
install.packages("openxlsx")
library(openxlsx)
A_data <- read.xlsx("A.xlsx")
head(A_data)
B_data <- read.xlsx ("B.xlsx")
head(B_data)
P_data <- read.xlsx("P.xlsx")
head(P_data)
south <- read.xlsx("SouthEast.xlsx")
healthdata <- read.csv("Wizards Data.csv")

# A data
table(A_data$Belief)
A_dataBelief<-factor(AdataBelief,
                     levels = c("N", "Y"))

model_A <- glm(formula = Belief ~ PH + MH,
               family = binomial(link = "logit"),
               data = A_data)
summary(model_A)
exp(coef(model_A))
# PHY = 0.703, MHY = 0.5386 
exp(confint(model_A))
# Participants with ongoing physical health issues had lower odds of 
# believing their condition would worsen (OR = 0.70)
# as did those with ongoing mental health issues (OR = 0.54), 
# after adjusting for the other health condition.
# Statistical significance must be assessed before drawing conclusions about these associations.

# B data
B_dataBelief<-factor(BdataBelief,
                     levels = c("N", "Y"))
glm(formula = Belief ~ PH + MH,
    family = binomial(link = "logit"),
    data = B_data)


# P data
P_dataBelief<-factor(PdataBelief,
                     levels = c("N", "Y"))
glm(formula = Belief ~ PH + MH,
    family = binomial(link = "logit"),
    data = P_data)

# South Data
southBelief<-factor(southBelief,
                    levels = c("N", "Y"))

glm(formula = Belief ~ Phusical + Mental,
    family = binomial(link = "logit"),
    data = south)

# health data
healthdataBelief<-factor(healthdataBelief,
                         levels = c("N", "Y"))
glm(formula = Belief ~ PHYSICAL.HEALTH.ISSUES.CURRENTLY + Mental.Health.Conditions,
    family = binomial(link = "logit"),
    data = healthdata)
head(healthdata)
