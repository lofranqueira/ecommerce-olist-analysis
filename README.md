# Brazilian E-Commerce Data Analysis (Olist)

Portfolio project developed using **PostgreSQL, SQL, and Python**, based on the public Olist dataset to investigate sales, customer reviews, and logistics performance.

## Project Objective

Analyze Brazilian e-commerce data using SQL and Python to identify sales patterns, evaluate customer experience, and investigate logistics performance, transforming data into meaningful business insights.

## Tools and Technologies

- PostgreSQL 18
- pgAdmin
- SQL
- Python
- Pandas
- Matplotlib
- Google Colab

## Data Source

[Brazilian E-Commerce Public Dataset by Olist — Kaggle](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce)

The dataset contains information about orders, customers, order items, products, sellers, payments, reviews, geolocation, and category translations.

## Project Structure

```text
analise-ecommerce-olist/
├── sql/
│   └── 01_analises_olist.sql
├── .gitignore
├── README.md
├── analise_ecommerce_olist.ipynb
└── projeto_olist.sql
```

## Analyses Performed

### SQL Analysis

1. **Order Overview:** order volume by status, cancellations, and monthly trends.
2. **Financial Analysis:** product revenue, freight costs, revenue by category, and average order value.
3. **Customer Reviews:** average rating, rating distribution, and percentage of negative reviews.
4. **Logistics Performance:** delivery delays, average delivery time, and comparisons across Brazilian states.

### Python Analysis

1. Exploratory data analysis of the e-commerce dataset.
2. Monthly order trends.
3. Order distribution by status.
4. Analysis of canceled and unavailable orders.
5. Delivery performance evaluation.
6. Comparison of delivery delays across Brazilian states.
7. Investigation of the relationship between delivery delays and customer reviews.

**Project Files:**

- SQL queries: `sql/01_analises_olist.sql`
- Python notebook: `analise_ecommerce_olist.ipynb`

## Key Findings

Results obtained during dataset exploration:

- 99,441 orders in the orders table.
- 96,478 orders with `delivered` status.
- 625 canceled orders, approximately **0.63%** of total orders.
- Product revenue: **R$ 13,591,643.70**.
- Total freight costs: **R$ 2,251,909.54**.
- Product revenue plus freight: **R$ 15,843,553.24**.
- Average product value per order, considering orders with items: **R$ 137.75**.
- Average product value per delivered order: **R$ 137.04**.
- Average review score: **4.09 out of 5**.
- Reviews with scores of 1 or 2: **14.69%**.
- Among delivered orders with available delivery and estimated delivery dates, **8.11%** arrived after the estimated date.
- Among states with at least 500 delivered orders, Maranhão had the highest delay rate (**19.67%**), while Paraná had the lowest (**5.00%**).
- Among records associated with delayed deliveries, **54.03%** received negative reviews, compared to **9.23%** for orders delivered on time or early.

## Initial Insights

- Most orders were successfully delivered.
- Negative reviews account for a relevant share of customer feedback.
- Delayed orders had a considerably higher proportion of negative reviews than orders delivered on time or early.
- Average delivery time and delivery delay rate are not the same metric: the promised delivery date also determines whether an order is classified as delayed.
- Comparisons across states should consider order volume. Therefore, some analyses apply a minimum threshold of 500 orders.

## Methodological Considerations

- Revenue and average order value calculations use `price`, representing product prices. Freight costs were calculated separately.
- Some review metrics count reviews rather than unique orders.
- Delivery delay analysis considers only orders with `delivered` status and non-null delivery and estimated delivery dates.
- The relationship between delivery delays and negative reviews indicates an association, not necessarily causation.
- States with small sample sizes may have unstable percentages.
- Original CSV files should not be uploaded to the repository unless necessary; always check the dataset source's terms and license.

## How to Run the Project

### SQL Analysis

1. Download the CSV files from the source listed above.
2. Create a PostgreSQL database.
3. Import the Olist dataset tables.
4. Open `sql/01_analises_olist.sql` in pgAdmin.
5. Execute the query sections individually and review the results.

### Python Analysis

1. Open `analise_ecommerce_olist.ipynb` in Google Colab.
2. Upload the Olist dataset CSV files to the environment.
3. Make sure Pandas and Matplotlib are installed.
4. Run the notebook cells in the order presented.
5. Review the generated tables, analyses, and charts.

## Future Improvements

- Investigate seller and carrier performance, where data is available.
- Analyze delivery delays by product category.
- Develop an interactive Power BI dashboard.
- Expand the analysis of customer experience.

## Project Status

**Exploratory analyses using SQL and Python completed.** This portfolio project is available for review and remains open to further development, including deeper analysis and an interactive dashboard.
