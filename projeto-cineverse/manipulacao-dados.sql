USE CineVerse;

-- Comandos da Questão 3:
-- Inserir pelo menos 5 registros em cada tabela (INSERT).

INSERT INTO Usuario
(Nome, Email, Senha, Data_nascimento)
VALUES
('Ana Júlia Nicolack', 'ananicolack@gmail.com', 'senha_hash_ana123', '2007-12-19'),
('Anthoni Costa da SIlva', 'anthonicosta@gmail.com', 'senha_hash_anthoni456', '2007-09-21'),
('Rafael Oliveira Gomes', 'rafaoliveira@gmail.com', 'senha_hash_rafa789', '2006-03-02'),
('Vitor Matheus Gauer', 'vitorgauer@gmail.com', 'senha_hash_vitor101112', '2007-04-26'),
('Yasmin da Rocha Lopes', 'yasrocha@gmail.com', 'senha_hash_yas131415', '2007-04-12');

INSERT INTO TipoAssinatura
(Nome_Plano, Descricao, Valor_Mensal, Num_Telas)
VALUES
('Básico', 'Qualidade SD, sem downloads, apenas 1 tela simultânea.', 19.90, 1),
('Padrão', 'Qualidade HD, downloads disponíveis, até 2 telas simultâneas.', 34.90, 2),
('Premium', 'Qualidade 4K (Ultra HD), todos os recursos, até 4 telas simultâneas.', 49.90, 4);

INSERT INTO Pessoa
(Nome, Tipo_Pessoa, Data_Nascimento)
VALUES
-- Meninas Malvadas --
('Mark Waters', 'Diretor', '1964-06-30'),
('Lorne Michaels', 'Produtor', '1944-11-17'),
('Lindsay Lohan', 'Ator', '1986-07-02'),
('Rachel McAdams', 'Ator', '1978-11-17'),
('Amanda Seyfried', 'Ator', '1985-12-03'),
-- A Substância --
('Coralie Fargeat', 'Diretor', '1976-11-24'),
('Tim Bevan', 'Produtor', '1957-12-20'),
('Demi Moore', 'Ator', '1962-11-11'),
('Margaret Qualley', 'Ator', '1994-10-23'),
('Dennis Quaid', 'Ator', '1954-04-09'),
-- Ainda Estou Aqui --
('Walter Salles', 'Diretor', '1956-04-12'),
('Martine de Clermont-Tonnerre', 'Produtor', '1954-08-18'),
('Fernanda Torres', 'Ator', '1965-09-15'),
('Fernanda Montenegro', 'Ator', '1929-10-16'),
('Selton Mello', 'Ator', '1972-12-30'),
-- Todo Mundo Odeia o Cris --
('Ali LeRoi', 'Diretor', '1962-02-12'),
('Chris Rock', 'Produtor', '1965-02-07'),
('Tyler James Williams', 'Ator', '1992-10-09'),
('Terry Crews', 'Ator', '1968-07-30'),
('Tichina Arnold', 'Ator', '1969-06-28'),
-- Chernobyl --
('Johan Renck', 'Diretor', '1966-12-05'),
('Craig Mazin', 'Produtor', '1971-04-08'),
('Jared Harris', 'Ator', '1961-08-24'),
('Stellan Skarsgård', 'Ator', '1951-06-13'),
('Emily Watson', 'Ator', '1967-01-14');

INSERT INTO Premiacao
(Nome_Premio, Ano_Premio)
VALUES
('Oscar', '2025'), -- ainda estou aqui
('Oscar', '2025'), -- a substância
('MTV Movie Award', '2005'), -- meninas malvadas
('Emmy', '2019'), -- chernobyl
('NAACP Image Award', '2007'); -- todo mundo odeia o cris

INSERT INTO Genero
(Nome_genero)
VALUES
('Comédia'),
('Drama'),
('Suspense'),
('Terror'),
('Crime'),
('Ação'),
('Ficção Científica');

INSERT INTO Idioma (Nome_Idioma)
VALUES
('Português (Brasil)'),
('Inglês'),
('Espanhol'),
('Francês'),
('Japonês'),
('Alemão');

