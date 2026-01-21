

--(1) Write a query to retrieve last 5 those invoices record whose invoice total is equal to the sum of payment total & credit total.
-- answer the question no-1

select top 5 * from dbo.Invoices
where InvoiceTotal = CreditTotal + PaymentTotal
order by InvoiceID desc


 --2.Write a query to retrieve those invoices record whose date is later then 01/01/2016
 -- or invoice total is more than 500 and invoice total must be greater than sum of payment total and credit total.
 -- answer the question no-2

 select * from dbo.Invoices where  (InvoiceDate > '2016-01-01') or (InvoiceTotal > 500 
 and InvoiceTotal > PaymentTotal + CreditTotal)


   --3.Write a query to retrieve those invoices whose vendor states are all except ‘CA’, ‘NV’, ‘OR’
 --and invoice dates are later than 01/01/2016.
  -- answer the question no-3


  select i.* , v.VendorState from dbo.Invoices i inner join dbo.Vendors v
  on i.VendorID = v.VendorID
  where v.VendorState  not in ('CA', 'NV', 'OR') and i.InvoiceDate> '2012-01-01'


  -- 4.    Write a query to retrieve invoices from 01/05/2016 to 31/05/2016.
   -- answer the question no-4

   select * from dbo.Invoices where InvoiceDate between '2016-05-01' and '2016-05-31'


   --5.    Write a query to retrieve vendors whose vendor city starts with ‘SAN’.
      -- answer the question no-5

	  select VendorCity , * from dbo.Vendors where VendorCity like 'SAN%'


  --6.   Write a query to retrieve vendors whose contact name has one of the following characters: a, e, i, o, u.
  -- answer the question no-6

  select VendorContactFName + VendorContactLName as venCon from dbo.Vendors
  where VendorContactFName+VendorContactLName like '%[aeiou]%'



  --7.  Write a query to find all vendors whose first letter of state starts with N and the next letter is one of A through J.
  -- answer the question no-7
  select VendorState from dbo.Vendors where VendorState like 'N[A-J]%'


 -- 8.  Write a query to find all vendors whose first letter of state starts with N and the next letter is not in K through Y.
 -- answer the question no-8

 select VendorState from dbo.Vendors where VendorState like 'N[^K-Y]%'



   --9.  Write a query to retrieve 11 through 20 records of vendors.
   -- answer the question no-9

   select * from dbo.Vendors order by VendorID asc offset 10 rows fetch next 10 rows only

--10. Write a group query to retrieve invoices those average of invoice total is more than 2000.
-- answer the question no-10

select InvoiceNumber , avg(InvoiceTotal) avgInvTotal from dbo.Invoices
group by InvoiceNumber
having avg(InvoiceTotal) > 2000


--11.   Give an example of CUBE operator.
-- answer the question no-11

select v.VendorID, i.InvoiceNumber, sum(i.InvoiceTotal) InvTot from dbo.Vendors v
join dbo.Invoices i
on
v.VendorID = i.VendorID
group by cube(v.VendorID , i.InvoiceNumber)


--12.   Give an example of ROLLUP operator.
-- answer the question no-12

select v.VendorID, i.InvoiceNumber, sum(i.InvoiceTotal) InvTot from dbo.Vendors v
join dbo.Invoices i
on
v.VendorID = i.VendorID
group by rollup(v.VendorID , i.InvoiceNumber)



--13.   Give an example of GROUPING SETS operator.
-- answer the question no-13

select v.VendorID, i.InvoiceNumber, sum(i.InvoiceTotal) InvTot from dbo.Vendors v
join dbo.Invoices i
on
v.VendorID = i.VendorID
group by grouping sets(v.VendorID , i.InvoiceNumber , (v.VendorID , i.InvoiceNumber),())

--14.   Give an example of OVER clause.
-- answer the question no-14

select invoiceDate , sum(invoicetotal)
over (partition by invoiceDate order by invoiceID asc ) InvTotal from dbo.Invoices

go
--select InvoiceDate, invoiceNumber , 
--sum(InvoiceTotal) over(partition by invoicedate order by invoiceNumber asc) InvTotal
--from dbo.Invoices i
--group by InvoiceDate , InvoiceNumber , InvoiceTotal
go


--15.   Write a subquery to retrieve vendors who have invoices.
-- answer the question no-15

select * from dbo.Vendors where VendorID in ( select VendorID from dbo.Invoices)


--16.   Give an example of ANY keyword.
-- answer the question no-16

select * from dbo.Invoices where InvoiceID > any ( select top 2 InvoiceID from dbo.Invoices)



--17.   Give an example of ALL keyword.
-- answer the question no-17

select * from dbo.Invoices where InvoiceID > all ( select top 2 InvoiceID from dbo.Invoices)

--18.   Give an example of SOME keyword.
-- answer the question no-18

select * from dbo.Invoices where InvoiceID > some ( select top 2 InvoiceID from dbo.Invoices)

--19.   Give an example of correlated subquery.
-- answer the question no-19

 select * from (select * from dbo.Vendors) v where exists (
 select * from dbo.Invoices i where i.VendorID = v.VendorID)


--20.   Give an example of EXISTS operator.
-- answer the question no-20

 select * from (select * from dbo.Vendors) v where exists (
 select * from dbo.Invoices i where i.VendorID = v.VendorID)


