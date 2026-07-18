# Child Immunization Prediction in Pakistan

## Overview
A machine learning project to predict full child immunization outcomes in Pakistan using nationally representative survey data. The goal was to identify which demographic, socioeconomic, and healthcare-access factors most strongly predict whether a child receives complete immunization, to support evidence-based public health planning.

## Data Source
Pakistan Demographic and Health Survey (PDHS) 2017–18
Note: Raw survey microdata is not redistributed in this repository per DHS Program data-use terms. Only analysis code is shared here.

## Approach
- **Data preparation** — Extracted, cleaned, and transformed large-scale PDHS survey data, handling missing values and encoding categorical demographic/socioeconomic variables
- **Feature engineering** — Constructed indicators related to maternal education, household wealth, healthcare access, and geographic region to use as predictors
- **Modeling** — Trained and compared four classification models:
  - Logistic Regression
  - Random Forest
  - XGBoost
  - Support Vector Machine (SVM)
- **Evaluation** — Assessed model performance using accuracy and robustness checks across models to determine the most reliable predictors of immunization status
- **Statistical analysis** — Complementary analysis performed in Stata for cross-validation of key relationships (see `imunizatin.do`)

## Key Findings
-Trained and compared Logistic Regression, Random Forest, and Gradient Boosting classifiers, all tuned via GridSearchCV with 5-fold cross-validation optimizing for ROC-AUC
-All three models achieved near-perfect accuracy (>99.9%) and ROC-AUC (~1.00) on the test set
-Random Forest feature importance identified individual vaccine-dose records (measles, polio, pentavalent doses) as the dominant predictors, alongside facility delivery and adequacy of antenatal care (ANC) visits

## Files
- `DS_Project.ipynb` — full notebook: data cleaning, feature engineering, model training and evaluation
- `imunizatin.do` — Stata script for supplementary statistical analysis
- `Project_DS.pptx` — presentation summarizing methodology and findings
- `README.md` — this file

## Tools
Python (Pandas, NumPy, Scikit-learn), Stata, PDHS survey data (2017–18)

## Team
Group project completed as part of the Problem Solving with Data Science course, Information Technology University of the Punjab.
