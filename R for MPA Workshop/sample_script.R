#Sample R Script for practice problems in R Crash Course for MPA students

# Run once in the R console only if tidyverse is not installed: 
install.packages("tidyverse") 
library(tidyverse)

#DATA PROCESSING PRACTICE PROBLEMS
#Filtering Practice
acs2024 |>
  filter(COUNTYFIP == 049 & EDUC>=6) |>
  select(COUNTYFIP, EDUC)

#Mutating Practice
acs2024 |>
  mutate(not_labor_force = if_else(EMPSTAT == 3, TRUE, FALSE)) |>
  filter(not_labor_force == TRUE) |>
  select(EMPSTAT, not_labor_force, SEX)

#Sorting Practice
acs2024 |>
  arrange(desc(TRANTIME)) |>
  select(STATEFIP, TRANTIME) |>
  head()

#DATA ANALYSIS AND VISUALIZATION PRACTICE PROBLEMS
#Summarazing Practice
acs2024 |>   
  group_by(SEX) |>   
  summarise(     
    average_commute = mean(TRANTIME),     
    .groups = "drop"   
  )

#Summarazing Bonus
acs2024 |>   
  group_by(SEX) |>   
  summarise(     
    average_commute = mean(TRANTIME),     
    median_commute = median(TRANTIME),
    min_commute = min(TRANTIME),
    max_commute = max(TRANTIME),     
    .groups = "drop"   
  )

##To determine what impacts the mean and median, try filtering by demographics like age, then filter out those outside the labor force as well
acs2024 |>   
  group_by(SEX) |> 
  filter(AGE >= 18 & EMPSTAT != 3) |> 
  summarise(     
    average_commute = mean(TRANTIME),     
    median_commute = median(TRANTIME),
    min_commute = min(TRANTIME),
    max_commute = max(TRANTIME),     
    .groups = "drop"   
  )

#Plotting Practice
acs2024 |>      
  ggplot(aes(x = TRANTIME)) +        
  geom_histogram(binwidth = 10, fill = "lightblue", color = "black") +        
  labs(            
    title = "Most commutes are under an hour",            
    x = "Commute Time in Minutes",            
    y = "Number of Utah Residents"          
  ) +      
  theme_minimal()

#Plotting Bonus
acs2024_income |>      
  filter(COUNTYFIP == 049 & AGE >= 18 & EMPSTAT!=3) |>        
  ggplot(aes(x = TRANTIME, y = FTOTINC)) +        
  geom_point(color = "brown", size = 2.5) +        
  geom_smooth(method = "lm") +        
  labs(            
    title = "A Longer Commute Doesn't Mean More Money",            
    x = "Commute Time in Mintues",            
    y = "Annual Family Income"          
  ) +      
  theme_minimal()

#Saving Practice
write_csv(acs2024_income, "acs2024_income.csv")

