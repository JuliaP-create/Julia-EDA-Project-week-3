# Lifestyle Factors & Obesity (Latin America) — Exploratory Data Analysis

This repository contains an exploratory data analysis (EDA) of lifestyle and behavioral factors associated with obesity levels in a Latin American cohort. The analysis focuses on **which reported habits differ most between normal/under‑weight vs. overweight/obese groups**, and what practical insights emerge for prevention.

## 🗂️ Project contents
- `251021_Julia_project.ipynb` — the full EDA notebook (data cleaning, visualizations, and statistical tests).
- `README_EDA.md` — you are here.

> **Note:** The dataset itself is *not* included in this folder. See “Dataset” below for the source and download link.

---

## 📊 Dataset
- **Name:** *Estimation of Obesity Levels Based on Eating Habits and Physical Condition*
- **Source:** UCI Machine Learning Repository  
  https://archive.ics.uci.edu/dataset/544/estimation+of+obesity+levels+based+on+eating+habits+and+physical+condition
- **Population:** Individuals from several Latin American countries.
- **Target variable:** `NObeyesdad` — categorical obesity level (e.g., *Insufficient_Weight*, *Normal_Weight*, *Overweight_Level_I/II*, *Obesity_Type_I/II/III*).
- **Important caveats:** The version used is known to include **synthetic oversampling (SMOTE)**; variables are **self‑reported** via a web form; the data is **cross‑sectional** (no causality).

---

## 🎯 Primary question
> **Which reported habits differ most between normal/under‑weight vs. overweight/obese groups?**

Related sub‑questions:
- Which *modifiable* behaviors (dietary choices, activity, calorie monitoring) show the clearest separation across obesity levels?
- Which variables are weak differentiators and likely low‑value for simple screening?

---

## 🧪 Methods & workflow (what the notebook does)

1. **Load & inspect**
   - Read CSV (`ObesityDataSet_raw_and_data_sinthetic.csv`), view schema and missingness.
   - Create **BMI** from weight & height for continuous analyses.

2. **Data cleaning & typing**
   - Fix categorical variables that were stored as floats (e.g., `FCVC`, `NCP`, `CH2O`, `FAF`, `TUE` → cast to ordered categories where meaningful).
   - Verify unique counts and category balance; address SMOTE artifacts by using **non‑parametric / categorical** analyses alongside numeric summaries.

3. **Univariate exploration**
   - Distributions and counts per category (bar charts).
   - **Q–Q plot** for BMI to assess normality (approx. normal center with tail deviations).

4. **Bivariate analysis**
   - **Categorical vs. target (`NObeyesdad`)**: Chi‑square tests with **Cramér’s V** for effect size.
   - **Ordinal/ordered variables**: **Spearman** correlation matrix & heatmap (e.g., `FCVC`, `NCP`, `CH2O`, `FAF`, `TUE`, `CAEC`, `CALC`, `NObeyesdad`).
   - **BMI vs. obesity level**: boxplots to confirm expected monotonicity.

5. **Interpretation**
   - Synthesize which behaviors show the clearest separation across obesity levels and highlight practical implications.

---

## 🧠 Key findings (from the notebook)

- **Most actionable differentiators**
  - **Calorie monitoring (`SCC`)**: Severe obesity (BMI ≥ 40) is **rare** among those who report monitoring calories.
  - **High‑calorie food consumption (`FAVC`)**: Clear separation between *Yes/No* groups across obesity levels.
  - **Physical activity (`FAF`)**: Stepwise decrease in BMI with increasing activity.
  - **Active transport (`MTRANS`)**: Walking is associated with lower median BMI compared to automobile use.

- **Weaker differentiators**
  - **Smoking (`SMOKE`)**, **water intake (`CH2O`)**, **technology use (`TUE`)** show **small effect sizes** (e.g., Cramér’s V around ~0.1–0.2).

- **General patterns**
  - Obesity appears **multifactorial** — **no single factor** shows strong correlation (|ρ| < ~0.35).
  - **Diet‑related behaviors** tend to show **stronger associations** than physical‑activity measures in this dataset.
  - Some relationships are **non‑linear / threshold‑like**: significant chi‑square associations don’t always translate into large rank correlations.

> ⚠️ **Interpret with caution:** Results come from **self‑reported**, **cross‑sectional**, and partially **synthetic** data. Validate with real‑world, longitudinal data before policy or clinical use.

---

## 🧾 Variables (selected)
- **Target:** `NObeyesdad` — 7‑level obesity class.
- **Dietary:** `FAVC` (high‑calorie foods), `FCVC` (vegetable consumption frequency), `NCP` (number of main meals), `CAEC` (food between meals), `CALC` (alcohol intake).
- **Activity / lifestyle:** `FAF` (physical activity frequency), `TUE` (screen/technology use), `MTRANS` (main transportation mode), `SCC` (calorie monitoring), `SMOKE`.
- **Anthropometrics:** `Height`, `Weight`, derived `BMI`.
- **Demographics:** `Gender`, `Age`, `family_history_with_overweight`.

> The notebook contains the complete set and the category encodings used for analysis.

---

## 🛠️ Environment & requirements

Install with `pip`:
```bash
pip install pandas numpy matplotlib seaborn scipy
```

Python 3.9+ recommended.

---

## ▶️ How to run the notebook

1. Download the dataset CSV from UCI (see link above) and place it next to the notebook as:
   ```
   ObesityDataSet_raw_and_data_sinthetic.csv
   ```
2. Open the notebook:
   ```bash
   jupyter notebook 251021_Julia_project.ipynb
   ```
3. Run all cells in order. Plots and tables will render inline.

---

## 📌 Limitations & future work

**Limitations**
1. **Synthetic oversampling (SMOTE)** — patterns may be inflated; validate on raw observational data.
2. **Cross‑sectional & self‑reported** — cannot infer causality; subject to recall/desirability bias.
3. **Age skew** — limited elderly representation.
4. **Small subgroups** — some categories (e.g., smokers) have relatively low counts.

**Next steps**
- Replace/augment with **real‑world** longitudinal cohorts.
- Add **pre‑registration** for hypotheses and statistical plans.
- Explore **multivariable modeling** (e.g., ordinal logistic regression) with proper calibration & validation.
- Investigate **interaction effects** (diet × activity; calorie monitoring × food frequency).
- Perform **robustness checks** (sensitivity analyses for category encodings and cut‑points).

---

## ✍️ Attribution

This EDA was prepared by **Julia** as a first pass to understand lifestyle correlates of obesity in a Latin American sample using the UCI dataset above. 
