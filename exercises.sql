select * from teachers;

table teachers;

select first_name, last_name, salary from teachers order by 3 asc;

select first_name,last_name, school, hire_date from teachers order by school, hire_date;

select school from teachers group by school;

select school, count(first_name) from teachers group by school;

select distinct school from teachers order by school;

select distinct school, salary from teachers order by school;

-- najmniej zarabiający nauczyciel / nauczyciele
select first_name, last_name, school, salary from teachers where salary = (select min( salary) from teachers);

-- najmniejsza pensja
select min(salary) from teachers;

-- najmniejsza pensja per szkola
select school, min(salary) from teachers group by school;

-- najwieksza pensja per szkola
select school, max(salary) as max_salary from teachers group by school;

-- najwieksza pensja per szkola
select school, min(salary) as min, max(salary) as max from teachers group by school;
-- * jak tu jeszcze wcisnąć różnicę pomiędzy max i min?

-- najwięsza pensja 
select max(salary) from teachers;

-- najwiecej zarabiający nauczyciel per school
-- ???
select first_name, last_name, school, hire_date, salary
from teachers 
where salary in (
    select max(salary) from teachers group by school
);

insert into teachers (first_name, last_name, school, hire_date, salary)
values ('Tomek', 'Galinski', 'F.D. Roosevelt HS', '2026-03-22', 43500);


-- najwiecej zarabiajacy nauczyciel per szkola



-- zwracana sekwencja wartości
select salary from teachers where school = 'Myers Middle School';

-- R4. Typy danych


CREATE TABLE char_data_types (
    char_column char(10),
    varchar_column varchar(10),
    text_column text
);

select * from char_data_types;

INSERT INTO char_data_types
VALUES
    ('abc', 'abc', 'abc'),
    ('defghi', 'defghi', 'defghi');

CREATE TABLE number_data_types (
    numeric_column numeric(20,5),
    real_column real,
    double_column double precision
);

select * from number_data_types;

INSERT INTO number_data_types
VALUES
    (.7, .7, .7),
    (2.13579, 2.13579, 2.13579),
    (2.1357987654, 2.1357987654, 2.1357987654);


SELECT
    numeric_column * 10000000 AS fixed,
    real_column * 10000000 AS floating
FROM number_data_types
WHERE numeric_column = .7;

CREATE TABLE date_time_types (
    timestamp_column timestamp with time zone,
    interval_column interval
);

INSERT INTO date_time_types
VALUES
    ('2022-12-31 01:00 EST','2 days'),
    ('2022-12-31 01:00 -8','1 month'),
    ('2022-12-31 01:00 Australia/Melbourne','1 century'),
    (now(),'1 week');


select * from date_time_types;

-- jaki jest ustawiony czas lokalny bazy danych?

select now();
select now() at time zone 'UTC';
select current_setting('timezone');
select extract(epoch from now());
select current_time;
show timezone;
--select current_setting();
select clock_timestamp();


SELECT
    timestamp_column,
    interval_column,
    timestamp_column - interval_column AS new_date
FROM date_time_types;


-- Listing 4-6: Three CAST() examples

SELECT timestamp_column, CAST(timestamp_column AS varchar(10))
FROM date_time_types;

SELECT numeric_column,
       CAST(numeric_column AS integer),
       CAST(numeric_column AS text)
FROM number_data_types;

SELECT CAST(char_column AS integer) FROM char_data_types;

SELECT timestamp_column::varchar(10)
FROM date_time_types;

