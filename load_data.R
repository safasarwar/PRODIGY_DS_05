#load library
library(tidyverse)
library(data.table)
library(lubridate)
library(ggplot2)
library(dplyr)
library(leaflet)

#load data
us_acc<-fread("data/US_Accidents_March23.csv/US_Accidents_March23.csv")

#View first few rows
head(us_acc)