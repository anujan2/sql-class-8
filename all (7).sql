create table salesman  (
salesman_id TEXT primary key,
name TEXT,
city TEXT,
comission TEXT
);
insert into salesman (salesman_id,name,city,comission)
values 

("5001","James Hoog","new york","0.15"),

("5002","Nail Knite","Paris","0.13"),

("5005","Pit Alex","London","0.11"),

("5006","Mc Lyon","Paris","0.14"),

("5007","Paul Adam","Rome","0.13"),

("5003","Lauson Hen","San Jose","0.12");
create table customer(
customer_id text,
cust_name text primary key,
city text,
grade text,
salesman_id text 
);
insert into customer(customer_id,cust_name,city,grade,salesman_id)
values 
("3002","nick rimando","new york","100","5001"),

("3007","brad davis","new york","200","5001"),

("3005","graham zusi","california","200","5002"),

("3008","julian green","london","300","5002"),

("3004","fabian johnson","paris","300","5006"),

("3009","geoff cameron","berlin","100","5003"),

("3003","jozy altidor","moscow","200","5007"),

("3001","brad guzan","london","","5005");
create table orders(
ord_no text primary key,
purch_amt text,
ord_data text,
customer_id text,
salesman_id text 
);
insert into orders(ord_no,purch_amt,ord_data,customer_id,salesman_id)
values
("70001","150.5","2012-10-05","3005","5002"),

("70009","270.65","2012-09-10","3001","5001"),

("70002","65.26","2012-10-05","3002","5003"),

("70004","110.5","2012-08-17","3009","5007"),

("70007","948.5","2012-09-10","3005","5005"),

("70005","2400.6","2012-07-27","3007","5006");
-- select customer.cust_name ,salesman.name ,salesman.city
-- from customer
-- join salesman on customer.city=salesman.city;
select customer.cust_name, salesman.name 
from customer
join salesman on customer.salesman_id=salesman.salesman_id;

