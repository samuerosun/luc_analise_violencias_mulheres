library(readxl)
library(dplyr)
library(ggplot2)

# Read the data from Excel files
df <- read_excel("Violencias_Luciane/banco_Sinan-Br.xlsx", sheet = "DF")
pop <- read_excel("Violencias_Luciane/Projeções_População_2.xlsx", sheet = "PopulaçãoAnoRegião")

# Organize and create the DB with 94236 notf_Viol
viol_sexu <- subset(df, VIOL_SEXU == "1")
viol_fisic <- subset(df, VIOl_FISIC == "1")
viol_psico <- subset(df, VIOL_PSICO == "1")
banco <- rbind(viol_fisic, viol_psico, viol_sexu)

# Remove rows with NA values
banco <- na.omit(banco)

# Remove columns VIOl_FISIC, VIOL_SEXU, VIOL_PSICO and add NOTIFIC column
banco_2 <- subset(banco, select = -c(VIOl_FISIC, VIOL_SEXU, VIOL_PSICO)) %>%
  mutate(NOTIFIC = "1")
View(banco_2)
# Summarize the data
banco_2_summar <- banco_2 %>%
  group_by(ANO_NOT, REGIAO) %>%
  summarise(SOMA = sum(as.numeric(NOTIFIC))) %>%
  arrange(ANO_NOT)
# Convert ANO column to character
banco_2_summar$ANO_NOT <- as.character(banco_2_summar$ANO_NOT)

# Convert ANO column to date format
banco_2_summar$ANO_NOT <- as.Date(banco_2_summar$ANO_NOT, format = "%Y")


# Convert ANO to Date format
#banco_2_summar$ANO <- as.Date(banco_2_summar$ANO, format = "%Y")

# Create the ggplot object and plot it
gg <- banco_2_summar %>%  
  ggplot(aes(y = SOMA, x = ANO_NOT, color = REGIAO, label = SOMA)) +
  geom_point() +
  geom_line() +
  geom_text(vjust = -0.5, size = 3) +  # Adjust position and size of the text labels
  labs(x = "Year", y = "Total Notifications", color = "Region") +
  ggtitle("Total Notifications by Year and Region")

# Print or visualize the plot
print(gg)
