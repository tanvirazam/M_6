
SELECT salary
FROM employee
ORDER BY salary ASC
LIMIT 3 OFFSET 1;


SELECT MIN(salary)
FROM employee
WHERE salary > (SELECT MIN(salary) FROM employee);

SELECT
    OPEN_BRANCH_ID,
    AVG(PENDING_BALANCE) AS average_pending_balance
FROM
    account
WHERE
    STATUS = 'ACTIVE' AND PENDING_BALANCE < 4300
GROUP BY
    OPEN_BRANCH_ID;

SELECT
    EMP_ID,
    FIRST_NAME,
    LAST_NAME,
    salary
FROM
    employee
ORDER BY
    EMP_ID
LIMIT 5 OFFSET 0;


SELECT
    EMP_ID,
    FIRST_NAME,
    LAST_NAME,
    salary
FROM
    employee
ORDER BY
    EMP_ID
LIMIT 5 OFFSET 5;

SELECT COUNT(DISTINCT OPEN_BRANCH_ID) AS total_branches
FROM account;