INSERT INTO Obra
(GeneroId, Titulo, Tipo_conteudo, Sinopse, Ano_lancamento, Duracao_Minutos)
VALUES
-- 1. Meninas Malvadas
(1, 'Meninas Malvadas', 'Filme', 'Uma adolescente novata precisa navegar pelas hierarquias sociais e pelas "Plastics" na escola.', 2004, 97),
-- 2. A Substância
(4, 'A Substância', 'Filme', 'Uma mulher usa um produto ilegal que promete uma versão melhor e mais jovem dela mesma.', 2024, 131),
-- 3. Ainda Estou Aqui
(2, 'Ainda Estou Aqui', 'Filme', 'A luta de uma mãe, Eny, em busca de justiça e contra a ditadura militar no Brasil.', 2023, 100),
-- 4. Todo Mundo Odeia o Chris (Série)
(1, 'Todo Mundo Odeia o Chris', 'Serie', 'Chris Rock narra suas experiências de infância crescendo como o mais velho de três irmãos no Brooklyn.', 2005, NULL), 
-- 5. CHERNOBYL 
(2, 'Chernobyl', 'Serie', 'A história verídica de uma das piores catástrofes causadas pelo homem e dos sacrifícios feitos para salvar a Europa.', 2019, NULL);

INSERT INTO Episodio
(ObraId, Titulo, Numero_Temporada, Numero_Episodio, Duracao_Minutos)
VALUES
-- SÉRIE: Todo Mundo Odeia o Chris (ObraId = 4)
(4, 'Todo Mundo Odeia o Piloto', 1, 1, 22),
(4, 'Todo Mundo Odeia o Carro', 1, 2, 22),
(4, 'Todo Mundo Odeia a Semana da Moda', 2, 1, 22),
(4, 'Todo Mundo Odeia o Novo Ano', 3, 1, 22),

-- SÉRIE: Chernobyl (ObraId = 5)
(5, '1:23:45', 1, 1, 60),
(5, 'Por Favor, Permaneça Calmo', 1, 2, 65),
(5, 'O Caçador de Recompensas', 1, 3, 70),
(5, 'A Felicidade de Toda a Humanidade', 1, 4, 75),
(5, 'Vichnaya Pamyat', 1, 5, 72);

INSERT INTO PremioObra
(ObraId, PremiacaoId, Categoria_Ganha)
VALUES
-- 1. Meninas Malvadas (ObraId = 1)
(1, 3, 'Melhor Atriz'),
 
-- 2. A Substância (ObraId = 2)
(2, 2, 'Melhor Maquiagem e Penteados'),

-- 3. Ainda Estou Aqui (ObraId = 3)
(3, 1, 'Melhor Filme Internacional'),

-- 4. Todo Mundo Odeia o Chris (ObraId = 4)
(4, 5, 'Melhor Atriz em Série de Comédia'),

-- 5. Chernobyl (ObraId = 5)
(5, 4, 'Melhor Minissérie');

INSERT INTO ProducaoObra (ObraId, PessoaId)
VALUES
-- 1. Meninas Malvadas (Diretor: Mark Waters (1), Produtor: Lorne Michaels (2))
(1, 1), 
(1, 2),

-- 2. A Substância (Diretor: Coralie Fargeat (6), Produtor: Tim Bevan (7))
(2, 6),
(2, 7),

-- 3. Ainda Estou Aqui (Diretor: Walter Salles (11), Produtor: Martine... (12))
(3, 11),
(3, 12),

-- 4. Todo Mundo Odeia o Chris (Diretor: Ali LeRoi (16), Produtor: Chris Rock (17))
(4, 16),
(4, 17),

-- 5. Chernobyl (Diretor: Johan Renck (21), Produtor: Craig Mazin (22))
(5, 21),
(5, 22);

INSERT INTO ElencoObra (ObraId, PessoaId, Papel_Personagem)
VALUES
-- 1. Meninas Malvadas (ObraId = 1)
(1, 3, 'Cady Heron'),
(1, 4, 'Regina George'),
(1, 5, 'Karen Smith'),

-- 2. A Substância (ObraId = 2)
(2, 8, 'Elisabeth Sparkle'),
(2, 9, 'Sue'),
(2, 10, 'Dr. Ben'),

-- 3. Ainda Estou Aqui (ObraId = 3)
(3, 13, 'Eny (jovem)'),
(3, 14, 'Eny (velha)'),
(3, 15, 'Eusébio'), -- Papel fictício para Selton Mello

-- 4. Todo Mundo Odeia o Chris (ObraId = 4)
(4, 18, 'Chris'),
(4, 19, 'Julius'),
(4, 20, 'Rochelle'),

-- 5, Chernobyl (ObraId = 5)
(5, 23, 'Valery Legasov'),
(5, 24, 'Boris Shcherbina'),
(5, 25, 'Ulana Khomyuk');

INSERT INTO ObraIdioma (ObraId, IdiomaId)
VALUES
-- 1. Meninas Malvadas
(1, 2), 
(1, 1), 
(1, 3), 

-- 2. A Substância 
(2, 2), 
(2, 1), 
(2, 4), 

