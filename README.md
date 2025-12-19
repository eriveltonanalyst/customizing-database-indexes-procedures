# Personalizando Banco de Dados com Índices e Procedures

## 📌 Descrição do Projeto
Este projeto tem como objetivo demonstrar a **personalização e otimização de um banco de dados relacional** por meio da criação de **índices estratégicos** e **procedures armazenadas** para manipulação de dados.

O projeto está dividido em duas partes:
- **Parte 1:** Criação de índices com foco em performance de consultas
- **Parte 2:** Criação de procedures utilizando estruturas condicionais para inserção, atualização e remoção de dados

O desenvolvimento foi realizado como parte de um desafio da plataforma DIO.

---

## 🎯 Objetivos
- Otimizar consultas SQL utilizando índices
- Justificar a criação dos índices com base em uso e relevância dos dados
- Criar queries analíticas para responder perguntas de negócio
- Implementar procedures com controle de fluxo (IF / CASE)
- Manipular dados em diferentes contextos (Company, Universidade e E-commerce)

---

# 🔹 PARTE 1 — ÍNDICES EM BANCO DE DADOS (CENÁRIO COMPANY)

## 🧠 Contexto
O banco de dados representa uma empresa com departamentos e funcionários distribuídos por cidades. Algumas consultas são executadas com alta frequência e precisam de melhor desempenho.

---

## ❓ Perguntas de Negócio
- Qual o departamento com maior número de pessoas?
- Quais são os departamentos por cidade?
- Qual a relação de empregados por departamento?

---

## 📌 Estratégia de Índices
Os índices foram criados considerando:
- Colunas frequentemente utilizadas em **JOIN**
- Colunas utilizadas em **GROUP BY** e **WHERE**
- Dados relevantes para análise organizacional

Foram evitados índices desnecessários para não impactar negativamente operações de escrita.

---

# 🔹 PARTE 2 — PROCEDURES PARA MANIPULAÇÃO DE DADOS

## 🧠 Contexto
Foram criadas procedures com uma **variável de controle** responsável por definir a ação a ser executada:
- 1 → SELECT
- 2 → INSERT
- 3 → UPDATE
- 4 → DELETE

As procedures foram implementadas para dois cenários:
- Universidade
- E-commerce

---

## 🛠️ Tecnologias e Conceitos
- SQL
- Índices (BTREE)
- Stored Procedures
- IF / CASE
- Controle de Fluxo
- Performance de Consultas
