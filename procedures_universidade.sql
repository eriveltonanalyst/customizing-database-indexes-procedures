CREATE DATABASE universidade;
USE universidade;

CREATE TABLE aluno (
    id_aluno INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100),
    curso VARCHAR(100)
);

DELIMITER $$

CREATE PROCEDURE sp_aluno (
    IN opcao INT,
    IN p_id INT,
    IN p_nome VARCHAR(100),
    IN p_curso VARCHAR(100)
)
BEGIN
    IF opcao = 1 THEN
        SELECT * FROM aluno;
    ELSEIF opcao = 2 THEN
        INSERT INTO aluno (nome, curso)
        VALUES (p_nome, p_curso);
    ELSEIF opcao = 3 THEN
        UPDATE aluno
        SET nome = p_nome, curso = p_curso
        WHERE id_aluno = p_id;
    ELSEIF opcao = 4 THEN
        DELETE FROM aluno
        WHERE id_aluno = p_id;
    END IF;
END $$

DELIMITER ;
