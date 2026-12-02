-- Finalidade: criar os bancos e o usuário do laboratório (comandos da aula 07 - Criar bancos e usuário no MySQL).
-- Execute com uma conta administrativa (phpMyAdmin → aba SQL, ou cliente mysql).
-- Troque SUA_SENHA_SEGURA por uma senha forte antes de executar. Não grave a senha real neste arquivo.

-- Passo 1: um banco para cada versão, para não misturar os dados dos experimentos.
CREATE DATABASE IF NOT EXISTS restaurante_soap
CHARACTER SET utf8mb4
COLLATE utf8mb4_unicode_ci;

CREATE DATABASE IF NOT EXISTS restaurante_rest
CHARACTER SET utf8mb4
COLLATE utf8mb4_unicode_ci;

-- Passo 2: usuário específico das aplicações (não use root).
CREATE USER 'restaurante'@'localhost'
IDENTIFIED BY 'SUA_SENHA_SEGURA';

-- Passo 3: permissões nos dois bancos (inclui CREATE/ALTER/INDEX/REFERENCES para as migrações Flyway).
GRANT SELECT, INSERT, UPDATE, DELETE,
CREATE, ALTER, INDEX, REFERENCES
ON restaurante_soap.*
TO 'restaurante'@'localhost';

GRANT SELECT, INSERT, UPDATE, DELETE,
CREATE, ALTER, INDEX, REFERENCES
ON restaurante_rest.*
TO 'restaurante'@'localhost';

-- Passo 4: conferência.
SHOW DATABASES;
SHOW GRANTS FOR 'restaurante'@'localhost';
