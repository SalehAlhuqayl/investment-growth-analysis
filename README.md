## Investment Growth Analysis: Tadawul All-Share Index vs Gold Futures

A concise, reproducible analysis comparing the growth of a 1,000 SAR investment in the Tadawul All-Share Index and Gold Futures over the period November 1998 to May 2023.

### Overview
- **Goal**: Compare historical investment growth and summarize which asset performed better over the specified period.
- **Timeframe**: November 1998 → May 2023 (per the source datasets).
- **Method**: Monthly percent change is computed from the High price series; cumulative growth is applied to a constant initial capital (1,000 SAR).

### Data
- `data/tadawul_index.csv`: Monthly index data sourced from Yahoo Finance.
- `data/gold_futures_index.csv`: Monthly futures data sourced from Investing.com.
- Index values are taken from the first day of each calendar month and use the High column in this analysis.

### Analysis File
- `analysis/investment_growth_analysis.Rmd`: R Markdown with code and narrative for the full analysis, including:
  - Data loading and cleaning (tidyverse)
  - Cumulative investment growth calculation
  - Individual and combined growth plots
  - Brief interpretation and conclusion

### Quick Start
1) Install R (4.x recommended) and R packages:
   ```r
   install.packages(c("tidyverse", "rmarkdown"))
   ```
2) Render the analysis to HTML:
   - From R:
     ```r
     rmarkdown::render("analysis/investment_growth_analysis.Rmd", output_format = "html_document", output_file = "analysis/analysis.html")
     ```
   - Or via script:
     ```bash
     Rscript scripts/render.R
     ```
   - PDF/Word require additional tooling (LaTeX/Word). If LaTeX is not installed, render HTML only.

### Reproducibility Notes
- The analysis purposefully does not incorporate dividend distributions (~4%/yr) or periodic capital increases for Tadawul constituents, so Tadawul’s real-world outcome could be higher than shown.
- The scope is limited to the dataset window (Nov 1998–May 2023).

### Project Structure
- `README.md` — You are here
- `.gitignore` — Common R/OS ignores
- `LICENSE` — MIT License
- `analysis/` — Main analysis Rmd and generated HTML
  - `investment_growth_analysis.Rmd`
  - `analysis.html` (generated)
- `data/` — Source data
  - `tadawul_index.csv`
  - `gold_futures_index.csv`
- `scripts/` — Helper scripts
  - `render.R` — RMarkdown render script
- `docs/` — Reference documents (case study, presentation)

### How to publish on GitHub
After creating an empty repository on GitHub, run the commands below from this folder (replace the URL with your repo URL):
```bash
git init
git checkout -b main
git add -A
git commit -m "Initial commit: investment growth analysis"
git remote add origin https://github.com/<your-username>/<your-repo>.git
git push -u origin main
```

### License
This project is released under the MIT License (see `LICENSE`).


