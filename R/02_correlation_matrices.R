# Three correlation matrix designs for the built-in mtcars dataset.
# Following the approach in the R Graphics Cookbook, section 13.1.
#
# Run from the project root:  Rscript R/02_correlation_matrices.R

library(corrplot)

author <- "Vence N'tcha"
cars_cor <- cor(mtcars)

# Print the strongest relationships for the README
pairs <- as.data.frame(as.table(cars_cor))
pairs <- pairs[as.character(pairs$Var1) < as.character(pairs$Var2), ]
pairs <- pairs[order(-abs(pairs$Freq)), ]
cat("Strongest correlations in mtcars:\n")
print(head(transform(pairs, Freq = round(Freq, 2)), 6), row.names = FALSE)

save_plot <- function(file, expr) {
  png(file, width = 1600, height = 1600, res = 200)
  expr
  dev.off()
}

# 1. Colored circles, red labels at 90 degrees
save_plot("figures/03_corr_circles.png",
  corrplot(cars_cor, method = "circle", tl.col = "red", tl.srt = 90,
           title = paste0("mtcars correlation matrix: circles\n", author),
           mar = c(0, 0, 3, 0)))

# 2. Colored squares, black labels at 45 degrees, upper triangle
save_plot("figures/04_corr_squares.png",
  corrplot(cars_cor, method = "square", type = "upper", tl.col = "black", tl.srt = 45,
           title = paste0("mtcars correlation matrix: squares\n", author),
           mar = c(0, 0, 3, 0)))

# 3. Coefficients shown, no legend, lighter palette, ordered by clustering
light <- colorRampPalette(c("#6D9EC1", "white", "#E46726"))(200)
save_plot("figures/05_corr_coefficients.png",
  corrplot(cars_cor, method = "shade", shade.col = NA, col = light, addCoef.col = "black",
           number.cex = 0.75, cl.pos = "n", order = "hclust", tl.col = "black", tl.srt = 45,
           title = paste0("mtcars correlation matrix: coefficients\n", author),
           mar = c(0, 0, 3, 0)))

cat("Saved figures/03-05 correlation matrices\n")
