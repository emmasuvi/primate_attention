#### For compiling BORIS data and formatting ready for analyses ####
### creates clean data file output with attention scores/percentages ###

#### PACKAGES ####

library(tidyverse)

#### import data ####
#import time budget from BORIS
xdata <- read.csv("squirrels_2018/time_budget_analysis.csv")

#remove Guacamole (no data) and no focal subject (Leonardo to fix)
xdata <- xdata %>% 
  filter(Subject != "Guacamole") %>% 
  filter(Subject != "No focal subject")

#create attention proportion scores for each subject
#remove unneeded columns
xdata_scores <- xdata[, c(7,9,11)]
#re-shape data
xdata_scores <-xdata_scores %>% pivot_wider(names_from = Modifiers, values_from = Total.duration..s.)
#create total coding duration (without occlusion)
xdata_scores$coding_total <-  xdata_scores$Attending + xdata_scores$`Not attending`
#calculate attending percentage
xdata_scores$attending_perc <- xdata_scores$Attending/xdata_scores$coding_total
#calculate not attending percentage
xdata_scores$no_attending_perc <- xdata_scores$`Not attending`/xdata_scores$coding_total
#calculate occluded percentage
xdata_scores$occl_perc <- xdata_scores$Occluded/(xdata_scores$Attending + xdata_scores$`Not attending`+xdata_scores$Occluded)

#write output file
write.csv(xdata_scores, "squirrel_2018_attending_scores.csv")