-- 3. Ainda Estou Aqui 
(3, 1), 

-- 4. Todo Mundo Odeia o Chris 
(4, 2), 
(4, 1), 

-- 5. Chernobyl 
(5, 2), 
(5, 6);

INSERT INTO AssinaturaUsuario (UsuarioId, TipoAssinaturaId, Status, Data_Inicio, Data_Fim)
VALUES
-- 1. Ana (Premium, Ativa)
(1, 3, 'Ativa', '2024-01-15', NULL),

-- 2. Anthoni (Básico, Ativa)
(2, 1, 'Ativa', '2024-03-01', NULL),

-- 3. Rafael (Padrão, Suspensa - falta de pagamento)
(3, 2, 'Suspensa', '2023-10-20', NULL),

-- 4. Vitor (Padrão, Ativa)
(4, 2, 'Ativa', '2024-05-10', NULL),

-- 5. Yasmin (Premium, Cancelada - terminou em junho/2024)
(5, 3, 'Cancelada', '2023-12-01', '2024-06-30');

INSERT INTO Avaliacao (UsuarioId, ObraId, Nota, Comentario, Data_Avaliacao)
VALUES
-- 1. Ana (avalia Meninas Malvadas e Chernobyl)
(1, 1, 9, 'Comédia clássica, divertida até hoje!', '2024-07-20 14:30:00'),
(1, 5, 10, 'Uma das melhores minisséries já feitas. Intensa!', '2024-07-21 21:05:00'),

-- 2. Anthoni (avalia A Substância)
(2, 2, 6, 'Gore desnecessário, mas o conceito é interessante.', '2024-08-01 10:00:00'),

-- 3. Rafael (avalia Ainda Estou Aqui e Todo Mundo Odeia o Chris)
(3, 3, 8, 'Atuação brilhante de Fernanda Montenegro. História emocionante e necessária.', '2024-06-15 19:45:00'),
(3, 4, 10, 'Assistindo pela terceira vez. Simplesmente atemporal.', '2024-06-20 12:00:00'),

-- 4. Vitor (avalia Chernobyl)
(4, 5, 9, 'Fiel aos fatos e com cenas de tirar o fôlego. Impecável!', '2024-08-05 23:00:00'),

-- 5. Yasmin (avalia Meninas Malvadas)
(5, 1, 7, 'Um pouco datado, mas as falas são icônicas.', '2024-07-25 09:30:00');

INSERT INTO ListaFavoritos (UsuarioId, ObraId, Data_Edicao)
VALUES
-- 1. Ana 
(1, 1, '2024-03-01 10:00:00'), -- Meninas Malvadas
(1, 3, '2024-03-01 10:05:00'), -- Ainda Estou Aqui

-- 2. Anthoni 
(2, 2, '2024-08-01 15:00:00'), -- A Substância

-- 3. Rafael
(3, 4, '2024-05-10 11:30:00'), -- Todo Mundo Odeia o Chris
(3, 5, '2024-05-10 11:31:00'), -- Chernobyl

-- 4. Vitor
(4, 5, '2024-08-05 08:00:00'), -- Chernobyl
(4, 1, '2024-08-05 08:05:00'), -- Meninas Malvadas

-- 5. Yasmin
(5, 3, '2024-02-20 20:00:00'); -- Ainda Estou Aqui

INSERT INTO HistoricoVisualizacao (UsuarioId, ObraId, EpisodioId, Ponto_Parada_Minutos, Data_Visualizacao)
VALUES
-- 1. Ana (Assiste a um filme e um episódio)
(1, 1, NULL, 50, '2024-08-01 10:00:00'),
(1, 5, 5, 60, '2024-08-01 19:30:00'),

-- 2. Anthoni (Filme completo e série)
(2, 2, NULL, 131, '2024-07-25 22:00:00'),
(2, 4, 1, 15, '2024-07-26 18:00:00'),

-- 3. Rafael (Episódios de Chris)
(3, 4, 1, 22, '2024-06-01 20:15:00'),
(3, 4, 2, 8, '2024-06-05 21:00:00'),    

-- 4. Vitor (Episódios de Chernobyl)
(4, 5, 6, 30, '2024-07-03 16:30:00'), 

-- 5. Yasmin (Filme brasileiro completo)
(5, 3, NULL, 100, '2024-05-20 19:00:00');

USE CineVerse;
-- Comandos da questão 4:

-- Necessidade 1: Consultar todos os usuários com assinaturas ativas, exibindo o nome do usuário, o email e o nome do plano de assinatura.
-- Operação: SELECT com JOIN
SELECT
    u.Nome AS Nome_Usuario,
    u.Email,
    ta.Nome_Plano
