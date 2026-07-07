PRAGMA foreign_keys = ON;

DROP TABLE IF EXISTS sales;
DROP TABLE IF EXISTS food_subcategories;
DROP TABLE IF EXISTS food_categories;
DROP TABLE IF EXISTS cities;
DROP TABLE IF EXISTS countries;
DROP TABLE IF EXISTS continents;
DROP TABLE IF EXISTS sales_not_normalized;

CREATE TABLE sales_not_normalized (
    food_category VARCHAR(100),
    food_subcategory VARCHAR(100),
    country VARCHAR(50),
    country_code CHAR(10),
    continent VARCHAR(50),
    city VARCHAR(50),
    unit_sales BIGINT,
    date DATE
);

INSERT INTO sales_not_normalized (date, food_category, food_subcategory, country, country_code, continent, city, unit_sales) VALUES
('2021-10-06', 'Beverages', 'Carbonated non-alcoholic', 'Belgium', 'BEL', 'Europe', 'Brussels', 1966983),
('2021-10-13', 'Dairy', 'Low-fat milk', 'Brazil', 'BRA', 'South America', 'Rio de Janeiro', 652432000),
('2021-11-10', 'Meats, eggs, and nuts', 'Nuts and seeds raw', 'Canada', 'CAN', 'North America', 'Vancouver', 354097000),
('2021-11-24', 'Fruits', 'Fruit juice', 'Germany', 'DEU', 'Europe', 'Berlin', 132004000),
('2021-12-07', 'Commercially prepared items', 'Packaged nuts', 'Denmark', 'DNK', 'Europe', 'Copenhagen', 80125000),
('2021-12-15', 'Fruits', 'Canned fruit juice', 'France', 'FRA', 'Europe', 'Paris', 754945000),
('2021-12-22', 'Commercially prepared items', 'Not sweet canned (soups, sauces, and more)', 'Ireland', 'IRL', 'Europe', 'Dublin', 18188900),
('2022-01-07', 'Commercially prepared items', 'Sweet ready-to-eat (bakery items)', 'United States', 'USA', 'North America', 'New York', 245399000),
('2022-01-15', 'Commercially prepared items', 'Not sweet packaged, snacks', 'Uruguay', 'URY', 'South America', 'Montevideo', 20220000),
('2022-01-22', 'Commercially prepared items', 'Sweet frozen (ice cream, frozen desserts)', 'Samoa', 'WSM', 'Oceania', 'Apia', 200400);

CREATE TABLE continents (
    continent_id INTEGER PRIMARY KEY AUTOINCREMENT,
    continent_name VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE countries (
    country_id INTEGER PRIMARY KEY AUTOINCREMENT,
    country_name VARCHAR(50) NOT NULL UNIQUE,
    country_code CHAR(10) NOT NULL UNIQUE,
    continent_id INTEGER NOT NULL,
    FOREIGN KEY (continent_id) REFERENCES continents(continent_id)
);

CREATE TABLE cities (
    city_id INTEGER PRIMARY KEY AUTOINCREMENT,
    city_name VARCHAR(50) NOT NULL,
    country_id INTEGER NOT NULL,
    FOREIGN KEY (country_id) REFERENCES countries(country_id),
    UNIQUE (city_name, country_id)
);

CREATE TABLE food_categories (
    food_category_id INTEGER PRIMARY KEY AUTOINCREMENT,
    food_category_name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE food_subcategories (
    food_subcategory_id INTEGER PRIMARY KEY AUTOINCREMENT,
    food_subcategory_name VARCHAR(100) NOT NULL,
    food_category_id INTEGER NOT NULL,
    FOREIGN KEY (food_category_id) REFERENCES food_categories(food_category_id),
    UNIQUE (food_subcategory_name, food_category_id)
);

CREATE TABLE sales (
    sale_id INTEGER PRIMARY KEY AUTOINCREMENT,
    sale_date DATE NOT NULL,
    food_subcategory_id INTEGER NOT NULL,
    city_id INTEGER NOT NULL,
    unit_sales BIGINT NOT NULL,
    FOREIGN KEY (food_subcategory_id) REFERENCES food_subcategories(food_subcategory_id),
    FOREIGN KEY (city_id) REFERENCES cities(city_id)
);

INSERT INTO continents (continent_name)
SELECT DISTINCT continent
FROM sales_not_normalized;

INSERT INTO food_categories (food_category_name)
SELECT DISTINCT food_category
FROM sales_not_normalized;

INSERT INTO countries (country_name, country_code, continent_id)
SELECT DISTINCT
    s.country,
    s.country_code,
    c.continent_id
FROM sales_not_normalized s
JOIN continents c ON s.continent = c.continent_name;

INSERT INTO cities (city_name, country_id)
SELECT DISTINCT
    s.city,
    c.country_id
FROM sales_not_normalized s
JOIN countries c ON s.country = c.country_name;

INSERT INTO food_subcategories (food_subcategory_name, food_category_id)
SELECT DISTINCT
    s.food_subcategory,
    fc.food_category_id
FROM sales_not_normalized s
JOIN food_categories fc ON s.food_category = fc.food_category_name;

INSERT INTO sales (sale_date, food_subcategory_id, city_id, unit_sales)
SELECT
    s.date,
    fs.food_subcategory_id,
    ci.city_id,
    s.unit_sales
FROM sales_not_normalized s
JOIN food_categories fc ON s.food_category = fc.food_category_name
JOIN food_subcategories fs 
    ON s.food_subcategory = fs.food_subcategory_name
    AND fs.food_category_id = fc.food_category_id
JOIN countries co ON s.country = co.country_name
JOIN cities ci 
    ON s.city = ci.city_name
    AND ci.country_id = co.country_id;

SELECT co.country_name
FROM sales sa
JOIN cities ci ON sa.city_id = ci.city_id
JOIN countries co ON ci.country_id = co.country_id
WHERE sa.sale_id = 3;
