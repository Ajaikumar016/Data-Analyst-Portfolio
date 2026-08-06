# 📈 Data Analytics Portfolio

A collection of data analysis projects demonstrating skills in **SQL, Excel, Python (Pandas, EDA, sentiment analysis), and Power BI dashboard development**, built to showcase an end-to-end analytics workflow: data collection → cleaning → analysis → visualization → insight generation.

## Projects

| # | Project | Domain | Tools | Highlights |
|---|---------|--------|-------|------------|
| 1 | [Retail Sales Analytics Dashboard](./retail-sales-analytics-dashboard) | Retail | SQL, Excel, Power BI | Revenue/profit trends, seasonal patterns, regional & product performance |
| 2 | [Customer Feedback Analysis](./customer-feedback-analysis) | Customer Experience | Excel, Python, Power BI | Sentiment analysis, complaint categorization, CSAT monitoring |
| 3 | [Inventory Optimization Analysis](./inventory-optimization-analysis) | Supply Chain | SQL, Excel, Power BI | Slow-moving stock, stock-out risk, reorder-level optimization |
| 4 | [Healthcare Appointment Data Analysis](./healthcare-appointment-analysis) | Healthcare (Business Analysis Simulation) | Excel, SQL, Python, Power BI | No-show patterns, wait times, scheduling efficiency |

## Repository Structure
```
portfolio/
├── retail-sales-analytics-dashboard/
│   ├── data/           # Sample dataset(s)
│   ├── sql/             # SQL analysis scripts
│   ├── python/           # EDA / cleaning scripts
│   ├── powerbi/            # Dashboard build notes
│   └── README.md
├── customer-feedback-analysis/
│   ├── data/
│   ├── python/
│   ├── powerbi/
│   └── README.md
├── inventory-optimization-analysis/
│   ├── data/
│   ├── sql/
│   ├── python/
│   ├── powerbi/
│   └── README.md
├── healthcare-appointment-analysis/
│   ├── data/
│   ├── sql/
│   ├── python/
│   ├── powerbi/
│   └── README.md
├── requirements.txt
└── README.md   (this file)
```

## How to Use This Repo
1. Clone the repository:
   ```bash
   git clone https://github.com/<your-username>/<your-repo-name>.git
   cd <your-repo-name>
   ```
2. Install Python dependencies:
   ```bash
   pip install -r requirements.txt
   ```
3. Navigate into any project folder and run its Python script (see each project's README for exact steps).
4. Open the relevant CSV in Power BI Desktop and use the `powerbi/dashboard_notes.md` file in each project to rebuild the dashboard visuals and DAX measures.

## Note on the Datasets
Every dataset in this repo (`data/*.csv`) is **synthetically generated** with Python (`numpy`/`pandas`) to realistically mimic the structure, scale, and patterns of real business data — since original company data can't be shared publicly. This lets you:
- Run every script end-to-end and reproduce the exact charts/insights described in each README.
- Swap in your own real dataset later (matching the same column structure) without changing the code.

When discussing these projects in an interview, it's worth being transparent that the datasets are self-generated for portfolio/demonstration purposes (a common and accepted practice), while the analysis methodology, SQL logic, and dashboard design reflect real-world techniques.

## Skills Demonstrated
- Data cleaning & pre-processing (Excel, Python, SQL)
- Exploratory data analysis (EDA) and statistical summarization
- SQL querying: aggregation, window functions, CTEs, joins
- Sentiment analysis on text feedback
- KPI definition and DAX measure development
- Power BI dashboard design and storytelling
- Translating analysis into actionable business recommendations

## Author
*(Add your name, LinkedIn, and portfolio/contact links here)*
