# Load required libraries
library(rpart)
library(rpart.plot)

# Use built-in iris dataset
data(iris)

# Train a decision tree model
treeModel <- rpart(Species ~ Sepal.Length + Petal.Length, data = iris, method = "class")

# Define the output folder and file path
output_dir <- "C:/Users/elott/OneDrive/Desktop/Coding Projects/DecisionTrees_Demo"
output_file <- file.path(output_dir, "decision_tree_plot.pdf")

# Create the folder if it doesn't exist
if (!dir.exists(output_dir)) {
  dir.create(output_dir, recursive = TRUE)
  cat("Created folder:", output_dir, "\n")
}

# Save the plot to PDF
pdf(output_file)
rpart.plot(treeModel, box.palette = "Blues")
dev.off()

cat("PDF saved successfully at:", output_file, "\n")