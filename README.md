# Liver Disease Classification and Biomarker Analysis

An R-based data science project investigating associations between clinical biomarkers and liver disease status through exploratory data analysis, statistical hypothesis testing, regression analysis, and binary classification.

Originally developed as a university project, this repository demonstrates an end-to-end statistical analysis and machine learning workflow using clinical tabular data.

**[View Full Analysis Report](https://aliakhlaghiii.github.io/liver-disease-analysis/indian_liver_disease.html)**

## Project Objectives

- Assess clinical data quality and missing values.
- Explore demographic characteristics and biomarker distributions.
- Investigate statistical differences between disease and control groups.
- Examine correlations and regression relationships between clinical variables.
- Develop and evaluate a binary logistic regression classifier.
- Provide an interactive dashboard for biomarker exploration.

## Dataset

The project uses the Indian Liver Patient Dataset (ILPD), containing 583 records with demographic information, biochemical measurements, and recorded liver disease status.

| Variable | Description |
|---|---|
| Age | Patient age |
| Gender | Patient gender |
| Total Bilirubin | Total bilirubin concentration |
| Direct Bilirubin | Direct bilirubin concentration |
| ALP | Alkaline phosphatase |
| ALT | Alanine aminotransferase |
| AST | Aspartate aminotransferase |
| Total Proteins | Total protein concentration |
| Albumin | Albumin concentration |
| A/G Ratio | Albumin-to-globulin ratio |
| Dataset | Recorded liver disease status |

**Data source:** [Indian Liver Patient Records — Kaggle](https://www.kaggle.com/datasets/uciml/indian-liver-patient-records)

## Methodology

| Stage | Methods |
|---|---|
| Data quality assessment | Schema validation, missing value analysis, duplicate detection |
| Data preprocessing | Complete-case analysis, categorical encoding, target transformation |
| Exploratory analysis | Descriptive statistics, histograms, boxplots, demographic distributions |
| Statistical testing | Shapiro-Wilk, Wilcoxon rank-sum, Chi-square, Kruskal-Wallis |
| Multiple testing correction | Bonferroni correction |
| Correlation analysis | Spearman correlation |
| Regression analysis | Univariate and multiple linear regression, residual diagnostics |
| Classification | Binary logistic regression |
| Model validation | Stratified 70/30 train-test split |
| Model evaluation | Confusion matrix, classification metrics, ROC-AUC, baseline comparison |
| Interactive visualization | Shiny dashboard |

## Key Statistical Findings

Seven of the eight investigated biochemical biomarkers showed statistically significant differences between the disease and control groups after Bonferroni correction.

| Biomarker | Disease Median | Control Median | Significant |
|---|---:|---:|---|
| AST | 53.00 | 29.00 | Yes |
| Total Bilirubin | 1.40 | 0.80 | Yes |
| Direct Bilirubin | 0.50 | 0.20 | Yes |
| ALT | 41.00 | 28.00 | Yes |
| ALP | 229.00 | 187.00 | Yes |
| A/G Ratio | 0.90 | 1.00 | Yes |
| Albumin | 3.00 | 3.40 | Yes |
| Total Proteins | 6.55 | 6.60 | No |

The disease group exhibited higher median bilirubin and liver enzyme measurements, alongside lower median albumin levels and albumin-to-globulin ratios.

These findings describe statistical associations within the dataset and do not establish causal relationships or independent diagnostic utility.

## Model Performance

A binary logistic regression model was evaluated on 174 held-out records using a fixed classification threshold of 0.50.

| Metric | Result |
|---|---:|
| Accuracy | 71.3% |
| Sensitivity | 91.9% |
| Specificity | 20.0% |
| Precision | 74.0% |
| F1 Score | 0.820 |
| Balanced Accuracy | 0.560 |
| ROC-AUC | 0.764 |
| Majority-Class Baseline Accuracy | 71.3% |

### Confusion Matrix

| | Actual Disease | Actual No Disease |
|---|---:|---:|
| Predicted Disease | 114 | 40 |
| Predicted No Disease | 10 | 10 |

### Interpretation

The model demonstrated moderate discrimination, achieving a ROC-AUC of 0.764. However, its accuracy did not exceed the majority-class baseline.

High sensitivity and low specificity indicate that the classifier identifies disease cases more effectively than non-disease cases.

The results highlight the importance of evaluating classification models using class-specific metrics rather than relying solely on accuracy, particularly when working with imbalanced clinical datasets.

## Interactive Shiny Dashboard

The standalone Shiny application provides an interactive interface for exploring clinical biomarkers.

Features include:

- Interactive biomarker selection.
- Comparisons by disease status and gender.
- Dynamic boxplot visualization.
- Group-level descriptive statistics.
- Exploratory Wilcoxon rank-sum testing.

The dashboard is designed for exploratory data analysis rather than individual disease prediction.

## Technologies

- **Programming:** R
- **Data manipulation:** dplyr, tidyr
- **Visualization:** ggplot2, corrplot
- **Statistical analysis:** R stats
- **Machine learning and evaluation:** caTools, pROC
- **Interactive applications:** Shiny
- **Reporting:** R Markdown, knitr, Pandoc
- **Version control and report hosting:** Git, GitHub, GitHub Pages

## Installation and Usage

### Prerequisites

- R
- Pandoc
- Git

### 1. Clone the repository

```bash
git clone https://github.com/aliakhlaghiii/liver-disease-analysis.git
cd liver-disease-analysis
```

### 2. Install dependencies

```bash
Rscript requirements.R
```

### 3. Download the dataset

Download the dataset from [Kaggle](https://www.kaggle.com/datasets/uciml/indian-liver-patient-records) and place the CSV file at:

```text
data/indian_liver_patient.csv
```

The dataset is not included in this repository.

### 4. Generate the analysis report

```bash
Rscript -e 'rmarkdown::render("indian_liver_disease.Rmd")'
```

This generates `indian_liver_disease.html`, containing the complete analysis, statistical results, visualizations, and model evaluation.

### 5. Launch the interactive dashboard

```bash
Rscript -e 'shiny::runApp(".", launch.browser = TRUE)'
```

The Shiny dashboard runs locally. The static analysis report is hosted separately through GitHub Pages.

## Repository Structure

```text
liver-disease-analysis/
├── data/
│   └── indian_liver_patient.csv
├── app.R
├── indian_liver_disease.Rmd
├── indian_liver_disease.html
├── requirements.R
├── README.md
└── .gitignore
```

The `data/` directory and its CSV file must be prepared locally.

## Limitations

- Relatively small and imbalanced clinical dataset.
- Potential selection bias introduced by complete-case analysis.
- Absence of unique patient identifiers.
- Potential overlap of identical records between training and test subsets.
- Model evaluation based on a single train-test split.
- Fixed classification threshold without optimization.
- Limited specificity and generalizability.
- No external clinical validation.

## Reproducibility

The analysis uses a fixed random seed of `123`, documented preprocessing steps, explicit statistical methods, and a dependency installation script.

R session information is included at the end of the generated analysis report to document the computational environment.

## Disclaimer

This project was developed for academic and educational purposes. The statistical findings, classification model, and interactive dashboard are not intended for clinical diagnosis, treatment recommendations, or medical decision-making.

## Author

**Ali Akhlaghi**

- [GitHub](https://github.com/aliakhlaghiii)
- [Portfolio](https://aliakhlaghiii.github.io/)