create database b5_ss2;
use b5_ss2;

create table customers (
	id_customer char(12) primary key,
    name_customer varchar(20) not null,
    age_customer int check(age_customer >= 18),
    email_customer varchar(30) unique not null,
    phone_customer char(10) not null unique
);

create table wallets (
	id_wallet varchar(30) primary key,
    id_customer char(12),
    foreign key (id_customer) references customers (id_customer),
    id_transaction varchar(20) unique not null,
    wallet_balance decimal(20, 5) not null
);

create table transactions (
	id_transaction varchar(20) primary key,
    foreign key (id_transaction) references wallets (id_transaction),
    kindOfTrading varchar(50) not null,
	amountOfCash decimal(18,2) not null check(amountOfCash >= 0),
	dateOfTrade datetime default(current_timestamp()) not null,
	statusOfTrade varchar(50) not null
);