-- =========================================
-- Exemplo de Consultas Relacionais no SQL Server
-- =========================================

-- Criando tabelas
CREATE TABLE Clientes (
    ClienteID INT PRIMARY KEY,
    Nome NVARCHAR(100),
    Email NVARCHAR(100)
);

CREATE TABLE Pedidos (
    PedidoID INT PRIMARY KEY,
    ClienteID INT,
    DataPedido DATE,
    Valor DECIMAL(10,2),
    FOREIGN KEY (ClienteID) REFERENCES Clientes(ClienteID)
);

CREATE TABLE Produtos (
    ProdutoID INT PRIMARY KEY,
    NomeProduto NVARCHAR(100),
    Preco DECIMAL(10,2)
);

CREATE TABLE PedidoItens (
    PedidoID INT,
    ProdutoID INT,
    Quantidade INT,
    PRIMARY KEY (PedidoID, ProdutoID),
    FOREIGN KEY (PedidoID) REFERENCES Pedidos(PedidoID),
    FOREIGN KEY (ProdutoID) REFERENCES Produtos(ProdutoID)
);

-- Inserindo dados
INSERT INTO Clientes VALUES (1, 'João Silva', 'joao@email.com');
INSERT INTO Clientes VALUES (2, 'Maria Santos', 'maria@email.com');
INSERT INTO Clientes VALUES (3, 'Carlos Lima', 'carlos@email.com');

INSERT INTO Pedidos VALUES (101, 1, '2026-01-05', 150.00);
INSERT INTO Pedidos VALUES (102, 1, '2026-01-10', 200.00);
INSERT INTO Pedidos VALUES (103, 2, '2026-01-12', 300.00);

INSERT INTO Produtos VALUES (1, 'Teclado', 100.00);
INSERT INTO Produtos VALUES (2, 'Mouse', 50.00);
INSERT INTO Produtos VALUES (3, 'Monitor', 500.00);

INSERT INTO PedidoItens VALUES (101, 1, 1);
INSERT INTO PedidoItens VALUES (101, 2, 2);
INSERT INTO PedidoItens VALUES (102, 3, 1);
INSERT INTO PedidoItens VALUES (103, 1, 1);
INSERT INTO PedidoItens VALUES (103, 3, 1);

-- =========================================
-- Consultas Relacionais
-- =========================================

-- 1. INNER JOIN: Clientes com pedidos
SELECT c.Nome, p.PedidoID, p.DataPedido, p.Valor
FROM Clientes c
INNER JOIN Pedidos p ON c.ClienteID = p.ClienteID;

-- 2. LEFT JOIN: Todos os clientes, mostrando pedidos se existirem
SELECT c.Nome, p.PedidoID, p.DataPedido, p.Valor
FROM Clientes c
LEFT JOIN Pedidos p ON c.ClienteID = p.ClienteID;

-- 3. JOIN múltiplo: Itens do pedido com cliente e produto
SELECT c.Nome, p.PedidoID, pr.NomeProduto, pi.Quantidade, pr.Preco
FROM PedidoItens pi
INNER JOIN Pedidos p ON pi.PedidoID = p.PedidoID
INNER JOIN Clientes c ON p.ClienteID = c.ClienteID
INNER JOIN Produtos pr ON pi.ProdutoID = pr.ProdutoID;

-- 4. Agregação: Total de pedidos por cliente
SELECT c.Nome, COUNT(p.PedidoID) AS TotalPedidos, SUM(p.Valor) AS ValorTotal
FROM Clientes c
LEFT JOIN Pedidos p ON c.ClienteID = p.ClienteID
GROUP BY c.Nome
ORDER BY ValorTotal DESC;

-- 5. Subquery: Clientes que fizeram pedidos acima de 200
SELECT Nome
FROM Clientes
WHERE ClienteID IN (
    SELECT ClienteID
    FROM Pedidos
    WHERE Valor > 200
);

-- 6. Filtrando com WHERE e ORDER BY
SELECT c.Nome, p.PedidoID, p.DataPedido
FROM Clientes c
INNER JOIN Pedidos p ON c.ClienteID = p.ClienteID
WHERE p.DataPedido >= '2026-01-10'
ORDER BY p.DataPedido DESC;
