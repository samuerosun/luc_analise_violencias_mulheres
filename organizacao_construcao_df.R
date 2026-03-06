# construindo e organizando o banco de dados
library(readxl)
library(dplyr)
library(ggplot2)

df <- read_excel("banco_Sinan-Br.xlsx")
pop <- read_excel("Projeções_População_2.xlsx")
#pop <- read_excel("Violencias_Luciane/Projeções_População_2.xlsx", sheet = "PopulaçãoAnoRegião")
View(pop)
View(df)

#organizando e criando o DB com 94236 notf_Viol
viol_sexu <- subset(df, VIOL_SEXU == "1")
viol_fisic <- subset(df, VIOl_FISIC == "1")
viol_psico <- subset(df, VIOL_PSICO == "1")
banco <- rbind(viol_fisic, viol_psico, viol_sexu)
#banco$ID <- seq_len(nrow(banco))
#banco$ANO <- as.numeric(banco$ANO)
#banco$ANO <- factor(banco$ANO)
banco <- na.omit(banco)

View(banco)