-- 21.   Give an example on CTE.(imporatant)
-- answer the question no-21

with Inv as(
select * from dbo.Invoices),
Ven as (select * from Vendors)
select Ven.VendorName , Inv.InvoiceTotal from Inv inner join Ven on
Inv.VendorID = Ven.VendorID;

--simple exe cte
with mycte as (select * from Vendors) select * from mycte


--22.   Insert a vendor record.
-- answer the question no-22

INSERT INTO [dbo].[Vendors]
           ([VendorName]
           ,[VendorAddress1]
           ,[VendorAddress2]
           ,[VendorCity]
           ,[VendorState]
           ,[VendorZipCode]
           ,[VendorPhone]
           ,[VendorContactLName]
           ,[VendorContactFName]
           ,[DefaultTermsID]
           ,[DefaultAccountNo])
     VALUES
           ('jahangir'
           ,'west pathopath'
           ,'west parthopaht 2'
           ,'Dhaka'
           ,'DH'
           ,'1212'
           ,'0187444444'
           ,'VenodrInvefirstName'
           ,'VenodrInvefirstName'
           ,1
           ,100)


--23.   Delete a vendor record.
-- answer the question no-23

delete from dbo.Vendors where VendorID = 125

--24.   Write a code to merge two rows.(important)
-- answer the question no-24
go
  merge dbo.InvoiceArchive ia  -- target table
		   using dbo.Invoices i -- source table
		   on ia.InvoiceId = i.InvoiceId
		   when matched and i.paymentdate is not null
		   then
		   update set 
		   ia.invoicetotal = i.invoicetotal ,
		   ia.paymenttotal = i.paymenttotal ,
		   ia.credittotal = i.credittotal
		   when not matched 
		   then 
		    insert(InvoiceId, VendorID   ,InvoiceNumber     ,InvoiceDate      ,InvoiceTotal     ,PaymentTotal  ,PaymentDate
           ,CreditTotal
           ,TermsID
           ,InvoiceDueDate)
     VALUES
           ( i.InvoiceId,i.VendorID, 
           i.InvoiceNumber,
           i.InvoiceDate,      i.InvoiceTotal,     i.PaymentTotal,    i.PaymentDate,     i.CreditTotal, 
           i.TermsID, 
           i.InvoiceDueDate);



--25.   CASE function (important)
-- answer the question no-25

	select TermsID , TermsDescription, TermsDueDays ,  

	(case TermsID When 1 then 'one' when  2 then  'Two' when 3 then'Three'
	else 'more than three' end)SimpleCase,   -- simple case
	(case When TermsID = 1 then 'one' when TermsID = 2 then  'Two' when TermsID = 3 then 'Three'
	else 'more than three' end)SearchCase    --Search case
	from dbo.Terms



	--26.   IIF and CHOOSE functions
	-- answer the question no-26

	select IIF( TermsDueDays > 20 , 'greater than 20' , 'greater than 20')MyIFF , * from dbo.Terms
and
	select CHOOSE(3,'a','b','c')




	--27.   COALESCE and ISNULL functions
	-- answer the question no-27

	select coalesce(1, null , null , 10 , null , 20)

	select coalesce(paymentDate , null , null , '2025-12-12' )  from dbo.Invoices

	select ISNULL(PaymentDate , '2025-12-12') from dbo.Invoices

	--28.   GROUPING function
	-- answer the question no-28


	select (case when GROUPING (i.VendorID) = 1 then  '5000' else i.VendorID end)VendorId,
	(case when GROUPING(i.InvoiceDate) = 1 then '2025-12-12' else i.invoiceDate end)InvoiceDate,
	sum(i.InvoiceTotal) InvTot
	from dbo.Invoices i
	join dbo.Vendors v
	on i.VendorID = v.VendorID
	group by rollup(i.VendorID , i.InvoiceDate , i.InvoiceTotal)



	--29.   Ranking functions (ROW_NUMBER, RANK, DENSE_RANK, NTILE)
	-- answer the question no-29

	select ROW_NUMBER() over (partition by vendorId order by invoiceId asc) as row_id , VendorID from dbo.Invoices
	select Rank() over (partition by vendorId order by invoiceId asc) as row_id , VendorID from dbo.Invoices
	select Dense_Rank() over (partition by vendorId order by invoiceId asc) as row_id , VendorID from dbo.Invoices
	select NTILE(5) over (order by invoiceId asc) as row_id , VendorID from dbo.Invoices



	--30.   Analytic functions (FIRST_VALUE, LAST_VALUE, LEAD, LAG, PERCENT_RANK, CUME_DIST, PERCENTILE_CONT, PERCENTILE_DISC
	-- answer the question no-30

	select * from dbo.SalesRep

	select  s.SalesYear , s.SalesTotal  ,  sr.* , FIRST_VALUE(sr.RepFirstName + '' + sr.RepLastName)
 over ( partition by s.SalesYear   order by s.salesTotal desc ) HeightPerson ,

 Last_VALUE(sr.RepFirstName + '' + sr.RepLastName)
 over ( partition by s.SalesYear   order by s.salesTotal desc
 
  range between unbounded preceding and unbounded following
 ) LowesPerson
 from dbo.SalesReps sr 
 join dbo.Sales s
 on sr.RepID = s.RepID





