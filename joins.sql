In SQL, both ON and WHERE can be used to filter data when performing JOINs, but they serve different purposes.

The most important difference is:
ON clause: Specifies the joining condition between two tables and can also filter rows while joining.
WHERE clause: Filters the final result after the JOIN operation.

INNER JOIN:
SELECT
    e.emp_name,
    d.dept_name
FROM Employee e
INNER JOIN Department d
    ON e.dept_id = d.dept_id
    AND d.dept_name = 'IT';

SELECT
    e.emp_name,
    d.dept_name
FROM Employee e
INNER JOIN Department d
    ON e.dept_id = d.dept_id
WHERE d.dept_name = 'IT';

Both queries return same result because of inner join. 


LEFT JOIN:

SELECT
    e.emp_name,
    d.dept_name
FROM Employee e
LEFT JOIN Department d
    ON e.dept_id = d.dept_id
    AND d.dept_name = 'IT';

LEFT JOIN preserves all rows from the left table (Employee).
Only IT department records are allowed to match from right table.
Other department column values become NULL.

SELECT
    e.emp_name,
    d.dept_name
FROM Employee e
LEFT JOIN Department d
    ON e.dept_id = d.dept_id
WHERE d.dept_name = 'IT';

it will work same as inner join, it will consider all the rows from left table but later it will apply filter on top of it which eventually show only IT records.

I want you to understand one simple concept: ON decides what to match. WHERE decides what to keep in the final result.

