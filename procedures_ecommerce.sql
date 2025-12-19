CREATE DATABASE ecommerce_proc;
USE ecommerce_proc;

CREATE TABLE produto (
    id_produto INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100),
    preco DECIMAL(10,2)
);

DELIMITER $$

CREATE PROCEDURE sp_produto (
    IN opcao INT,
    IN p_id INT,
    IN p_nome VARCHAR(100),
    IN p_preco DECIMAL(10,2)
)
BEGIN
    CASE
        WHEN opcao = 1 THEN
            SELECT * FROM produto;
        WHEN opcao = 2 THEN
            INSERT INTO produto (nome, preco)
            VALUES (p_nome, p_preco);
        WHEN opcao = 3 THEN
            UPDATE produto
            SET nome = p_nome, preco = p_preco
            WHERE id_produto = p_id;
        WHEN opcao = 4 THEN
            DELETE FROM produto
            WHERE id_produto = p_id;
    END CASE;
END $$

DELIMITER ;
