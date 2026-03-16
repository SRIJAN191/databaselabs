Create database BankDB;
Use BankDB;
create table if not exists accounts(
	account_id int primary key,
    account_holder varchar(255),
    balance decimal(15,2) default 0.00
    );