FROM
    Usuario u
JOIN
    AssinaturaUsuario au ON u.Id = au.UsuarioId
JOIN
    TipoAssinatura ta ON au.TipoAssinaturaId = ta.Id
WHERE
    au.Status = 'Ativa';


-- Necessidade 2: Listar todo o histórico de visualização de um usuário (ID = 5), mostrando o título da obra e a data.
-- Operação: SELECT com JOIN
SELECT
    u.Nome AS Nome_Usuario,
    o.Titulo AS Titulo_Obra,
    e.Titulo AS Titulo_Episodio,
    hv.Data_Visualizacao
FROM
    HistoricoVisualizacao hv
JOIN
    Usuario u ON hv.UsuarioId = u.Id
LEFT JOIN
    Obra o ON hv.ObraId = o.Id
LEFT JOIN
    Episodio e ON hv.EpisodioId = e.Id
WHERE
    hv.UsuarioId = 5 
ORDER BY
    hv.Data_Visualizacao DESC;


-- Necessidade 3: Consultar obras em que um determinado ator Rachel McAdams participou.
-- Operação: SELECT com JOIN
SELECT
    p.Nome AS Nome_Ator,
    o.Titulo AS Titulo_Obra,
    eo.Papel_Personagem
FROM
    Pessoa p
JOIN
    ElencoObra eo ON p.Id = eo.PessoaId
JOIN
    Obra o ON eo.ObraId = o.Id
WHERE
    p.Nome = 'Rachel McAdams' 
AND
    p.Tipo_Pessoa = 'Ator';


-- Necessidade 4: Calcular a nota média de avaliação para cada obra. 
-- Operação: SELECT com JOIN e GROUP BY
SELECT
    o.Titulo,
    ROUND(AVG(a.Nota), 2) AS Media_Notas,
    COUNT(a.Id) AS Total_Avaliacoes
FROM
    Obra o
JOIN
    Avaliacao a ON o.Id = a.ObraId
GROUP BY
    o.Id, o.Titulo
ORDER BY
    Media_Notas DESC;


-- Necessidade 5: Contar quantos filmes e séries existem para cada gênero. 
-- Operação: SELECT com JOIN e GROUP BY
SELECT
    g.Nome_genero,
    o.Tipo_conteudo,
    COUNT(o.Id) AS Quantidade
FROM
    Genero g
JOIN
    Obra o ON g.Id = o.GeneroId
GROUP BY
    g.Nome_genero, o.Tipo_conteudo
ORDER BY
    g.Nome_genero;


-- Necessidade 6: Atualizar o número de telas de um plano de assinatura ('Premium') para 4.
-- Operação: UPDATE
-- 1. ANTES DO UPDATE: Verifica o valor atual de Num_Telas para o plano 'Premium'.
SELECT Nome_Plano, Num_Telas FROM TipoAssinatura WHERE Nome_Plano = 'Premium';

-- 2. AÇÃO: Executa o comando UPDATE (Necessidade 6)
UPDATE TipoAssinatura
SET
    Num_Telas = 4
WHERE
    Nome_Plano = 'Premium';

-- 3. DEPOIS DO UPDATE: Confirma que o valor de Num_Telas foi alterado para 4.
SELECT Nome_Plano, Num_Telas FROM TipoAssinatura WHERE Nome_Plano = 'Premium';

-- Necessidade 7: Atualizar a senha de um usuário (ananicolack@gmail.com).
-- Operação: UPDATE
-- 1. ANTES DO UPDATE: Verifica a senha atual do usuário Ana (ID=1).
SELECT Nome, Email, Senha FROM Usuario WHERE Email = 'ananicolack@gmail.com';

-- 2. AÇÃO: Executa o comando UPDATE (Necessidade 7)
UPDATE Usuario
SET
    Senha = 'nova_senha_criptografada'
WHERE
    Email = 'ananicolack@gmail.com';

-- 3. DEPOIS DO UPDATE: Confirma que a senha foi alterada para 'nova_senha_criptografada'.
SELECT Nome, Email, Senha FROM Usuario WHERE Email = 'ananicolack@gmail.com';

-- Necessidade 8: Atualizar o status da assinatura de um usuário (ID = 1) para 'Suspensa'.
-- Operação: UPDATE
-- 1. ANTES DO UPDATE: Verifica o status atual da assinatura do Usuário ID=1 (deve ser 'Ativa').
SELECT
    u.Nome,
    au.Status
FROM
    Usuario u
JOIN
    AssinaturaUsuario au ON u.Id = au.UsuarioId
