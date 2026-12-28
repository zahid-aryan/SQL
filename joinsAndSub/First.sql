-- Find books that do not have any copies using NOT EXISTS.
select title , b.book_id
from book b
where not  Exists
(
select 1
from book_Copy bc
where bc.book_id=b.book_Id);


-- Retrieve book titles, IDs, and copy prices using INNER JOIN.
select Title ,b.book_id, price 

from book b join book_Copy bc on b.book_id=bc.book_id;


-- Display book titles, copy IDs, and book IDs using JOIN.
select b.title, bc.copy_ID, b.book_id
from book b join book_Copy bc on b.book_Id = bc.book_Id;


-- Retrieve all records from the BOOK table.
select * from book;


-- Find books whose average copy price is less than 900.
select Book_id, AvgPrice
from(select book_id ,avg(price) as avgPrice 
from book_Copy 
group by book_id)
where avgPrice < 900;


-- Analyze the execution plan of a JOIN query using EXPLAIN PLAN.
EXPLAIN PLAN FOR
select B.BOOK_ID ,TITLE ,copy_Id , price
from book_copy BC JOIN BOOK B ON BC.BOOK_ID = B.BOOK_ID
where price in(
select price
from book_copy);
SELECT * FROM TABLE(DBMS_XPLAN.DISPLAY);


-- Find book copies with prices greater than the overall average price.
SELECT COPY_ID,title
FROM BOOK_COPY bc join book b on b.book_id= bc.book_Id
WHERE PRICE > (
SELECT AVG(PRICE)
FROM BOOK_cOPY);


-- Find the book copy with the highest price.
select book_Id ,copy_id
from book_Copy
where price = (
select max(price)
from book_Copy
);


-- Retrieve book copies with prices greater than 500.
select book_id , copy_id,price
from book_Copy
where price in (
select price 
from book_Copy 
where price>500);


-- Find books that do not have any copies using NOT EXISTS.
select title book_Id
from book b
where not exists
(
select 1
from book_Copy bc
where bc.book_id= b.book_id
);


-- Find book copies whose prices are greater than the average price of their own book.
select book_Id, copy_Id , price
from book_copy bc
where price >
(
select avg(price)
from book_Copy bc2
where bc2.book_id=bc.book_Id
);


-- Retrieve all records from the USERR table.
select * from userr;


-- Calculate the overall average price of all book copies.
select avg(price)
from book_Copy;


-- Display book IDs, titles, and copy IDs using JOIN.
select b.book_id ,title, bc.copy_id
from book b join book_copy bc on b.book_id=bc.book_id;


-- Find book copies with prices greater than 500 using JOIN.
select b.book_Id, copy_id, price
from book b join book_copy bc on b.book_Id=bc.book_id
where price>500;


-- Find book copies whose prices are greater than the overall average price.
select Copy_id, price
from book_Copy 
where price > (
select avg(price)
from book_copy
);


-- Find book copies whose prices are greater than the overall average price.
select b.book_Id , copy_id,price
from book_copy bc join book b on bc.book_id=b.book_id
where price>(
select avg(price)
from book_copy);


-- Display the structure of the BOOK_COPY table.
desc book_copy;


-- Display book IDs, copy IDs, prices, and copy statuses using JOIN.
select b.book_Id , copy_Id, price, bc.status
from book b join book_copy bc on b.book_id=bc.book_Id;


-- Calculate the average price of each book and display books with an average price greater than 1200.
select book_id,avg(price)
from book_Copy
group by book_id
having avg(price)>1200;


-- Find book copies with prices greater than 1000 using the IN operator.
select b.book_Id,copy_Id, price
from book b join book_Copy bc on b.book_Id=bc.book_Id
where price IN(
select price
from book_Copy
where price > 1000);


-- Find books that have at least one copy using EXISTS.
select book_id, title
from book b
where exists
(
  select 1
  from book_copy bc
  where bc.book_id=b.book_Id
);


