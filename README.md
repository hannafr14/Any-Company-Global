# Any Company Global - Database Normalization

This project contains the normalization of the `sales_not_normalized` table from the Any Company Global exercise. The database was created with SQLite and DBeaver.

## Exercise Goal

The original table stored sales, countries, continents, cities, food categories and food subcategories in one non-normalized table. The goal was to split this data into related tables using primary keys, foreign keys and intermediate tables.

## Normalized Model

The table `sales_not_normalized` was normalized into the following tables:

- `continents`
- `countries`
- `cities`
- `food_categories`
- `food_subcategories`
- `sales`
- `sales_cities`
- `sales_food_subcategories`

## Main Relationships

- One continent has many countries.
- One country has many cities.
- One food category has many food subcategories.
- Sales are connected to cities through the intermediate table `sales_cities`.
- Sales are connected to food subcategories through the intermediate table `sales_food_subcategories`.

## Diagrams

### Chen ER Diagram

![Chen ER Diagram](assets/chen-diagram.png)

### DBeaver ER Diagram

![DBeaver ER Diagram](assets/dbeaver_er_diagram.png)

## SQL Script

The complete SQL script is available here:

[scripts/final_script.sql](scripts/final_script.sql)

## Final Query

Query to get the country where the sale with ID 3 was made:

```sql
SELECT co.country_name
FROM sales sa
JOIN sales_cities sc ON sa.sale_id = sc.sale_id
JOIN cities ci ON sc.city_id = ci.city_id
JOIN countries co ON ci.country_code = co.country_code
WHERE sa.sale_id = 3;
```

Expected output:

```text
Canada
```

![Canada query result](assets/query_result_canada.png)