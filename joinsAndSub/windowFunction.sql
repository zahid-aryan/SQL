WITH BOOK_STATS AS (
    SELECT BOOK_ID, AVG(PRICE) AS AVG_PRICE
    FROM BOOK_COPY
)
SELECT *
FROM BOOK_STATS
WHERE AVG_PRICE > 800;

with Book_stats as (
select book_id, count(copy_id) as Total_Copies , avg(price) as AVg_Price
from book_Copy
group by book_id),
COPY_numbers as(
select Book_id, Total_Copies , AVg_Price
from book_stats
where Total_Copies >=3)
select b.book_Id, b.Title,  cn.Total_Copies, cn.AVg_Price
from COPY_numbers cn join book b on cn.book_id=b.book_Id 
where cn.total_Copies >=3;


SELECT BOOK_ID , COPY_ID, PRICE,
AVG(PRICE) OVER(
PARTITION BY BOOK_ID

) AS AVRAGE_PRICE
,SUM(PRICE) OVER(
PARTITION BY BOOK_ID
) AS TOTAL_PRICE
FROM BOOK_COPY;

SELECT BOOK_ID,COPY_ID, PRICE,
SUM(PRICE) OVER (
PARTITION BY BOOK_ID
ORDER BY COPY_ID
ROWS BETWEEN UNBOUNDED PRECEDING
AND CURRENT ROW
)AS TOTAL_PRICE,
AVG(PRICE) OVER(
PARTITION BY BOOK_ID)AS AVRAGE_PRICE
FROM BOOK_COPY;