-- Find book copies whose prices are greater than the average price.
select bc.book_Id,copy_id, price
from book b inner join book_copy bc on b.book_id=bc.book_id
where price > (
 select avg (price)
 from book_Copy
 where b.book_Id=bc.book_id
);


-- Calculate the total number of copies and total copy prices for each book.
select b.book_Id, count(copy_Id) as "Total Number OF Copies",
sum(price) as "Total price OF Copies"
from book b join book_copy bc on b.book_id=bc.book_id
group by b.book_Id;


-- Find books whose average copy price is greater than the overall average price.
select book_id, avg(price)
from book_copy
group by book_id
having avg(price) > (
select avg (price) as avg_price
from book_Copy
);


-- Find books that do not have any copies using NOT EXISTS.
select Book_id , title
from book b
where not Exists (
select copy_Id
from book_Copy bc
where bc.book_id=b.book_id
);


-- Retrieve the book ID and copy ID for book number 3.
select book_id, copy_Id
from book_Copy
where book_id =3;


-- Retrieve book IDs and copy IDs using JOIN and GROUP BY.
select b.book_id, copy_id
from book_copy bc join book b on bc.book_Id=b.book_Id
group by b.book_Id;


-- Calculate the number of copies and average price for books that meet the specified conditions.
select b.book_Id , count(copy_id)as "Number of Copies", avg(price)as avg_price
from book b join book_Copy bc on b.book_id = bc.book_id
where exists (
 select count(copy_Id)
 from book_Copy
 group by book_Id
 having count(copy_id) >= 2 and price IN (800)
);


-- Find books that have at least two copies.
select book_Id ,count(copy_id)
from book_Copy
group by book_id
having count(copy_Id) >=2;


-- Find books whose average copy price is greater than the overall average price.
select book_id, avg(price)
from book_Copy
group by book_Id
having avg(price) > (
select avg(price) from book_copy);


-- Find book IDs that have at least one copy priced at 800 or higher.
select book_id 
from book_copy
where exists(
select book_id
from book_Copy
where price>=800);


-- Retrieve book statistics for books that have at least two copies.
select b.Book_Id, count(copy_Id) as NumberOFCopies, avg(price) as AVG_price
from book b join book_copy bc on b.book_id=bc.book_id
where (
select book_Id
from book_Copy 
group by book_Id
having count(copy_id) >=2
);


-- Find books with at least three copies, an average price above the overall average,
-- and at least two copies priced above 700.
select book_Id ,count(copy_id) as TotalCopies, avg(price)
as AVG_Price
from book_Copy bc1
group by book_id
having count(copy_id) >=3 and
avg(price) >(
select avg(price)
from book_Copy)
and exists(
select 1
from book_Copy bc2
where bc1.book_Id=bc2.book_Id and price>700
group by book_id
having count(copy_Id)>=2);


-- Calculate total copies, total price, and average price for books
-- with at least three copies, total price above 4000, and average price above the overall average.
-- Also check whether each book has a copy priced above 1000.
select bc.book_Id, b.title,count(copy_id)as Total_Copy,
sum(price)as Total_Price, avg(price)as AVG_Price
from book b join book_Copy bc on b.book_Id=bc.book_Id
group by bc.book_Id, b.title
having count(copy_id) >=3 and sum(price) >4000 and 
avg(price) > (select avg(price) from book_Copy) and 
exists (select 1
from book_Copy bc2
where bc.book_Id=bc2.book_Id and price>1000);


-- Calculate the total number of copies and average price for each book.
select bc.book_Id,title,count(copy_id)as Total_copy,avg(price) as avrage_price
from book b join book_copy bc on b.book_Id=bc.book_Id
group by bc.book_Id , title;


-- Find books with at least two copies and at least one copy priced above 1000.
select bc.book_id,title, count(copy_id)as TotalCopies
from book b join book_copy bc on b.book_Id=bc.book_Id
group by bc.book_id,title
having count(copy_Id) >=2 and exists(
select 1 
from book_copy bc2
where bc2.book_Id=bc.book_Id and price >1000
);