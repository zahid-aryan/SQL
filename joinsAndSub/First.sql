select title , b.book_id
from book b
where not  Exists
(
select 1
from book_Copy bc
where bc.book_id=b.book_Id);

select Title ,b.book_id, price 

from book b join book_Copy bc on b.book_id=bc.book_id;

select b.title, bc.copy_ID, b.book_id
from book b join book_Copy bc on b.book_Id = bc.book_Id;

select * from book;


select Book_id, AvgPrice
from(select book_id ,avg(price) as avgPrice 
from book_Copy 
group by book_id)
where avgPrice < 900;
EXPLAIN PLAN FOR
select B.BOOK_ID ,TITLE ,copy_Id , price
from book_copy BC JOIN BOOK B ON BC.BOOK_ID = B.BOOK_ID
where price in(
select price
from book_copy);
SELECT * FROM TABLE(DBMS_XPLAN.DISPLAY);


SELECT COPY_ID,title
FROM BOOK_COPY bc join book b on b.book_id= bc.book_Id
WHERE PRICE > (
SELECT AVG(PRICE)
FROM BOOK_cOPY);

select book_Id ,copy_id
from book_Copy
where price = (
select max(price)
from book_Copy
);

select book_id , copy_id,price
from book_Copy
where price in (
select price 
from book_Copy 
where price>500);

select title book_Id
from book b
where not exists
(
select 1
from book_Copy bc
where bc.book_id= b.book_id
);

select book_Id, copy_Id , price
from book_copy bc
where price >
(
select avg(price)
from book_Copy bc2
where bc2.book_id=bc.book_Id
);

select * from userr;

select avg(price)
from book_Copy;

select b.book_id ,title, bc.copy_id
from book b join book_copy bc on b.book_id=bc.book_id;

select b.book_Id, copy_id, price
from book b join book_copy bc on b.book_Id=bc.book_id
where price>500;

select Copy_id, price
from book_Copy 
where price > (
select avg(price)
from book_copy
);

select b.book_Id , copy_id,price
from book_copy bc join book b on bc.book_id=b.book_id
where price>(
select avg(price)
from book_copy);
desc book_copy;

select b.book_Id , copy_Id, price, bc.status
from book b join book_copy bc on b.book_id=bc.book_Id;


select book_id,avg(price)
from book_Copy
group by book_id
having avg(price)>1200;

select b.book_Id,copy_Id, price
from book b join book_Copy bc on b.book_Id=bc.book_Id
where price IN(
select price
from book_Copy
where price > 1000);

select book_id, title
from book b
where exists
(
  select 1
  from book_copy bc
  where bc.book_id=b.book_Id
);

select bc.book_Id,copy_id, price
from book b inner join book_copy bc on b.book_id=bc.book_id
where price > (
 select avg (price)
 from book_Copy
 where b.book_Id=bc.book_id
);

select b.book_Id, count(copy_Id) as "Total Number OF Copies",
sum(price) as "Total price OF Copies"
from book b join book_copy bc on b.book_id=bc.book_id
group by b.book_Id;



select book_id, avg(price)
from book_copy
group by book_id
having avg(price) > (
select avg (price) as avg_price
from book_Copy
);

select Book_id , title
from book b
where not Exists (
select copy_Id
from book_Copy bc
where bc.book_id=b.book_id
);

select book_id, copy_Id
from book_Copy
where book_id =3;

select b.book_id, copy_id
from book_copy bc join book b on bc.book_Id=b.book_Id
group by b.book_Id;

select b.book_Id , count(copy_id)as "Number of Copies", avg(price)as avg_price
from book b join book_Copy bc on b.book_id = bc.book_id
where exists (
 select count(copy_Id)
 from book_Copy
 group by book_Id
 having count(copy_id) >= 2 and price IN (800)
);

select book_Id ,count(copy_id)
from book_Copy
group by book_id
having count(copy_Id) >=2;

select book_id, avg(price)
from book_Copy
group by book_Id
having avg(price) > (
select avg(price) from book_copy);
select book_id 
from book_copy
where exists(
select book_id
from book_Copy
where price>=800);


select b.Book_Id, count(copy_Id) as NumberOFCopies, avg(price) as AVG_price
from book b join book_copy bc on b.book_id=bc.book_id
where (
select book_Id
from book_Copy 
group by book_Id
having count(copy_id) >=2
);

select book_Id,count(copy_id) as TotalCopies, avg(price)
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

select bc.book_Id, b.title,count(copy_id)as Total_Copy,
sum(price)as Total_Price, avg(price)as AVG_Price
from book b join book_Copy bc on b.book_Id=bc.book_Id
group by bc.book_Id, b.title
having count(copy_id) >=3 and sum(price) >4000 and 
avg(price) > (select avg(price) from book_Copy) and 
exists (select 1
from book_Copy bc2
where bc.book_Id=bc2.book_Id and price>1000);

select bc.book_Id,title,count(copy_id)as Total_copy,avg(price) as avrage_price
from book b join book_copy bc on b.book_Id=bc.book_Id
group by bc.book_Id , title;

select bc.book_id,title, count(copy_id)as TotalCopies
from book b join book_copy bc on b.book_Id=bc.book_Id
group by bc.book_id,title
having count(copy_Id) >=2 and exists(
select 1 
from book_copy bc2
where bc2.book_Id=bc.book_Id and price >1000
);
