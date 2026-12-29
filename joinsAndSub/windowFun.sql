select Book_id,copy_id, price,
row_number() over(
partition by book_id
order by price desc
)as  RN,
rank() over (
partition by book_id
order by price DESC)as Rank,
dense_rank() over (
partition by Price
order by book_Id DESC
) as Dense_rank
from book_Copy;
-- Window Function with CTE 
with Copy_ranking as(
select BOOK_ID,COPY_ID,PRICE,
ROW_NUMBER() over (
PARTITION BY BOOK_ID
ORDER BY PRICE DESC)AS RN
FROM BOOK_COPY)
SELECT CR.BOOK_ID,B.TITLE,COPY_ID,PRICE,RN
FROM COPY_RANKING CR JOIN BOOK B ON B.BOOK_iD=CR.BOOK_ID
WHERE RN<=3;

WITH COPY_RANKING AS (
SELECT BOOK_ID,COPY_ID , PRICE,
AVG(PRICE) OVER (
PARTITION BY BOOK_ID
)AS PR
FROM BOOK_cOPY)
SELECT CR.BOOK_ID,B.TITLE,PRICE,COPY_ID,PR
FROM COPY_RANKING CR JOIN BOOK B ON CR.BOOK_ID=B.BOOK_ID
WHERE PRICE > PR;

