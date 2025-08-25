USE master;
DROP DATABASE palestras_faculdade;
CREATE DATABASE palestras_faculdade;
USE palestras_faculdade;

CREATE TABLE curso (

	codigo_curso INT NOT NULL,
	nome VARCHAR(100) NOT NULL, 
	sigla VARCHAR(100) NOT NULL
	
	PRIMARY KEY (codigo_curso)

);

CREATE TABLE palestrante (

	codigo_palestrante INT NOT NULL,
	nome VARCHAR(100) NOT NULL,
	empresa VARCHAR(100) NOT NULL
	
	PRIMARY KEY (codigo_palestrante)
	
);

CREATE TABLE palestra (

	codigo_palestra INT NOT NULL,
	titulo VARCHAR(100) NOT NULL,
	carga_horaria INT NOT NULL,
	data DATETIME NOT NULL,
	codigo_palestrante INT NOT NULL
	
	PRIMARY KEY (codigo_palestra)
	FOREIGN KEY (codigo_palestrante) REFERENCES palestrante(codigo_palestrante)
	
);

CREATE TABLE aluno (

	ra CHAR(7) NOT NULL,
	nome VARCHAR(100) NOT NULL,
	codigo_curso INT NOT NULL

	PRIMARY KEY (ra)
	FOREIGN KEY (codigo_curso) REFERENCES curso(codigo_curso)	
	
);

CREATE TABLE alunos_inscritos (

	ra CHAR(7) NOT NULL,
	codigo_palestra INT NOT NULL
	
	PRIMARY KEY (ra, codigo_palestra)
	FOREIGN KEY (ra) REFERENCES aluno(ra),
	FOREIGN KEY (codigo_palestra) REFERENCES palestra(codigo_palestra)

);

CREATE TABLE nao_alunos (

	rg VARCHAR(9) NOT NULL,
	orgao_exp CHAR(5) NOT NULL,
	nome VARCHAR(100) NOT NULL
	
	PRIMARY KEY (rg, orgao_exp)

);

CREATE TABLE nao_alunos_inscritos (

	rg VARCHAR(9) NOT NULL,
	orgao_exp CHAR(5) NOT NULL,
	codigo_palestra INT NOT NULL
	
	PRIMARY KEY (rg, orgao_exp, codigo_palestra)
	FOREIGN KEY (codigo_palestra) REFERENCES palestra(codigo_palestra),
	FOREIGN KEY (rg, orgao_exp) REFERENCES nao_alunos(rg, orgao_exp)
	
);

INSERT INTO curso (codigo_curso, nome, sigla) VALUES
(1, 'Engenharia de Software', 'ESW'),
(2, 'Ciência da Computação', 'CCO'),
(3, 'Administração', 'ADM'),
(4, 'Engenharia Elétrica', 'EEL');

INSERT INTO palestrante (codigo_palestrante, nome, empresa) VALUES
(1, 'Carlos Silva', 'Microsoft'),
(2, 'Ana Souza', 'Google'),
(3, 'João Pereira', 'Tesla'),
(4, 'Mariana Lima', 'IBM');

INSERT INTO palestra (codigo_palestra, titulo, carga_horaria, data, codigo_palestrante) VALUES
(1, 'Inteligência Artificial no Mercado', 2, CONVERT(DATETIME, '2025-09-10 19:00:00', 120), 1),
(2, 'Tendências em Cloud Computing', 3, CONVERT(DATETIME, '2025-09-12 18:30:00', 120), 2),
(3, 'Inovação e Startups', 2, CONVERT(DATETIME, '2025-09-15 20:00:00', 120), 3),
(4, 'Computação Quântica', 4, CONVERT(DATETIME, '2025-09-20 19:00:00', 120), 4);

INSERT INTO aluno (ra, nome, codigo_curso) VALUES
('1000001', 'Lucas Andrade', 1),
('1000002', 'Beatriz Costa', 2),
('1000003', 'Ricardo Santos', 3),
('1000004', 'Juliana Oliveira', 4);

INSERT INTO alunos_inscritos (ra, codigo_palestra) VALUES
('1000001', 1),
('1000001', 2),
('1000002', 2),
('1000003', 3),
('1000004', 1),
('1000004', 4);

INSERT INTO nao_alunos (rg, orgao_exp, nome) VALUES
('123456789', 'SSP', 'Pedro Gomes'),
('987654321', 'SSP', 'Fernanda Dias'),
('111222333', 'IFP', 'Carlos Mendes'),
('444555666', 'SSP', 'Marina Rocha');

INSERT INTO nao_alunos_inscritos (rg, orgao_exp, codigo_palestra) VALUES
('123456789', 'SSP', 1),
('987654321', 'SSP', 2),
('111222333', 'IFP', 3),
('444555666', 'SSP', 4);

CREATE VIEW v_lista
AS 

SELECT	a.nome AS nome_pessoa,
		a.ra AS num_documento,
		pa.titulo AS titulo_palestra,
		pe.nome AS nome_palestrante,
		pa.carga_horaria AS carga_horaria,
		pa.codigo_palestra AS codigo_palestra,
		CONVERT(VARCHAR(10), pa.data, 103) AS data_palestra,
		CONVERT(VARCHAR(5), pa.data, 108) AS hora_palestra,
		'Aluno' AS tipo_inscrito
FROM aluno a
INNER JOIN alunos_inscritos ai ON a.ra = ai.ra
INNER JOIN palestra pa ON pa.codigo_palestra = ai.codigo_palestra
INNER JOIN palestrante pe ON pa.codigo_palestrante = pe.codigo_palestrante

UNION

SELECT	a.nome AS nome_pessoa,
		'RG: ' + a.rg + ' - ' + a.orgao_exp AS num_documento,
		pa.titulo AS titulo_palestra,
		pe.nome AS nome_palestrante,
		pa.carga_horaria AS carga_horaria,
		pa.codigo_palestra AS codigo_palestra,
		CONVERT(VARCHAR(10), pa.data, 103) AS data_palestra,
		CONVERT(VARCHAR(5), pa.data, 108) AS hora_palestra,
		'Não aluno' AS tipo_inscrito
FROM nao_alunos a
INNER JOIN nao_alunos_inscritos ai ON a.rg = ai.rg AND a.orgao_exp = ai.orgao_exp
INNER JOIN palestra pa ON pa.codigo_palestra = ai.codigo_palestra
INNER JOIN palestrante pe ON pa.codigo_palestrante = pe.codigo_palestrante


SELECT *
FROM v_lista
WHERE codigo_palestra = 1
ORDER BY nome_pessoa
		


