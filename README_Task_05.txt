Task_5: US Accidents Analysis (EDA & Cleaning in R)

Project Overview
This project performs detailed Exploratory Data Analysis (EDA) and cleaning on the US Accidents (March 2023) dataset.
The aim is to identify accident patterns across states, weather conditions, time, and road features using R visualization tools.

Dataset
- File: US_Accidents_March23.csv
- Source: Kaggle (US Accidents Dataset)
- Description: Real-world dataset containing millions of accident records from 49 US states. 
  Each row represents one traffic accident with features such as severity, location, weather, and road conditions.

## Dataset
The dataset used in this project ("US_Accidents_March23.csv") is large (~188 MB) 
and has been excluded from the GitHub repository to stay within size limits.
Please download it from [Kaggle - US Accidents Dataset](https://www.kaggle.com/sobhanmoosavi/us-accidents)
and place it inside the `data/` folder before running the scripts.


Libraries Used
library(tidyverse)
library(data.table)
library(lubridate)
library(ggplot2)
library(dplyr)
library(leaflet)

Data Cleaning Steps
1. Checked dataset structure and summary:
   str(us_acc)
   summary(us_acc)

2. Verified column names using:
   colnames(us_acc)

3. Removed missing values from key columns:
   us_acc <- us_acc %>% drop_na(Weather_Condition, Start_Time, Start_Lat, Start_Lng)

EDA and Visualization

1. Weather Conditions Analysis
   - Counted top 10 weather conditions with most accidents:
     weather <- us_acc %>% count(Weather_Condition, sort = TRUE) %>% top_n(10, n)
   - Visualized using horizontal bar plot:
     ggplot(weather, aes(x=weather, y=n, fill=weather)) +
       geom_bar(stat="identity") + coord_flip() + theme_minimal()

2. Severity Analysis
   - Converted `Severity` from numeric to factor.
   - Counted severity levels and visualized using bar chart with percentage labels.

3.  Time Analysis
   - Extracted Year, Month, and Hour from `Start_Time`.
   - Visualized accident counts by Year, Month, and Hour.
   - Used ggplot histograms and bar plots with percentage annotations.

4.  State-wise Analysis
   - Identified Top 5 states with most accidents:
     top_5_states <- tail(sort(table(us_acc$State)),5)
   - Created base R barplot:
     barplot(top_5_states, main="Max Accidents", col=factor(top_5_states))
     text(x=bar_positions, y=top_5_states, labels=top_5_states, pos=3)

5.  City-wise Analysis
   - Identified Top 5 cities with most accidents.
   - Visualized using barplot similar to states.

6.  Road Condition Analysis
   - Analyzed accident counts under various road conditions:
     road_cols <- c("Amenity", "Bump", "Crossing", "Junction", "Traffic_Signal")
     road_data <- us_acc %>% summarise(across(all_of(road_cols), sum, na.rm = TRUE)) %>%
     pivot_longer(cols = everything(), names_to = "Condition", values_to = "Count")
   - Visualized using ggplot bar chart with reordered conditions.

7.  Accident Hotspot Visualization
   - Selected 1000 random accident points from California (`State == "CA"`).
   - Used leaflet to map accident hotspots with circle markers.

     leaflet(subset_acc) %>%
       addTiles() %>%
       addCircleMarkers(lng=~Start_Lng, lat=~Start_Lat, radius=2, color="darkred", opacity=0.5)

 Key Insights
- California and Texas have the highest accident frequencies.
- Rain, fog, and mist are among top weather conditions linked with high accident counts.
- Most accidents occur during daylight hours.
- Junctions and crossings are frequent accident spots.

Author
Safa Sarwar
Task_5 — Exploratory Data Analysis of US Accidents in R
