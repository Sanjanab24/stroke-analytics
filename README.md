# Stroke Risk Analytics

## Overview
End-to-end data analytics project on a 5,110-patient clinical dataset
exploring stroke risk factors using Python and PostgreSQL.

## Tools Used
- Python (Pandas, Matplotlib, Seaborn, SQLAlchemy)
- PostgreSQL
- Jupyter Notebook

## Key Findings
- Patients over 60 had a 13.57% stroke rate — 36× higher than patients under 40 (0.37%)
- Patients with both hypertension and heart disease had a 20.31% stroke rate — 6× higher than patients with neither
- Age was the strongest stroke predictor (r=0.25), while BMI showed near-zero correlation (r=0.04)
- Self-employed patients showed the highest stroke rate among work types, driven by age distribution

## Project Structure
- `stroke_eda.ipynb` — main analysis notebook
- `sql/queries.sql` — all PostgreSQL queries
- `visuals/` — generated charts

## Dataset
[Stroke Prediction Dataset — Kaggle](https://www.kaggle.com/datasets/fedesoriano/stroke-prediction-dataset)