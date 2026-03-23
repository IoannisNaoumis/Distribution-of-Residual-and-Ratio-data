
#GWAS_FINAL_DATASET

#import gwas phenotypes
library(readxl)

# Import file
gwas_data <- read_excel("GWAS_Final_Dataset.xlsx", sheet = 1)

# Remove first row
gwas_data <- gwas_data[-1, ]

# Make column names valid
colnames(gwas_data) <- make.names(colnames(gwas_data))

# Check column names
colnames(gwas_data)

# Extract accession + ONLY the two phenotypes you want
phenotype_data <- gwas_data[, c("FID...2", 
                                "Residuals_all", 
                                "Ratio_all_clean")]

# Rename accession column
colnames(phenotype_data)[1] <- "Accession"

# Remove rows with missing values
phenotype_data <- phenotype_data[complete.cases(phenotype_data), ]

# Convert to numeric
phenotype_data$Residuals_all   <- as.numeric(phenotype_data$Residuals_all)
phenotype_data$Ratio_all_clean <- as.numeric(phenotype_data$Ratio_all_clean)

# Remove rows that failed numeric conversion
phenotype_data <- phenotype_data[
  !is.na(phenotype_data$Residuals_all) &
    !is.na(phenotype_data$Ratio_all_clean), ]

# Export cleaned file
write.table(phenotype_data,
            "selenium_selected_phenotypes.txt",
            quote = FALSE,
            row.names = FALSE,
            sep = "\t")


# Sort
resall_sorted <- phenotype_data[order(phenotype_data$Residuals_all), ]

# Plot
plot(resall_sorted$Residuals_all,
     pch = 16,
     xlab = "Accessions",
     ylab = "Residuals_all",
)

# Sort
ratioall_sorted <- phenotype_data[order(phenotype_data$Ratio_all_clean), ]

# Plot
plot(ratioall_sorted$Ratio_all_clean,
     pch = 16,
     xlab = "Accessions",
     ylab = "Ratio_all_clean",
)

