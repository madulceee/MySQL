create database locacao;
use locacao;

create table cliente(
	codigoCliente integer primary key auto_increment,
    nome varchar(45),
    endereco varchar(45),
    bairro varchar(45),
    cidade varchar(45),
    uf varchar(2),
    telefone varchar(45)
);
insert into cliente(nome, endereco, bairro, cidade, uf, telefone)
values('Maria" ', 'Tenente Alcindo', 'Paulista', 'Itapetininga', 'SP', '(15)998745-5230');

insert into cliente(nome, endereco, bairro, cidade, uf, telefone)
values('Joao" ', 'Gaunabara Arruda', 'Jardim', 'Angatuba', 'RR', '(15)997725-5210');

insert into cliente(nome, endereco, bairro, cidade, uf, telefone)
values('Dulce" ', 'Joao Adolfo', 'Santoni', 'Tatui', 'RO', '(15)990231-7104');

insert into cliente(nome, endereco, bairro, cidade, uf, telefone)
values('Paulo', 'Maria Cerqueira da Silva', 'Sorocaba', 'Itapetininga', 'AM', '(15)994441-0205');

insert into cliente(nome, endereco, bairro, cidade, uf, telefone)
values('Mariana" ', 'Dino Albulquerque', 'Rio Branco', 'São Paulo', 'MG', '(15)99710-4743');

select * from cliente;

delete from cliente
where codigoCliente = 4; 

delete from cliente
where codigoCliente = 1; 

delete from cliente
where codigoCliente = 2; 

update cliente
set telefone = '(15)99731-1975'
where codigoCliente = 6;

update cliente
set cidade = 'São MIguel'
where codigoCliente = 7;



create table titulo (
	codigoTitulo integer primary key auto_increment,
    nome varchar(45),
    tipo varchar(45),
    locado integer
);
insert into titulo(nome, tipo, locado)
values('Sonic','Filme', 2);

insert into titulo(nome, tipo, locado)
values('Jogos vorazes','Filme', 5);

insert into titulo(nome, tipo, locado)
values('Anne','CD', 4);

insert into titulo(nome, tipo, locado)
values('Enrolados','Filme', 1);

insert into titulo(nome, tipo, locado)
values('Frozen','CD', 3);

select * from titulo;

delete from titulo
where codigoTitulo = 2; 

delete from titulo
where codigoTitulo = 4;

delete from titulo
where codigoTitulo = 1;  

update titulo
set nome = 'A cinco passos de voce'
where codigoTitulo = 6;


update titulo
set tipo = 'Filme'
where codigoTitulo = 6;


create table locacoes(
	codigoLocacoes integer primary key auto_increment,
    codigoCliente integer,
    codigoTitulo integer,
    dataSaida date,
    dateRetorno date,
    foreign key (codigoCliente) references cliente (codigoCliente),
    foreign key(codigoTitulo) references titulo (codigoTitulo)
);
insert into locacoes(dataSaida, dateRetorno)
values('2025-8-5', '2025-8-7');

insert into locacoes(dataSaida, dateRetorno)
values('2025-7-6', '2025-7-10');

insert into locacoes(dataSaida, dateRetorno)
values('2025-4-2', '2025-4-8');

insert into locacoes(dataSaida, dateRetorno)
values('2025-5-10', '2025-5-20');

insert into locacoes(dataSaida, dateRetorno)
values('2025-1-2', '2025-1-4');

select * from locacoes;

delete from locacoes
where codigoLocacoes = 1; 

delete from locacoes
where codigoLocacoes = 6; 

delete from locacoes
where codigoLocacoes = 5; 

update locacoes
set dataSaida = '2025-08-01'
where codigoLocacoes = 2;

update locacoes
set dataSaida = '2025-01-01'
where codigoLocacoes = 7;