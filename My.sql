create database gerencia_vendass;
use gerencia_vendass;

create table produto(
	produto_id integer primary key auto_increment,
    nome varchar(50),
    preco decimal(10,2),
    estoque integer 
);
create table venda(
	venda_id integer primary key auto_increment,
    produto_id integer,
    quantidade integer,
    data_venda date,
    foreign key (produto_id) references produto (produto_id)
);
#comandos do tipo DML
insert into produto (nome, preco, estoque)
values ('notebook Dell', 5000.00, 10);

select * from produto;

insert into produto(nome, preco, estoque)
values('Monitor Ultrapower 27" ', 3000.00, 15);

insert into produto(nome, preco, estoque)
values('mouse', 50.00, 20);

insert into produto(nome, preco, estoque)
values('carregador', 100.00, 25);

insert into produto(nome, preco, estoque)
values ('tela', 65.00, 41);

select * from produto;
describe venda;

insert into venda (produto_id, quantidade, data_venda)
values(2, 3, '2025-10-3');

insert into venda(produto_id, quantidade, data_venda)
values(5, 4, '2025-8-5');

insert into venda(produto_id, quantidade, data_venda)
values(4,2,'2025-6-8');

update produto 
set preco = 4900.00
where produto_id = 2;

select * from produto;

select * from venda;
update venda
set quantidade = 4
where venda_id = 3;
 
delete from produto
where produto_id = 1; 

select nome, preco from produto;
select * from venda;


 
