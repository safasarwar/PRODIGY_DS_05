#loading libraries
library(tidyverse)
library(data.table)
library(lubridate)
library(ggplot2)
library(dplyr)
library(leaflet)

#check structure
str(us_acc)
summary(us_acc)

#check columns
colnames(us_acc)

#remove missing values 
us_acc<-us_acc%>%
  drop_na(Weather_Condition, Start_Time, Start_Lat, Start_Lng)

#Analyze by weather
#Top 10 weather conditions with most accidents
weather<-us_acc%>%
  count(Weather_Condition,sort = TRUE)%>%
  top_n(10,n)

ggplot(weather,aes(x=weather,y=n,fill = weather))+
  geom_bar(stat = "identity")+
  coord_flip()+
  theme_minimal()+
  labs(title = "Top Weather conditions During Accidents",x="Weather conditions",y="Number of Accidents")  

# Finding:
# Identified the top 10 weather conditions with the most accidents.
# Clear and cloudy weather conditions were responsible for a major portion of total accidents.


#Analyze by severity

#convert numeric to factor
us_acc$Severity<-as.factor(us_acc$Severity)
table(us_acc$Severity)

ggplot(us_acc,aes(Severity,fill = Severity))+
  geom_bar()+
  geom_text(stat = "count",
    aes(label = paste0(round(..count../sum(..count..)*100, 1), "%")),
    vjust = -0.2)+
  theme_minimal()+
  labs(title = "Accidents by severity",x="Severity",y="Count")

# Findings:
# Severity levels mostly ranged from 2 to 3.
# High-severity accidents were comparatively less frequent.


#Analyze by  Time column

#Extracting year from time column
us_acc$Start_Year <- as.numeric(format(us_acc$Start_Time,'%Y'))
table(us_acc$Start_Year)

ggplot(us_acc,aes(Start_Year,fill = Start_Year))+
  geom_bar(fill = "darkblue")+
  geom_text(stat = "count",
            aes(label = paste0(round(..count../sum(..count..)*100, 1), "%")),
            vjust = -0.2)+
  theme_minimal()+
  labs(title = "Accident By Years",x="Years",y="Count")

# Findings:
# Accidents increased significantly between 2016 and 2020.


# extracting month from time column
us_acc$Month <- as.numeric(format(us_acc$Start_Time, '%m'))
table(us_acc$Month)

ggplot(us_acc,aes(Month,fill = Month))+
  geom_bar(fill = "steelblue",color = "black")+
  geom_text(stat = "count",
            aes(label = paste0(round(..count../sum(..count..)*100, 1), "%")),
            vjust = -0.2)+
  theme_minimal()+
  labs(title = "Accident By Months",x="Years",y="Count")

# Findings:
# Monthly trend showed peaks during winter and rainy seasons.


#Analyze by Time
us_acc$Hour <- hour(us_acc$Start_Time)

ggplot(us_acc, aes(x = Hour)) +
  geom_histogram(binwidth = 1, fill = "lavender", color = "black") +
  labs(title = "Accidents by Hour of Day", x = "Hour of Day", y = "Accident Count") +
  theme_minimal()

# Findings:
# Hourly pattern revealed that accidents are most frequent during rush hours 
# (morning 7–9 AM and evening 4–6 PM).


#Analyze by states

#Top 5 states with most accidents
top_5_states <- tail(sort(table(us_acc$State)),5)
top_5_states

bar_positions_state <- barplot(top_5_states, main = "Max Accidents", col = factor(top_5_states))
text(x = bar_positions_state, y = top_5_states, labels = top_5_states, pos = 3)

# Findings:
# California and Florida ranked among the top states with the highest number of accidents.


#Analyze by city

#Top 5 cities with most accidents
top_5_city <- tail(sort(table(us_acc$City)),5)
top_5_city

bar_positions_city<- barplot(top_5_city, main = "Max Accidents", col = factor(top_5_city))
text(x = bar_positions_city, y = top_5_city, labels = top_5_city, pos = 3)

# Findings:
# Major cities such as Los Angeles and Houston showed higher accident concentrations.


#Analyze by Road Conditions

road_cols <- c("Amenity", "Bump", "Crossing", "Junction", "Traffic_Signal")
road_data <- us_acc %>%
  summarise(across(all_of(road_cols), sum, na.rm = TRUE)) %>%
  pivot_longer(cols = everything(), names_to = "Condition", values_to = "Count")

ggplot(road_data, aes(x = reorder(Condition,Count),y = Count, fill = Condition)) +
  geom_bar(stat = "identity") +
  labs(title = "Accidents by Road Conditions", x = "Condition", y = "Accident Count") +
  theme_minimal() +
  theme(legend.position = "none")

# Findings:
# Road features like junctions, crossings, and traffic signals were strongly associated 
# with a higher number of accidents.


#Visualize Accident Hotspots

#visualize 1000 random accidents from one state

subset_acc <- us_acc %>%
  filter(State == "CA") %>%
  sample_n(1000)

leaflet(subset_acc) %>%
  addTiles() %>%
  addCircleMarkers(
    lng = ~Start_Lng, lat = ~Start_Lat,
    radius = 2, color = "darkred", opacity = 0.5)%>%
  addLegend("bottomright", title="Accident Hotspots", colors="darkred", labels="CA Accidents")

# Findings:
# Leaflet map displayed clear accident hotspots in California.


# CONCLUSION:
# The majority of accidents occur under normal weather but high traffic hours.
# Urban states with dense traffic have higher accident frequency.
# The insights can be useful for traffic management, road safety policies, and awareness programs.
