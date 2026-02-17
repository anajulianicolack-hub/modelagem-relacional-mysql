-- 1
create database biblioteca;
use biblioteca;

-- 2
create table editora(
	id int not null auto_increment primary key,
    nome varchar(100) not null
);

create table livro(
	id int not null auto_increment primary key,
    titulo varchar(150) not null,
    ano year,
    editoraid int,
    foreign key (editoraid)
		references editora(id)
);

create table emprestimo(
	id int not null auto_increment primary key,
    livroid int,
    datasaida datetime,
    datadevolucao datetime, 
    valormulta decimal(10,2),
    foreign key (livroid)
		references livro(id)
);

-- 3
insert into editora 
(nome)
values
('Saraiva'),
('Moderna'),
('Aleph');

insert into livro
(titulo, ano, editoraid)
values
('O Programador Pragmático', '2019', '3'),
('Fundamentos de Banco de Dados', '2020', '1'),
('Estruturas de Dados', '2018', '2'),
('Introdução à Algoritmos', '2015', '1');

insert into emprestimo 
(livroid, datasaida, datadevolucao, valormulta)
values
('1', '2023-10-10 14:00', '2023-10-15 16:30', '0.00'),
('2', '2023-11-01 09:20', '2023-11-10 11:00', '5.00'),
('2', '2024-01-05 10:00', '2024-01-20 10:00', '12.50'),
('4', '2024-02-01 13:15', '2024-02-02 12:00', '0.00');

-- 4
update livro 
set titulo = 'BD Essencial'
where id = '2';

-- 5
select * from livro; 

-- 6
select titulo, ano from livro
order by titulo;

-- 7
select editora.nome, livro.titulo, livro.ano from livro
inner join editora on editora.id = livro.editoraid;

-- 8 
select id, titulo from livro 
where id not in (select livroid from emprestimo);

-- 9
select livro.titulo as TituloDoLivro, count(emprestimo.livroid) as QuantidadeEmprestimos from livro
left join emprestimo on livro.id = emprestimo.livroid
group by livro.titulo;

-- 10
select YEAR(datasaida) as AnoEmprestimo, SUM(valormulta) as MultasPagas from emprestimo
group by YEAR(datasaida);


