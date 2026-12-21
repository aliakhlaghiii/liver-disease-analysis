# Liver disease classification and biomarker analysis in R
How well can routine blood tests and demographic data distinguish people with and without a recorded liver disease diagnosis? This project explores that question using the Indian Liver Patient Dataset. The [R Markdown notebook](indian_liver_disease.Rmd) combines statistical analysis, a logistic regression classifier and an interactive Shiny dashboard.

[View Full Analysis Report](https://aliakhlaghiii.github.io/liver-disease-analysis/indian_liver_disease.html)

## Key finding

At a probability threshold of 0.5, the classifier identified **114 of 124 cases** but also flagged **40 of 50 controls**. Its 71.3% accuracy matched a simple baseline that labelled every record as a case. Looking at sensitivity and specificity separately makes this trade-off clear.

| Held-out set | Predicted disease | Predicted no disease |
|---|---:|---:|
| Recorded disease | 114 | 10 |
| No recorded disease | 40 | 10 |

| Metric | Calculation | Result |
|---|---:|---:|
| Sensitivity | 114 / 124 | 91.9% |
| Specificity | 10 / 50 | 20.0% |
| Accuracy | 124 / 174 | 71.3% |

These figures come from the confusion matrix reported in the notebook. They describe a single train/test split. The model has no external validation and is intended for educational use only.

## Analysis

- **Explore the data.** Inspect 583 records, check missing values and remove incomplete rows. Compare demographic characteristics and laboratory measurements across groups.
- **Investigate associations.** Examine correlations and fit linear regression models for total bilirubin. Compare liver enzyme levels across groups and apply a Bonferroni correction to the three enzyme t-tests.
- **Evaluate classification.** Fit a binary logistic regression using age, gender and laboratory measurements. Split the data by class into 70% training and 30% test sets with a random seed of 123.

## Interactive dashboard

Select a measurement such as total bilirubin and group the observations by disease status or gender. The Shiny app updates a box plot, group means, standard deviations and a Wilcoxon rank-sum test. The dashboard explores observed measurements. It does not generate individual risk predictions.

## Run locally

1. Clone the repository and open RStudio in the project directory.

   ```bash
   git clone https://github.com/aliakhlaghiii/tabular-classification.git
   cd tabular-classification
   ```

2. Download [Indian Liver Patient Records from Kaggle](https://www.kaggle.com/datasets/uciml/indian-liver-patient-records). Place `indian_liver_patient.csv` beside `indian_liver_disease.Rmd`. The CSV is not included in this repository. Keep the original column names and the `Dataset` labels of 1 for cases and 2 for controls.

3. Install the dependencies once in the R console.

   ```r
   install.packages(c("rmarkdown", "knitr", "ggplot2", "dplyr", "tidyr",
                      "corrplot", "caTools", "shiny"))
   ```

4. Open `indian_liver_disease.Rmd`. Run the following in the console before the first plot, which appears before the notebook loads ggplot2.

   ```r
   library(ggplot2)
   library(dplyr)
   ```

5. Run the analysis chunks in order through the classification metrics. To launch the app, go to **Interactive dashboard** and replace the machine-specific CSV path in that chunk with the following line.

   ```r
   df <- read.csv("indian_liver_patient.csv")
   ```

   Run the dashboard chunk interactively. Stop the app before continuing with the remaining analysis.

## Further evaluation

A useful next step would be to compare probability thresholds using cross-validation on the training data, then evaluate the selected threshold on an independent test set. This would show how much sensitivity changes when reducing false positives.
