-- Comandos da questão 1:
-- Criar a base de dados CineVerse:
CREATE DATABASE CineVerse;

-- Selecionar a base de dados CineVerse para uso:
USE CineVerse;

-- Comandos da questão 2:
-- Criar as tabelas de acordo com o modelo lógico relacional idealizado, considerando as restrições de integridade.
CREATE TABLE Usuario(
	Id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    Nome VARCHAR(150) NOT NULL,
    Email VARCHAR(255) UNIQUE NOT NULL,
    Senha VARCHAR(60) NOT NULL, 
    Data_nascimento DATE
);

CREATE TABLE TipoAssinatura (
    Id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    Nome_Plano VARCHAR(100) UNIQUE NOT NULL, 
    Descricao VARCHAR(255),
    Valor_Mensal DECIMAL(5, 2) NOT NULL, 
    Num_Telas TINYINT NOT NULL 
);

CREATE TABLE Pessoa (
    Id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    Nome VARCHAR(85) NOT NULL, 
    Tipo_Pessoa ENUM('Ator', 'Diretor', 'Produtor') NOT NULL, 
    Data_Nascimento DATE
);

CREATE TABLE Premiacao (
    Id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    Nome_Premio VARCHAR(80) NOT NULL,
    Ano_Premio YEAR NOT NULL
);

CREATE TABLE Genero (
    Id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    Nome_genero VARCHAR(50) UNIQUE NOT NULL 
);

CREATE TABLE Idioma (
    Id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    Nome_Idioma VARCHAR(100) UNIQUE NOT NULL 
);

CREATE TABLE Obra (
    Id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    GeneroId INT NOT NULL, 
    Titulo VARCHAR(255) NOT NULL,
    Tipo_conteudo ENUM('Filme', 'Serie') NOT NULL, 
    Sinopse TEXT, 
    Ano_lancamento YEAR,
    Duracao_Minutos SMALLINT, 
    FOREIGN KEY (GeneroId) 
		REFERENCES Genero(Id)
);

CREATE TABLE PremioObra (
    ObraId INT NOT NULL,
    PremiacaoId INT NOT NULL,
    Categoria_Ganha VARCHAR(50),
    PRIMARY KEY (ObraId, PremiacaoId),
    FOREIGN KEY (ObraId) 
		REFERENCES Obra(Id),
    FOREIGN KEY (PremiacaoId) 
		REFERENCES Premiacao(Id)
);

CREATE TABLE ProducaoObra (
    ObraId INT NOT NULL,
    PessoaId INT NOT NULL,
    PRIMARY KEY (ObraId, PessoaId),
    FOREIGN KEY (ObraId) 
		REFERENCES Obra(Id),
    FOREIGN KEY (PessoaId) 
		REFERENCES Pessoa(Id)
);

CREATE TABLE ElencoObra (
    ObraId INT NOT NULL,
    PessoaId INT NOT NULL,
    Papel_Personagem VARCHAR(150), 
    PRIMARY KEY (ObraId, PessoaId),
    FOREIGN KEY (ObraId) 
		REFERENCES Obra(Id),
    FOREIGN KEY (PessoaId) 
		REFERENCES Pessoa(Id)
);

CREATE TABLE ObraIdioma (
    ObraId INT NOT NULL,
    IdiomaId INT NOT NULL,
    PRIMARY KEY (ObraId, IdiomaId),
    FOREIGN KEY (ObraId) 
		REFERENCES Obra(Id),
    FOREIGN KEY (IdiomaId) 
		REFERENCES Idioma(Id)
);

CREATE TABLE Episodio (
    Id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    ObraId INT NOT NULL, 
    Titulo VARCHAR(255) NOT NULL,
    Numero_Temporada TINYINT NOT NULL,
    Numero_Episodio TINYINT NOT NULL,
    Duracao_Minutos SMALLINT,
    FOREIGN KEY (ObraId) 
		REFERENCES Obra(Id)
);

CREATE TABLE HistoricoVisualizacao (
    Id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    UsuarioId INT NOT NULL, 
    ObraId INT,
    EpisodioId INT,
    Ponto_Parada_Minutos SMALLINT,
    Data_Visualizacao DATETIME DEFAULT CURRENT_TIMESTAMP, 
    FOREIGN KEY (UsuarioId) 
		REFERENCES Usuario(Id),
    FOREIGN KEY (ObraId) 
		REFERENCES Obra(Id),
    FOREIGN KEY (EpisodioId) 
		REFERENCES Episodio(Id)
);

CREATE TABLE AssinaturaUsuario (
    Id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    UsuarioId INT NOT NULL, 
    TipoAssinaturaId INT NOT NULL,
    Status ENUM('Ativa', 'Suspensa', 'Cancelada') NOT NULL, 
    Data_Inicio DATE NOT NULL,
    Data_Fim DATE,
    FOREIGN KEY (UsuarioId) 
		REFERENCES Usuario(Id),
    FOREIGN KEY (TipoAssinaturaId) 
		REFERENCES TipoAssinatura(Id)
);

CREATE TABLE Avaliacao (
    Id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    UsuarioId INT NOT NULL, 
    ObraId INT NOT NULL, 
    Nota TINYINT NOT NULL,
    Comentario VARCHAR(500), 
    Data_Avaliacao DATETIME DEFAULT CURRENT_TIMESTAMP, 
    UNIQUE (UsuarioId, ObraId),
    FOREIGN KEY (UsuarioId) 
		REFERENCES Usuario(Id),
    FOREIGN KEY (ObraId) 
		REFERENCES Obra(Id)
);

CREATE TABLE ListaFavoritos (
    UsuarioId INT NOT NULL,
    ObraId INT NOT NULL,
    Data_Edicao DATETIME DEFAULT CURRENT_TIMESTAMP, 
    PRIMARY KEY (UsuarioId, ObraId),
    FOREIGN KEY (UsuarioId) 
		REFERENCES Usuario(Id),
    FOREIGN KEY (ObraId) 
		REFERENCES Obra(Id)
);