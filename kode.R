library(ggplot2)
library(factoextra)
library(FactoMineR)
library(readr)

# Import dataset win-clustering.csv
data <- read.csv("D:/UNIVERSITY/KULIAH - DEPARTEMEN SEM 4/METKUAN/project/wine-clustering.csv")

# Melihat isi dataset
View(data)

# Mengambil data numerik saja (walaupun dataset berisi data numerik)
data.active <- data[, sapply(data, is.numeric)]

# PCA
hasil_pca <- prcomp(data.active, scale = TRUE)

hasil_pca

fviz_eig(hasil_pca)

fviz_pca_biplot(hasil_pca, repel = TRUE,
                col.var = "#2e9fdf",
                col.ind = "#696969")
