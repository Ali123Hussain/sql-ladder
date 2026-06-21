# The Basics

## Simple SELECTs
1) Query all the data in the `pets` table.
SELECT *
FROM pets
2) Query only the first 5 rows of the `pets` table.
SELECT *
FROM pets
LIMIT 5
3) Query only the names and ages of the pets in the `pets` table.
select name , age from pets ;
4) Query the pets in the `pets` table, sorted youngest to oldest.
select * from pets order by age ;
5) Query the pets in the `pets` table alphabetically.
select * from pets order by name ;
6) Query all the male pets in the `pets` table.
select * from pets where sex='M';
7) Query all the cats in the `pets` table.
select * from pets where species='cat';
8) Query all the pets in the `pets` table that are at least 5 years old.
select * from pets where age>=5;
9) Query all the male dogs in the `pets` table. Do not include the sex or species column, since you already know them.
select name,age from pets where species='dog' and sex='M';
10) Get all the names of the dogs in the `pets` table that are younger than 5 years old.
select name from pets where species='dog' and age<5;
11) Query all the pets in the `pets` table that are either male dogs or female cats.
select * from pets where (sex='M' and species='dog') or (sex='F' and species='cat');
12) Query the five oldest pets in the `pets` table.
select * from pets order by age DESC LIMIT 5;
13) Get the names and ages of all the female cats in the `pets` table sorted by age, descending.
select name , age from pets where sex='F' and species='cat' order by age DESC;
14) Get all pets from `pets` whose names start with P.
select * from pets where name like 'P%';
15) Select all employees from `employees_null` where the salary is missing.
SELECT* from employees_null where salary is null;
--16) Select all employees from `employees_null` where the salary is below $35,000 or missing.
select * from employees_null where salary < 35000 or salary is NULL;
--17) Select all employees from `employees_null` where the job title is missing. What do you see?
SELECT* from employees_null where job is null ;
18) Who is the newest employee in `employees`? The most senior?
SELECT * from employees order by startdate DESC LIMIT 1;
19) Select all employees from `employees` named Thomas.
select * from employees where firstname = 'Thomas';
20) Select all employees from `employees` named Thomas or Shannon.
select * from employees where firstname= 'Thomas' or firstname='Shannon';
21) Select all employees from `employees` named Robert, Lisa, or any name that begins with a J. In addition, only show employees who are _not_ in sales. This will be a little bit of a longer query.
SELECT * from employees where (firstname='Robert' or firstname='Lisa' or firstname like 'J%') and (job != 'Sales');
    * _Hint:_ There will only be 6 rows in the result.
## Column Operations
22) Query the top 5 rows of the `employees` table to get a glimpse of these new data.
select * from employees limit 5;
--23) Query the `employees` table, but convert their salaries to Euros.
select firstname,lastname,job, round(cast(salary as NUMERIC)/1.1,2) from employees
    * _Hint:_ 1 Euro = 1.1 USD.
    * _Hint2:_ If you think the output is ugly, try out the `ROUND()` function.
24) Repeat the previous problem, but rename the column `salary_eu`.
select firstname,lastname,job, round(cast(salary as NUMERIC)/1.1,2) as salary_eu from employees;


25) Query the `employees` table, but combine the `firstname` and `lastname` columns to be "Firstname, Lastname" format. Call this column `fullname`. For example, the first row should contain `Thompson, Christine` as `fullname`. Also, display the rounded `salary_eu` instead of `salary`.
SELECT 
  firstname || ', ' || lastname AS fullname,
  ROUND(CAST(salary AS NUMERIC) / 1.1, 2) AS salary_eu
FROM employees;
  * _Hint:_ The string concatenation operator is `||`

26) Query the `employees` table, but replace `startdate` with `startyear` using the `SUBSTR()` function. Also include `fullname` and `salary_eu`.
SELECT 
  firstname || ', ' || lastname AS fullname,
  SUBSTR(startdate, 1, 4) AS startyear,
  ROUND(CAST(salary AS NUMERIC) / 1.1, 2) AS salary_eu
FROM employees;

27) Repeat the above problem, but instead of using `SUBSTR()`, use `STRFTIME()`.
SELECT 
  firstname || ', ' || lastname AS fullname,
  STRFTIME('%Y', startdate) AS startyear,
  ROUND(CAST(salary AS NUMERIC) / 1.1, 2) AS salary_eu
FROM employees;
28) Query the `employees` table, replacing `firstname`/`lastname` with `fullname` and `startdate` with `startyear`. Print out the salary in USD again, except format it with a dollar sign, comma separators, and no decimal. For example, the first row should read `$123,696`. This column should still be named `salary`.
SELECT 
  firstname || ', ' || lastname AS fullname,
  SUBSTR(startdate, 1, 4) AS startyear,
  printf('$%,d', CAST(salary AS INTEGER)) AS salary
FROM employees;
    * _Hint:_ Check out SQLite's `printf` function.
    * _Hint2:_ The format string you'll need is `$%,.2d`. You should read more about such formatting strings as they're useful in Python, too!
تت
**Note:** For the next few problems, you'll probably want to use `CASE`/`WHEN` statements.

29) Last year, only salespeople were eligible for bonuses. Create a column `bonus` that is "Yes" if you're eligible for a bonus, otherwise "No"'
SELECT 
  firstname,
  lastname,
  job,
  CASE 
    WHEN job = 'Sales' THEN 'Yes'
    ELSE 'No'
  END AS bonus
FROM employees;
30) This year, only sales people with a salary of $100,000 or higher are eligible for bonuses. Create a `bonus` column like in the last problem for salespeople with salaries at least $100,000.
SELECT 
  firstname,
  lastname,
  job,
  CASE 
    WHEN job = 'Sales' AND salary >= 100000 THEN 'Yes'
    ELSE 'No'
  END AS bonus
FROM employees;
31) Next year, the bonus structure will be a little more complicated. You'll create a `target_comp` column which represents an employee's target total compensation after their bonus. Here is the company's bonus structure:
'
SELECT 
  firstname,
  lastname,
  job,
  printf('$%,d', salary) AS salary,

  printf(
    '$%,d',
    CASE 
      WHEN job = 'Sales' AND salary > 100000 THEN salary * 1.10
      WHEN job = 'Sales' AND salary <= 100000 THEN salary * 1.05
      WHEN job = 'Administration' THEN salary * 1.05
      ELSE salary
    END
  ) AS target_comp

FROM employees;
* Salespeople who make more than $100,000 will be eligible for a 10% bonus.
* Salespeople who make less than $100,000 will be eligible for a 5% bonus.
* Administrators will also be eligible for a 5% bonus.
* Anyone who does not meet any of the above descriptions is not eligible for a bonus.

Create this `target_comp` column, making sure to format _both_ the `salary` and `target_comp` columns nicely (ie, with dollar signs and comma separators).