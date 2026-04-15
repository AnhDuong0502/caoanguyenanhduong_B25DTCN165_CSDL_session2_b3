use customer_oders;
create table customer(
	customerId INT primary KEY AUTO_INCREMENT,
    fullName varchar(50) not null,
    email  varchar(50) unique,
    phone varchar(20) not null,
    createAT datetime default(current_timestamp())
);
create table oders(
    odersID int primary key AUTO_INCREMENT,
    oderDate datetime default(current_timestamp()),
    totalAmount decimal(10,2) not null check( totalAmount>=0),
    customerId int  not null,
   FOREIGN KEY (customerId) REFERENCES customer(customerId)
);
