# SQL Aggregations

Group a World-style dataset by country, region and continent. The exercises cover COUNT, SUM, AVG, extrema, HAVING and a tie-aware ranking query.

## Run the exercises

Run [sample_data.sql](sample_data.sql), followed by [Aggregation in SQL.sql](Aggregation%20in%20SQL.sql) in a fresh SQLite 3.39+ database or a fresh MySQL 8 schema. The examples use synthetic data. Start with a fresh database to repeat the exercise.

## Check your results

- Estara has zero cities and is still present in the country count.
- Eastern Asia totals 230 million people.
- Asia has two distinct official languages. Noran is counted once across countries.
- The 30-country filter returns no rows on this deliberately small dataset.
- Lumen has the highest average city population at 350,000.

## Files

- [Aggregation in SQL.sql](Aggregation%20in%20SQL.sql) contains the worked queries.
- [sample_data.sql](sample_data.sql) creates the small synthetic dataset used in the examples.

A matching assignment is also available in [Aggregations](https://github.com/NavigatorJagdish/Aggregations).
