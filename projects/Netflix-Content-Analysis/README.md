# Netflix Content Analysis | Python, Pandas & Matplotlib

## Objective
Explore Netflix catalogue metadata through data cleaning and four visualizations: Movies vs TV Shows, annual additions, top genres and top countries.

## Dataset
Download [Netflix Movies and TV Shows from Kaggle](https://www.kaggle.com/datasets/shivamb/netflix-shows) and place `netflix_titles.csv` in the project's `data/` folder. The CSV is not included.

## Run
```bash
python -m pip install pandas matplotlib jupyter
jupyter notebook
```
Open `notebooks/Netflix_Content_Analysis.ipynb` and run all cells.

## Analysis workflow
1. Inspect shape, columns, types, missing values and duplicate IDs.
2. Clean whitespace and duplicates; parse `date_added` safely and derive year/month.
3. Plot Movies vs TV Shows.
4. Plot title additions by year using `date_added` (not release_year).
5. Split the multi-value `listed_in` field to rank genres.
6. Split the multi-value `country` field to rank production countries.
7. Add a short data-derived insight below each chart.

## Interpretation
This dataset is a catalogue metadata snapshot. It does not contain Netflix viewing hours, actual audience preferences or streaming performance. A title may have multiple genres and countries, so those charts count multiple category memberships.

## Status
Notebook source and setup guidance are provided. Run the notebook against the downloaded CSV and verify the generated charts and insights before claiming completed results.
