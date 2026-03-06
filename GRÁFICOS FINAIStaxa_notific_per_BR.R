library(dplyr)

# Step 1: Calculate the total number of cases for each combination of year and region
total_cases <- banco_2 %>%
  group_by(ANO_NOT, REGIAO) %>%
  summarise(SOMA = sum(as.numeric(NOTIFIC)))

# Step 2: Calculate the total population of Brazil for each year
total_population <- pop %>%
  filter(REGIÃO == "Brasil") %>%
  select(ANO_NOT, POPULAÇÃO)

# Step 3: Merge the total number of cases and total population data
merged_data <- left_join(total_cases, total_population, by = "ANO")

# Step 4: Calculate the rate (TAXA) using the total population of Brazil
taxa_brasil <- merged_data %>%
  mutate(TAXA = round(((SOMA / POPULAÇÃO) * 100000), digits = 2))

# Plot the graph comparing Brazil regions with lines representing age ranges
ggplot(taxa_brasil, aes(y = TAXA, x = ANO, color = REGIAO, label = TAXA)) +
  geom_point() +
  geom_line() +
  labs(x = "Anos", y = "Taxa de Notificações", color = "Regiões Brasileiras") +
  ggtitle("Tendencia na taxa de notificações de violencia contra mulheres rurais por 100mil Habitantes\n
          (usando a população brasileira como denominador") #+
  #facet_wrap(~ IDADE, nrow = 2)