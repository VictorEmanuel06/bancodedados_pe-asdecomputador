-- Criando um banco de dados
CREATE DATABASE consertodolele;

-- Criando tabela de peças
CREATE TABLE pecascomputador (
    id_pecas INT(4) AUTO_INCREMENT PRIMARY KEY,
    nome_da_peca VARCHAR(255) NOT NULL,
    quantidade_de_peca INT(2) NOT NULL,
    valor DECIMAL(10,2) NOT NULL,
    fornecedor CHAR(255) NOT NULL,
    telefone VARCHAR(11) NOT NULL,
    ruado_fornecedor VARCHAR(255) NOT NULL,
    numero CHAR(8) NOT NULL,
    cep VARCHAR (8) NOT NULL
);

--Inserindo dados na tabela
INSERT INTO pecascomputador (
    id_pecas,
    nome_da_peca,
    quantidade_de_peca,
    valor,
    fornecedor,
    telefone,
    ruado_fornecedor,
    numero,
    cep
) VALUES
( '1', 'Memória RAM 8GB', '15', '220.00','TechMemory', '11988776655', 'Rua da Tecnologia', '100', '01010000'),
( '2', 'HD 1TB', '25', '310.00', 'Amarzém Digital', '11997654321', 'Av. Cental', '450', '02020000'),
( '3', 'SSD 480GB', '40', '380.00', 'FastStorange', '11999887766', 'Rua Velocidade', '88', '03030000'),
( '4', 'Placa Mâe ASUS', '10', '750.00', 'InfoPlacas', '11991234567', 'Av das Peças', '900', '04040000'),
( '5', 'Fonte 500W', '30', '260.00', 'PowerTech', '11993456789', 'Rua Energia', '77', '05050000'),
( '6', 'Processador I5', '8', '1250.00', 'CPU Brasil', '11994561234', 'Av Intel', '123', '06060000'),
( '7', 'Placa de Vídeo 1660', '5', '1800.00', 'GamerStore', '11995678901', 'Rua Gamer', '321', '07070000'),
( '8', 'Teclado Mecânico', '50', '350.00', 'Periféricos SP', '11996789012', 'Av. Dos Acessórios', '55', '08080000'),
( '9', 'Mouse Óptico', '60', '120.00', 'Periféricos SP', '11996789012', 'Av. Dos Acessórios', '55', '08080000'),
( '10', 'Cooler Para CPU', '22', '190.00', 'RefrigTECH', '11997890123', 'Rua Do Resfriamento', '9', '09090000');

--Mostrando todos dos dados da tabela
SELECT * FROM pecascomputador;

--Mostrando apenas as colunas fornecedor e telefone fornecedor
SELECT fornecedor, telefone
FROM pecascomputador;

--Mostrando apenas produtos maior que 20
SELECT * FROM pecascomputador
WHERE quantidade_de_peca > 20;

--Fazendo consulta de quantidade e valor
SELECT * FROM pecascomputador
WHERE quantidade_de_peca AND valor;

--Fazendo consulta usando OR combinando peça e fornecedor
SELECT * FROM pecascomputador
WHERE quantidade_de_peca OR fornecedor;

--Fazendo consulta usando LIKE
SELECT * FROM pecascomputador
WHERE fornecedor LIKE '%TECH%';

--Fazendo consulta ordenando os dados de forma crescente/decrecente
SELECT * FROM pecascomputador
ORDER BY valor ASC;

SELECT * FROM pecascomputador
ORDER BY valor DESC;

--Fazendo consulta mostrando 4 registro
SELECT * FROM pecascomputador
LIMIT 4;

-- Criando Segunda tabela

CREATE TABLE pedidocliente (
    id_cliente INT(4) AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(255) NOT NULL,
    sobrenome VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    telefone VARCHAR(11) NOT NULL,
    cod_peca INT(4),
    FOREIGN KEY (cod_peca)
        REFERENCES pecascomputador(id_pecas)
);

-- Inserindo dados na tabela

INSERT INTO pedidocliente (
    nome,
    sobrenome,
    email,
    telefone,
    cod_peca
) VALUES
('Ana','Silva','ana.silva@email.com','11988887777',1),
('Carlos','Souza','carlos.souza@email.com','11999998888',3),
('Mariana', 'Oliveira', 'mariana.oliveira@email.com', '11977776666', 8),
('João', 'Pereira', 'joao.pereira@email.com', '11966665555', 10),
('Fernanda', 'Costa', 'fernanda.consta@email.com', '11955554444', 4);

-- Utilizando INNER JOIN para mostra um resultado
SELECT * FROM pecascomputador
JOIN pedidocliente
ON pecascomputador.id_pecas = pedidocliente.cod_peca
WHERE pedidocliente.id_cliente = 1;

-- INNER JOIN COM ORDER BY DESC
SELECT nome_da_peca, valor, cod_peca
FROM pecascomputador
JOIN pedidocliente
ON pecascomputador.id_pecas = pedidocliente.cod_peca
ORDER BY valor DESC;

--Criando um novo usuário no banco de dados
CREATE USER 'usuario_lele'@'localhost'
IDENTIFIED BY 'senhalele';

--Concendendo permissão apenas e SELECT
GRANT SELECT
ON consertodolele.*
TO 'usuario_lele'@'localhost';

--Revogando a permissão de SELECT
REVOKE ALL PRIVILEGES
ON consertodolele.*
FROM 'usuario_lele'@'localhost';

-- Excluíndo usuário
DROP USER 'usuario_lele'@'localhost';