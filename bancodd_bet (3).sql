-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Tempo de geração: 09/02/2026 às 01:52
-- Versão do servidor: 10.4.32-MariaDB
-- Versão do PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Banco de dados: `db_bet`
--

-- --------------------------------------------------------

--
-- Estrutura para tabela `admin`
--

CREATE TABLE `admin` (
  `id` int(11) NOT NULL,
  `nome` varchar(50) NOT NULL,
  `cpf` varchar(11) NOT NULL,
  `email` varchar(100) NOT NULL,
  `senha` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `admin`
--

INSERT INTO `admin` (`id`, `nome`, `cpf`, `email`, `senha`) VALUES
(1, 'root', '11122233355', 'root@gmail.com', 'root');

-- --------------------------------------------------------

--
-- Estrutura para tabela `aposta`
--

CREATE TABLE `aposta` (
  `id` int(11) NOT NULL,
  `id_usuario` int(11) NOT NULL,
  `valor` decimal(10,2) NOT NULL,
  `palpite` enum('TIME_CASA','EMPATE','TIME_FORA') NOT NULL,
  `odd` decimal(5,2) NOT NULL,
  `retorno` decimal(10,2) DEFAULT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'PENDENTE',
  `criada` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `aposta`
--

INSERT INTO `aposta` (`id`, `id_usuario`, `valor`, `palpite`, `odd`, `retorno`, `status`, `criada`) VALUES
(1, 1, 20.00, 'EMPATE', 3.00, 60.00, '', '2026-02-07 09:38:56'),
(2, 1, 20.00, 'EMPATE', 3.00, 60.00, '', '2026-02-07 09:39:01'),
(3, 1, 25.00, 'EMPATE', 3.00, 75.00, '', '2026-02-07 09:39:06'),
(4, 1, 5.00, 'EMPATE', 1.00, 5.00, '', '2026-02-07 09:49:17'),
(5, 1, 3.00, 'EMPATE', 3.00, 9.00, '', '2026-02-07 09:49:26'),
(6, 3, 5.00, 'EMPATE', 4.00, 20.00, '', '2026-02-07 18:37:07'),
(7, 3, 5.00, '', 3.00, 15.00, '', '2026-02-07 18:38:54'),
(8, 3, 5.00, '', 2.00, 10.00, '', '2026-02-07 18:38:57'),
(9, 3, 5.00, '', 2.00, 10.00, '', '2026-02-07 18:40:31'),
(10, 3, 5.00, 'EMPATE', 4.00, 20.00, '', '2026-02-07 18:40:36'),
(11, 3, 2.00, '', 1.40, 2.80, '', '2026-02-07 18:54:47'),
(12, 3, 5.00, '', 2.00, 10.00, '', '2026-02-07 19:16:09'),
(13, 3, 5.00, '', 2.00, 10.00, '', '2026-02-07 19:21:38'),
(14, 3, 5.00, 'EMPATE', 4.00, 20.00, 'GANHOU', '2026-02-07 19:27:02'),
(15, 3, 20.00, 'EMPATE', 1.00, 20.00, '', '2026-02-07 19:31:13'),
(16, 3, 15.00, '', 1.10, 16.50, '', '2026-02-07 23:40:53'),
(17, 3, 10.00, 'EMPATE', 3.50, 35.00, '', '2026-02-08 00:13:40'),
(18, 3, 20.00, 'EMPATE', 3.20, 64.00, '', '2026-02-08 02:16:00'),
(19, 1, 7.00, '', 2.05, 14.35, 'PENDENTE', '2026-02-08 02:50:52'),
(20, 3, 10.00, 'TIME_FORA', 2.80, 28.00, 'PERDEU', '2026-02-08 09:38:08'),
(21, 1, 10.00, 'TIME_CASA', 2.30, 23.00, 'GANHOU', '2026-02-08 09:39:03'),
(22, 3, 10.00, 'TIME_FORA', 2.40, 24.00, 'GANHOU', '2026-02-08 10:11:38'),
(23, 3, 4.00, 'EMPATE', 3.50, 14.00, 'GANHOU', '2026-02-08 21:49:47');

-- --------------------------------------------------------

--
-- Estrutura para tabela `apostas_jogador`
--

CREATE TABLE `apostas_jogador` (
  `id` int(11) NOT NULL,
  `id_usuario` int(11) NOT NULL,
  `id_jogo` int(11) NOT NULL,
  `id_jogador` int(11) NOT NULL,
  `gols` int(11) NOT NULL,
  `odd` decimal(5,2) NOT NULL,
  `valor` decimal(10,2) NOT NULL,
  `retorno` decimal(10,2) DEFAULT NULL,
  `status` enum('PENDENTE','GANHOU','PERDEU') DEFAULT 'PENDENTE',
  `criada` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `categorias_jogos`
--

CREATE TABLE `categorias_jogos` (
  `id` int(11) NOT NULL,
  `nome` varchar(50) NOT NULL,
  `criada` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `categorias_jogos`
--

INSERT INTO `categorias_jogos` (`id`, `nome`, `criada`) VALUES
(1, 'Futebol', '2026-02-07 09:08:05'),
(2, 'Basquete', '2026-02-07 09:08:05');

-- --------------------------------------------------------

--
-- Estrutura para tabela `jogadores`
--

CREATE TABLE `jogadores` (
  `id` int(11) NOT NULL,
  `nome` varchar(50) NOT NULL,
  `time` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `jogos`
--

CREATE TABLE `jogos` (
  `id` int(11) NOT NULL,
  `id_categoria` int(11) NOT NULL,
  `time_casa` varchar(30) NOT NULL,
  `time_fora` varchar(30) NOT NULL,
  `data_jogo` datetime NOT NULL,
  `odd_casa` decimal(5,2) NOT NULL,
  `odd_empate` decimal(5,2) NOT NULL,
  `odd_fora` decimal(5,2) NOT NULL,
  `status` enum('ABERTO','FECHADO','FINALIZADO') DEFAULT 'ABERTO',
  `resultado` enum('TIME_CASA','EMPATE','TIME_FORA') DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `jogos`
--

INSERT INTO `jogos` (`id`, `id_categoria`, `time_casa`, `time_fora`, `data_jogo`, `odd_casa`, `odd_empate`, `odd_fora`, `status`, `resultado`) VALUES
(8, 1, 'flamengo', 'america', '2026-02-14 08:00:00', 2.00, 4.00, 3.00, 'FINALIZADO', 'EMPATE'),
(11, 2, 'Corinthians', 'Vasco da Gama', '2026-04-22 22:00:00', 1.10, 1.50, 1.40, 'FINALIZADO', 'EMPATE'),
(13, 2, 'Lakers', 'Warriors', '2026-05-30 22:00:00', 1.20, 3.50, 1.35, 'FINALIZADO', 'EMPATE'),
(14, 1, 'Flamengo', 'Palmeiras', '2026-02-15 16:00:00', 1.85, 3.20, 2.10, 'FINALIZADO', 'EMPATE'),
(15, 1, 'Corinthians', 'São Paulo', '2026-02-17 00:30:00', 2.30, 3.10, 2.80, 'FINALIZADO', 'TIME_CASA'),
(16, 1, 'Real Madrid', 'Barcelona', '2026-02-17 17:00:00', 2.00, 3.50, 2.40, 'FINALIZADO', 'EMPATE'),
(17, 1, 'Manchester City', 'Liverpool', '2026-02-18 16:45:00', 1.70, 3.60, 2.90, 'ABERTO', NULL),
(18, 2, 'Lakers', 'Warriors', '2026-02-16 00:00:00', 1.75, 0.00, 2.05, 'FINALIZADO', ''),
(19, 2, 'Celtics', 'Bulls', '2026-02-16 20:30:00', 1.60, 0.00, 2.40, 'FINALIZADO', 'TIME_FORA'),
(20, 2, 'Nets', 'Heat', '2026-02-17 22:00:00', 1.90, 0.00, 1.95, 'ABERTO', NULL),
(21, 2, 'Suns', 'Mavericks', '2026-02-18 21:30:00', 1.80, 0.00, 2.10, 'ABERTO', NULL);

-- --------------------------------------------------------

--
-- Estrutura para tabela `jogos_aposta`
--

CREATE TABLE `jogos_aposta` (
  `id_aposta` int(11) NOT NULL,
  `id_jogo` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `jogos_aposta`
--

INSERT INTO `jogos_aposta` (`id_aposta`, `id_jogo`) VALUES
(14, 8),
(15, 10),
(16, 11),
(17, 13),
(18, 14),
(19, 18),
(20, 15),
(21, 15),
(22, 19),
(23, 16);

-- --------------------------------------------------------

--
-- Estrutura para tabela `transacoes`
--

CREATE TABLE `transacoes` (
  `id` int(11) NOT NULL,
  `id_usuario` int(11) NOT NULL,
  `valor` decimal(10,2) NOT NULL,
  `descricao` varchar(50) DEFAULT NULL,
  `data` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `transacoes`
--

INSERT INTO `transacoes` (`id`, `id_usuario`, `valor`, `descricao`, `data`) VALUES
(1, 3, 20.00, 'Pagamento aposta ganha', '2026-02-08 02:08:14'),
(2, 1, 23.00, 'Prêmio aposta 21 | Jogo 15', '2026-02-08 10:09:14'),
(3, 3, 24.00, 'Prêmio aposta 22 | Jogo 19', '2026-02-08 10:12:16'),
(4, 3, 14.00, 'Prêmio aposta 23 | Jogo 16', '2026-02-08 21:50:51');

-- --------------------------------------------------------

--
-- Estrutura para tabela `usuario`
--

CREATE TABLE `usuario` (
  `id` int(11) NOT NULL,
  `cpf` varchar(11) NOT NULL,
  `nome` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `senha` varchar(100) NOT NULL,
  `saldo` decimal(10,2) DEFAULT 0.00
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `usuario`
--

INSERT INTO `usuario` (`id`, `cpf`, `nome`, `email`, `senha`, `saldo`) VALUES
(1, '11122233344', 'gusta', 'jose@gmail.com', '123', 113.00),
(3, '55522244424', 'beta', 'beta@gmail.com', '1234', 114.00);

--
-- Índices para tabelas despejadas
--

--
-- Índices de tabela `admin`
--
ALTER TABLE `admin`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `cpf` (`cpf`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Índices de tabela `aposta`
--
ALTER TABLE `aposta`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_usuario` (`id_usuario`);

--
-- Índices de tabela `apostas_jogador`
--
ALTER TABLE `apostas_jogador`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_usuario` (`id_usuario`),
  ADD KEY `id_jogo` (`id_jogo`),
  ADD KEY `id_jogador` (`id_jogador`);

--
-- Índices de tabela `categorias_jogos`
--
ALTER TABLE `categorias_jogos`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `jogadores`
--
ALTER TABLE `jogadores`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `jogos`
--
ALTER TABLE `jogos`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_categoria` (`id_categoria`);

--
-- Índices de tabela `jogos_aposta`
--
ALTER TABLE `jogos_aposta`
  ADD PRIMARY KEY (`id_aposta`,`id_jogo`),
  ADD KEY `id_jogo` (`id_jogo`);

--
-- Índices de tabela `transacoes`
--
ALTER TABLE `transacoes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_usuario` (`id_usuario`);

--
-- Índices de tabela `usuario`
--
ALTER TABLE `usuario`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `cpf` (`cpf`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT para tabelas despejadas
--

--
-- AUTO_INCREMENT de tabela `admin`
--
ALTER TABLE `admin`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de tabela `aposta`
--
ALTER TABLE `aposta`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;

--
-- AUTO_INCREMENT de tabela `apostas_jogador`
--
ALTER TABLE `apostas_jogador`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `categorias_jogos`
--
ALTER TABLE `categorias_jogos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT de tabela `jogadores`
--
ALTER TABLE `jogadores`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `jogos`
--
ALTER TABLE `jogos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT de tabela `transacoes`
--
ALTER TABLE `transacoes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de tabela `usuario`
--
ALTER TABLE `usuario`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Restrições para tabelas despejadas
--

--
-- Restrições para tabelas `aposta`
--
ALTER TABLE `aposta`
  ADD CONSTRAINT `aposta_ibfk_1` FOREIGN KEY (`id_usuario`) REFERENCES `usuario` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
