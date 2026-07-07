# Any Company Global - Database Normalization

This project contains the normalization of the `sales_not_normalized` table from the Any Company Global exercise. The database was created with SQLite in DBeaver.

## Exercise Goal

The original table stored sales, countries, continents, cities, food categories and food subcategories in one non-normalized table. The goal was to split that data into related tables using primary keys and foreign keys.

## Normalized Model

The table `sales_not_normalized` was normalized into:

- `continents`
- `countries`
- `cities`
- `food_categories`
- `food_subcategories`
- `sales`

Main relationships:

- One continent has many countries.
- One country has many cities.
- One city can have many sales.
- One food category has many food subcategories.
- One food subcategory can appear in many sales.

## Diagrams

### Chen ER Diagram

![Chen ER Diagram](assets/chen-diagram.png)

### DBeaver Database Diagram

![DBeaver ER Diagram](assets/dbeaver_er_diagram.png)

## Final Query

Query to get the country where the sale with ID 3 was made:

```sql
SELECT co.country_name
FROM sales sa
JOIN cities ci ON sa.city_id = ci.city_id
JOIN countries co ON ci.country_id = co.country_id
WHERE sa.sale_id = 3;
```

Expected output:

```text
Canada
```

![Canada query result](assets/query_result_canada.png)

## SQL Script

The complete SQL script is available here:

[scripts/final_script.sql](scripts/final_script.sql)
