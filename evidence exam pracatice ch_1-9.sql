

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

--select InvoiceDate, invoiceNumber , 
--sum(InvoiceTotal) over(partition by invoicedate order by invoiceNumber asc) InvTotal
--from dbo.Invoices i
--group by InvoiceDate , InvoiceNumber , InvoiceTotal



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