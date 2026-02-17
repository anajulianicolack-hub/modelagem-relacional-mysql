-- 1
create database curso_online;
use curso_online;

-- 2
create table categoria(
	id int not null auto_increment primary key,
    nome varchar(100) not null	
);

create table curso(
	id int not null auto_increment primary key, 
    titulo varchar(200) not null unique,
    cargahorario int not null,
    categoriaid int,
    foreign key (categoriaid)
		references categoria(id)
);

alter table curso
change column cargahorario cargahoraria int not null;

create table matricula(
	id int not null auto_increment primary key,
    cursoid int,
    datamatricula datetime not null,
    pago decimal (10,2),
    foreign key (cursoid)
		references curso(id)
);

-- 3
insert into categoria 
(nome)
values
('Tecnologia'),
('Gestão'),
('Marketing');

insert into curso
(titulo, cargahoraria, categoriaid)
values
('Desenvolvimento Web', '40', '1'),
('Introdução ao Excel', '20', '2'),
('Fundamentos de Marketing', '30', '3'),
('Python para Iniciantes', '50', '1');

insert into matricula
(cursoid, datamatricula, pago)
values
('1', '2023-10-10 09:00', '49.90'),
('1', '2023-11-12 14:30', '49.90'),
('4', '2023-12-01 19:00', '79.90'),
('2', '2024-01-05 08:00', '39.90');

-- 4
update curso
set titulo = 'Excel Essencial'
where id = '2';

-- 5 
select * from curso;

-- 6
select titulo, cargahoraria from curso
order by titulo;

-- 7 
select categoria.nome, curso.titulo, curso.cargahoraria from curso
inner join categoria on categoria.id = curso.categoriaid;

-- 8
select id, titulo from curso 
where id not in (select cursoid from matricula);

-- 9
select curso.titulo as NomeCurso, count(matricula.cursoid) as TotalMatriculas from curso
left join matricula on matricula.cursoid = curso.id
group by curso.titulo
order by curso.titulo;

-- 10
select YEAR(DataMatricula), SUM(pago) as TotalPago from matricula
group by YEAR(DataMatricula);