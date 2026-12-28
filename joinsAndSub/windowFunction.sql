-- 1. Calculate the average price of book copies for each book
-- and retrieve books with an average price greater than 800.

WITH BOOK_STATS AS (
    SELECT BOOK_ID, AVG(PRICE) AS AVG_PRICE
    FROM BOOK_COPY
    GROUP BY BOOK_ID
)
SELECT *
FROM BOOK_STATS
WHERE AVG_PRICE > 800;


-- 2. Find books that have at least three copies.
-- Display the book title, total number of copies, and average price.

WITH BOOK_STATS AS (
    SELECT BOOK_ID, COUNT(COPY_ID) AS TOTAL_COPIES,
           AVG(PRICE) AS AVG_PRICE
    FROM BOOK_COPY
    GROUP BY BOOK_ID
),
COPY_NUMBERS AS (
    SELECT BOOK_ID, TOTAL_COPIES, AVG_PRICE
    FROM BOOK_STATS
    WHERE TOTAL_COPIES >= 3
)
SELECT B.BOOK_ID, B.TITLE, CN.TOTAL_COPIES, CN.AVG_PRICE
FROM COPY_NUMBERS CN
JOIN BOOK B ON CN.BOOK_ID = B.BOOK_ID
WHERE CN.TOTAL_COPIES >= 3;


-- 3. Calculate the average and total price of copies for each book
-- using Window Functions while keeping individual copy records.

SELECT BOOK_ID, COPY_ID, PRICE,
       AVG(PRICE) OVER (
           PARTITION BY BOOK_ID
       ) AS AVERAGE_PRICE,
       SUM(PRICE) OVER (
           PARTITION BY BOOK_ID
       ) AS TOTAL_PRICE
FROM BOOK_COPY;


-- 4. Calculate the running total price of copies for each book
-- ordered by COPY_ID, along with the average price of each book.

SELECT BOOK_ID, COPY_ID, PRICE,
       SUM(PRICE) OVER (
           PARTITION BY BOOK_ID
           ORDER BY COPY_ID
           ROWS BETWEEN UNBOUNDED PRECEDING
           AND CURRENT ROW
       ) AS TOTAL_PRICE,
       AVG(PRICE) OVER (
           PARTITION BY BOOK_ID
       ) AS AVERAGE_PRICE
FROM BOOK_COPY;