WHERE
    u.Id = 1;

-- 2. AÇÃO: Executa o comando UPDATE (Necessidade 8)
UPDATE AssinaturaUsuario
SET
    Status = 'Suspensa'
WHERE
    UsuarioId = 1;

-- 3. DEPOIS DO UPDATE: Confirma o novo status (deve ser 'Suspensa').
SELECT
    u.Nome,
    au.Status
FROM
    Usuario u
JOIN
    AssinaturaUsuario au ON u.Id = au.UsuarioId
WHERE
    u.Id = 1;



-- Necessidade 9: Remover uma obra da lista de favoritos de um usuário (ID = 3).
-- Operação: DELETE
-- 1. ANTES DO DELETE: Verifica se o registro de favorito (Usuário 3, Obra 5) existe (deve retornar 1 linha).
SELECT
    u.Nome AS Usuario,
    o.Titulo AS Obra_Favorita
FROM
    ListaFavoritos lf
JOIN
    Usuario u ON lf.UsuarioId = u.Id
JOIN
    Obra o ON lf.ObraId = o.Id
WHERE
    lf.UsuarioId = 3
AND
    lf.ObraId = 5;

-- 2. AÇÃO: Executa o comando DELETE 
DELETE FROM ListaFavoritos
WHERE
    UsuarioId = 3
AND
    ObraId = 5;

-- 3. DEPOIS DO DELETE: Verifica se o registro foi removido (deve retornar 0 linhas).
SELECT
    u.Nome AS Usuario,
    o.Titulo AS Obra_Favorita
FROM
    ListaFavoritos lf
JOIN
    Usuario u ON lf.UsuarioId = u.Id
JOIN
    Obra o ON lf.ObraId = o.Id
WHERE
    lf.UsuarioId = 3
AND
    lf.ObraId = 5;

-- Necessidade 10: Remover uma avaliação (do Usuário ID = 7 para a Obra ID = 15) que violou os termos de serviço.
-- Operação: DELETE
-- 1. ANTES DO DELETE: Verifica se a avaliação existe (deve retornar 1 linha).
SELECT
    u.Nome,
    o.Titulo,
    a.Nota
FROM
    Avaliacao a
JOIN
    Usuario u ON a.UsuarioId = u.Id
JOIN
    Obra o ON a.ObraId = o.Id
WHERE
    a.UsuarioId = 2
AND
    a.ObraId = 2;

-- 2. AÇÃO: Executa o comando DELETE
DELETE FROM Avaliacao
WHERE
    UsuarioId = 2
AND
    ObraId = 2;

-- 3. DEPOIS DO DELETE: Verifica se a avaliação foi removida (deve retornar 0 linhas).
SELECT
    u.Nome,
    o.Titulo,
    a.Nota
FROM
    Avaliacao a
JOIN
    Usuario u ON a.UsuarioId = u.Id
JOIN
    Obra o ON a.ObraId = o.Id
WHERE
    a.UsuarioId = 2
AND
    a.ObraId = 2;
    
    -- Necessidade 11: Listar o Título da Obra, o Nome do Prêmio e o Ano em que foi ganho para todas as obras. 
-- Operação: SELECT com JOIN
SELECT
    O.Titulo,
    P.Nome_Premio,
    P.Ano_Premio,
    PO.Categoria_Ganha
FROM
    Obra O
INNER JOIN
    PremioObra PO ON O.Id = PO.ObraId 
INNER JOIN
    Premiacao P ON PO.PremiacaoId = P.Id 
ORDER BY
    P.Ano_Premio DESC;


-- Necessidade 12: Listar o Título das Obras que possuem o idioma 'Inglês' cadastrado como opção.
-- Operação: SELECT com JOIN
SELECT
    O.Titulo
FROM
    Obra O
INNER JOIN
    ObraIdioma OI ON O.Id = OI.ObraId 
INNER JOIN
    Idioma I ON OI.IdiomaId = I.Id
WHERE
    I.Nome_Idioma = 'Inglês'
ORDER BY
    O.Titulo;


-- Necessidade 13: Listar o nome do Diretor ('Diretor') e o número total de obras que ele dirigiu/produziu. 
-- Operação: SELECT com JOIN e GROUP BY
SELECT
    P.Nome,
    COUNT(PO.ObraId) AS Total_Obras_Dirigidas
FROM
    Pessoa P
INNER JOIN
    ProducaoObra PO ON P.Id = PO.PessoaId 
WHERE
    P.Tipo_Pessoa = 'Diretor'
GROUP BY
    P.Nome
ORDER BY
    Total_Obras_Dirigidas DESC;
