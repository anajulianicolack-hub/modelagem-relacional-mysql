/*Questão 01: Criar a base de dados para o esquema e deixá-la pronta para uso.*/
create database estacionamento;
use estacionamento;

/* Quesão 02: Criar a estrutura do esquema, com as tabelas (considerando o uso adequado dos data types do MySQL para os
campos), implementando devidamente as restrições (constraints)*/

-- TABELA MARCA	
create table marca(
	Id int not null auto_increment primary key,
    Nome varchar(20) not null
);

-- TABELA CARRO
create table carro(
	Placa varchar(10) not null primary key,
    MarcaId int, 
    foreign key (MarcaId)
		references marca(Id)
);

alter table carro
add column Descricao tinytext not null;

-- TABELA DE PERMANÊNCIA
create table permanencia(
	Id int not null auto_increment primary key,
    CarroPlaca varchar(10),
    Entrada datetime,
    Saida datetime,
    ValorPago decimal(6,2),
    foreign key (CarroPlaca)
		references carro(Placa)
);

/*Questão 03: Inserir os seguintes registros nas respectivas tabelas:*/

-- INSERINDO DADOS NA TABELA >>> MARCA
insert into marca 
(nome) -- coloquei só o nome pois o id é auto_increment
values 
('FIAT'), ('Volkswagen');

-- INSERINDO DADOS NA TABELA >>> CARRO
insert into carro
(Placa, MarcaId, Descricao)
values
('ABC1234', '1', 'Argo'),
('DEF5678', '1', 'Palio'),
('GHI4321', '2', 'Gol'),
('JKL9999', '2', 'Polo');

-- INSERINDO DADOS NA TABELA >>> PERMANENCIA
insert into permanencia 
(CarroPlaca, Entrada, Saida, ValorPago)
values
('ABC1234', '2022-10-14 12:00', '2022-10-14 12:50', '11.00'),
('DEF5678', '2022-10-14 09:00', '2022-10-14 10:00', '11.00'),
('GHI4321', '2023-10-14 08:30', '2023-10-14 18:00', '20.00'),
('GHI4321', '2023-10-16 08:40', '2023-10-16 18:15', '20.00'),
('DEF5678', '2023-10-20 09:30', '2023-10-20 10:30', '12.00'),
('ABC1234', '2023-11-20 12:10', '2023-11-20 13:00', '12.00');

/*Questão 04: Alterar a marca do carro Polo de Volkswagen para FIAT.*/
update carro
set MarcaId='1'
where Placa ='JKL9999';

/*Questão 05: Listar todos os dados de todos os carros cadastrados*/
select * from carro;

/*Questão 06: Listar a descrição e a placa de todos os carros, ordenando pela de descrição.*/
select descricao, placa from carro
order by descricao;

/*Questão 07: Listar a marca, a descrição e a placa dos carros*/
select marca.nome, carro.descricao, carro.placa
from carro
inner join marca on carro.marcaid = marca.id;


/*Questão 08: Listar a placa dos carros que não tiveram nenhuma permanência. */
select placa from carro
where placa not in (select carroplaca from permanencia);

/*Questão 09: Listar a descrição e a placa de cada carro, contando quantas vezes (alias: Quantas) o carro permaneceu no
estacionamento.*/
select carro.descricao, carro.placa, count(permanencia.carroplaca)
from carro left join permanencia on carro.placa = permanencia.carroplaca
group by carro.descricao, carro.placa
order by carro.placa; 

/*Questão 10: Listar o ano de permanência (considerando a entrada) e a soma dos valores pagos (alias: TotalPago), agrupando
pelo ano de permanência.*/
select YEAR(entrada) as AnoPermanencia, SUM(ValorPago) as TotalPago
from permanencia
group by AnoPermanencia; 



   
