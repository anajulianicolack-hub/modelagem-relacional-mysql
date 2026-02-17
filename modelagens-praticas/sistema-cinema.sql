-- 1
create database cinema;
use cinema;

-- 2
create table sala(
	id int not null auto_increment primary key, 
    nome varchar(50) not null,
    capacidade tinyint
);

create table filme(
	id int not null auto_increment primary key,
    titulo varchar(100) not null,
    duracao int,
    genero varchar(50) not null
);

create table sessao(
	id int not null auto_increment primary key,
    salaid int,
    filmeid int,
    datahora datetime,
    valoringresso decimal (10,2),
    foreign key (salaid)
		references sala(id),
	foreign key(filmeid)
		references filme(id)
);

-- 3
insert into sala 
(nome, capacidade)
values
('Sala Azul', '120'),
('Sala VIP', '60'),
('Sala 3D', '100');

insert into filme
(titulo, duracao, genero)
values
('Matrix', '136', 'Ação'),
('Barbie', '114', 'Comédia'),
('O Rei Leão', '88', 'Animação'),
('Interestelar', '169', 'Ficção');

insert into sessao
(salaid, filmeid, datahora, valoringresso)
values
('1', '1', '2024-03-10 18:00', '25.00'),
('1', '2', '2024-03-11 20:00', '25.00'),
('2', '4', '2024-03-12 21:00', '35.00'),
('3', '3', '2024-03-13 16:00', '30.00'),
('2', '1', '2024-03-15 19:30', '35.00');

-- 4
update sessao
set valoringresso = '27.00'
where id = '1';

-- 5
select * from filme;

-- 6 
select titulo, genero from filme
order by titulo;

-- 7
select sala.nome as Sala, filme.titulo as TituloDoFilme, sessao.datahora as HorarioDaSessao from sessao 
inner join sala on sala.id = sessao.salaid
inner join filme on filme.id = sessao.filmeid;

-- 8
select id, titulo from filme
where id not in (select filmeid from sessao);

-- 9
select filme.titulo as NomeFilme, count(sessao.filmeid) as QuantasSessoes from filme
left join sessao on sessao.filmeid = filme.id
group by filme.titulo;

-- 10
select year(datahora) as AnoDoFilme, SUM(valoringresso) as TotalIngressos from sessao
group by year(datahora);


-- 11
select nome from sala
where capacidade > 100;

-- 12
select titulo, duracao from filme
order by duracao desc
limit 1;

-- 13
select filme.nome, sessao.sala, sessao.datahora, sessao.valoringresso from filme 
where filme.nome = 'Interestelar',
inner join sessao on sessao.filmeid = filme.id
group by filme.nome 
