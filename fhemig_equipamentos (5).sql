-- phpMyAdmin SQL Dump
-- version 5.2.1deb3
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Tempo de geração: 14/10/2025 às 00:59
-- Versão do servidor: 8.0.43-0ubuntu0.24.04.2
-- Versão do PHP: 8.3.6

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Banco de dados: `fhemig_equipamentos`
--

-- --------------------------------------------------------

--
-- Estrutura para tabela `alertas_garantia`
--

CREATE TABLE `alertas_garantia` (
  `id` int NOT NULL,
  `garantia_id` int NOT NULL,
  `tipo_alerta` enum('Lembrete','Atrasado','Retorno próximo') NOT NULL,
  `mensagem` text NOT NULL,
  `data_alerta` date NOT NULL,
  `enviado` tinyint(1) DEFAULT '0',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `equipamentos_novos`
--

CREATE TABLE `equipamentos_novos` (
  `id` int NOT NULL,
  `patrimony_number` varchar(8) NOT NULL,
  `serial_number` varchar(100) DEFAULT NULL,
  `setor_id` int NOT NULL,
  `data_aquisicao` date DEFAULT NULL,
  `observacoes` text,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `marca` varchar(100) DEFAULT NULL,
  `modelo` varchar(100) DEFAULT NULL,
  `unidade_id` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `equipments`
--

CREATE TABLE `equipments` (
  `patrimony_number` varchar(8) NOT NULL,
  `transfer_id` int NOT NULL,
  `description` varchar(255) NOT NULL,
  `brand_model` varchar(100) DEFAULT NULL,
  `serial_number` varchar(100) DEFAULT NULL,
  `equipment_condition` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Despejando dados para a tabela `equipments`
--

INSERT INTO `equipments` (`patrimony_number`, `transfer_id`, `description`, `brand_model`, `serial_number`, `equipment_condition`) VALUES
('21888124', 1, 'ESTABILIZADOR', 'SMS', '-', 'USADO');

-- --------------------------------------------------------

--
-- Estrutura para tabela `garantias`
--

CREATE TABLE `garantias` (
  `id` int NOT NULL,
  `patrimony_number` varchar(8) NOT NULL,
  `equipamento` varchar(255) NOT NULL,
  `problema` text NOT NULL,
  `data_envio` date NOT NULL,
  `data_retorno_prevista` date NOT NULL,
  `data_retorno_efetivo` date DEFAULT NULL,
  `fornecedor` varchar(255) NOT NULL,
  `numero_nota_fiscal` varchar(100) DEFAULT NULL,
  `numero_rastreio` varchar(100) DEFAULT NULL,
  `status` enum('Enviado','Em conserto','Devolvido','Cancelado') DEFAULT 'Enviado',
  `observacoes` text,
  `user_id` int NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `unidade_id` int DEFAULT NULL,
  `setor_id` int DEFAULT NULL,
  `nota_fiscal_garantia` varchar(255) DEFAULT NULL,
  `nota_recolhimento` varchar(255) DEFAULT NULL,
  `nota_entrega` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Despejando dados para a tabela `garantias`
--

INSERT INTO `garantias` (`id`, `patrimony_number`, `equipamento`, `problema`, `data_envio`, `data_retorno_prevista`, `data_retorno_efetivo`, `fornecedor`, `numero_nota_fiscal`, `numero_rastreio`, `status`, `observacoes`, `user_id`, `created_at`, `updated_at`, `unidade_id`, `setor_id`, `nota_fiscal_garantia`, `nota_recolhimento`, `nota_entrega`) VALUES
(3, '21888124', 'ESTABILIZADOR', 'EQUIPAMENTO NÃO LIGA', '2025-09-12', '2025-10-06', '2025-10-13', 'CR ENERGIA', '1450452004', '9865784', 'Enviado', NULL, 2, '2025-09-13 02:26:36', '2025-10-03 02:58:30', 2, 2, '3_nota_fiscal_6dde898f.pdf', '3_recolhimento_cfac3a4a.pdf', '3_entrega_c8328b67.pdf');

-- --------------------------------------------------------

--
-- Estrutura para tabela `glicosimetros`
--

CREATE TABLE `glicosimetros` (
  `id` int NOT NULL,
  `ip` varchar(15) NOT NULL,
  `nomenclatura` varchar(100) NOT NULL,
  `setor_id` int NOT NULL,
  `marca` varchar(50) DEFAULT NULL,
  `modelo` varchar(50) DEFAULT NULL,
  `status` enum('Ativo','Inativo','Manutenção') DEFAULT 'Ativo',
  `ultima_calibracao` date DEFAULT NULL,
  `proxima_calibracao` date DEFAULT NULL,
  `observacoes` text,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `impressoras`
--

CREATE TABLE `impressoras` (
  `id` int NOT NULL,
  `setor_id` int NOT NULL,
  `ip` varchar(15) NOT NULL,
  `serial_number` varchar(100) DEFAULT NULL,
  `marca` varchar(50) NOT NULL,
  `modelo` varchar(50) NOT NULL,
  `tipo` enum('Laser','Jato de Tinta','Multifuncional','Matricial') NOT NULL,
  `status` enum('Ativa','Inativa','Manutenção') DEFAULT 'Ativa',
  `ultima_manutencao` date DEFAULT NULL,
  `proxima_manutencao` date DEFAULT NULL,
  `observacoes` text,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Despejando dados para a tabela `impressoras`
--

INSERT INTO `impressoras` (`id`, `setor_id`, `ip`, `serial_number`, `marca`, `modelo`, `tipo`, `status`, `ultima_manutencao`, `proxima_manutencao`, `observacoes`, `created_at`, `updated_at`) VALUES
(1, 2, '10.14.102.217', 'BRSD56TOC', 'HP', 'E256D', 'Multifuncional', 'Ativa', NULL, NULL, NULL, '2025-09-16 03:51:01', '2025-09-16 03:51:01'),
(2, 3, '10.14.101.104', 'BRBSD049C', 'HP', 'E256B', 'Multifuncional', 'Ativa', '2025-09-11', NULL, NULL, '2025-09-17 03:07:13', '2025-10-03 02:44:45');

-- --------------------------------------------------------

--
-- Estrutura para tabela `laudos`
--

CREATE TABLE `laudos` (
  `id` int NOT NULL,
  `patrimony_number` varchar(8) NOT NULL,
  `origin_sector` varchar(255) NOT NULL,
  `equipment_description` varchar(255) NOT NULL,
  `destination_sector` varchar(255) NOT NULL,
  `unit_id` int NOT NULL,
  `sei_id` int DEFAULT NULL,
  `user_id` int NOT NULL,
  `user_name` varchar(255) NOT NULL,
  `user_role` varchar(50) NOT NULL,
  `created_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Despejando dados para a tabela `laudos`
--

INSERT INTO `laudos` (`id`, `patrimony_number`, `origin_sector`, `equipment_description`, `destination_sector`, `unit_id`, `sei_id`, `user_id`, `user_name`, `user_role`, `created_at`) VALUES
(1, '21888124', 'LABORATORIO', 'ESTABILIZADOR SMS', 'PATRIMÔNIO', 2, 1, 2, 'GUSTAVO CASTELO BRANCO AVELAR', 'Técnico', '2025-09-05 00:25:18');

-- --------------------------------------------------------

--
-- Estrutura para tabela `nomenclaturas_setores`
--

CREATE TABLE `nomenclaturas_setores` (
  `id` int NOT NULL,
  `codigo` varchar(20) NOT NULL,
  `descricao` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Despejando dados para a tabela `nomenclaturas_setores`
--

INSERT INTO `nomenclaturas_setores` (`id`, `codigo`, `descricao`, `created_at`, `updated_at`) VALUES
(1, 'NR', 'NÚCLEO DE RISCO', '2025-09-02 02:32:23', '2025-09-02 02:32:23'),
(2, 'TI', 'TECNOLOGIA DA INFORMAÇÃO', '2025-09-02 02:32:42', '2025-09-02 02:32:42'),
(3, 'HOT', 'HOTELARIA', '2025-09-02 02:33:10', '2025-09-02 02:33:10'),
(4, 'UPEU', 'UNIDADE PEDIÁTRICA DE URGÊNCIA', '2025-09-02 02:33:56', '2025-09-02 02:33:56'),
(5, 'FAR', 'FARMÁCIA', '2025-09-02 02:34:11', '2025-09-02 02:34:11'),
(6, 'CTI', 'CENTRO DE TERAPIA INTENSIVA', '2025-09-02 02:34:30', '2025-09-02 02:34:30'),
(7, 'UAP', 'UNIDADE DE APOIO AO PACIENTE', '2025-09-02 02:34:49', '2025-09-02 02:34:49'),
(8, 'SS', 'SERVIÇO SOCIAL', '2025-09-02 02:35:06', '2025-09-02 02:35:06'),
(9, 'FISIO', 'FISIOTERAPIA', '2025-09-02 02:35:25', '2025-09-02 02:35:25'),
(10, 'CPAC', 'COORDENAÇÃO DE PLANEJAMENTO AQUISIÇÕES E CONTRATAÇÕES', '2025-09-02 02:35:55', '2025-09-02 02:35:55'),
(11, 'ARQ', 'ARQUIVO', '2025-09-02 02:36:07', '2025-09-02 02:36:07'),
(12, 'CCIH', 'NÚCLEO DE EPIDEMIOLOGIA', '2025-09-02 02:36:40', '2025-09-02 02:36:40'),
(13, 'SSP', 'SERVIÇO DE SUPRIMENTO E PATRIMÔNIO', '2025-09-02 02:38:04', '2025-09-02 02:38:04'),
(14, 'UDC', 'UNIDADE DE DOENÇAS COMPLEXAS', '2025-09-02 02:38:28', '2025-09-02 02:38:28'),
(15, 'UDR', 'UNIDADE DE DOENÇAS RARAS', '2025-09-02 02:38:46', '2025-09-02 02:38:46'),
(16, 'GAD', 'GERÊNCIA ADMINISTRATIVA', '2025-09-02 02:39:10', '2025-09-02 02:39:10'),
(17, 'GASS', 'GERÊNCIA ASSISTÊNCIAL', '2025-09-02 02:39:24', '2025-09-02 02:39:24'),
(18, 'UADT', 'UNIDADE DE APOIO DIAGNOSTICO TERAPÊUTICA', '2025-09-02 02:40:02', '2025-09-02 02:40:02'),
(19, 'UI ', 'UNIDADE DE INTERNAÇÃO', '2025-09-02 02:40:16', '2025-09-02 02:40:16'),
(20, 'RAIO X', 'UNIDADE DE RAIO X', '2025-09-02 02:40:38', '2025-09-02 02:40:38'),
(21, 'FAT', 'FATURAMENTO', '2025-09-02 02:40:53', '2025-09-02 02:40:53'),
(22, 'URG', 'URGÊNCIA', '2025-09-02 02:41:43', '2025-09-02 02:41:43'),
(23, 'BIBLI', 'BIBLIOTECA', '2025-09-02 02:42:11', '2025-09-02 02:42:11'),
(24, 'BRINQ', 'BRINQUEDOTECA', '2025-09-02 02:42:24', '2025-09-02 02:42:24'),
(25, 'COREME', 'COORDENAÇÃO RESIDÊNCIA MÉDICA', '2025-09-02 02:42:54', '2025-09-02 02:42:54'),
(26, 'DOM', 'DOMICILIAR - APOIO AO PACIENTE NA RESIDÊNCIA', '2025-09-02 02:43:34', '2025-09-20 03:42:01'),
(27, 'ENF', 'ENFERMARIAS', '2025-09-02 02:43:47', '2025-09-02 02:43:47'),
(28, 'UCAS', 'CENTRAL DE INTERNAÇÃO', '2025-09-02 02:44:19', '2025-09-02 02:44:19'),
(29, 'NEP', 'NÚCLEO DE ENSINO E PESQUISA', '2025-09-02 02:44:35', '2025-09-02 02:44:35'),
(30, 'LAB', 'LABORATÓRIO', '2025-09-02 02:44:48', '2025-09-02 02:44:48'),
(31, 'MAN', 'MANUTENÇÃO', '2025-09-02 02:45:03', '2025-10-14 03:43:17'),
(32, 'OUV', 'OUVIDORIA', '2025-09-02 02:45:18', '2025-09-02 02:45:18'),
(33, 'RESMED', 'RESIDÊNCIA MÉDICA', '2025-09-02 02:45:42', '2025-09-02 02:45:42'),
(34, 'SEMI', 'SEMI INTERNAÇÃO - URGÊNCIA', '2025-09-02 02:46:15', '2025-09-02 02:46:15'),
(35, 'SND', 'SERVIÇO DE NUTRIÇÃO E DIETÉTICA', '2025-09-02 02:46:36', '2025-09-02 02:46:36'),
(36, 'ROUP', 'ROUPARIA', '2025-09-02 02:46:50', '2025-09-02 02:46:50'),
(37, 'MMH', 'FARMÁCIA - ALMOXARIFADO MATERIAL MÉDICO HOSPITALAR', '2025-09-02 02:47:32', '2025-09-02 02:47:32'),
(38, 'DIR', 'DIRETORIA', '2025-09-12 03:06:10', '2025-09-12 03:06:10'),
(39, 'ARS', 'ARSENAL', '2025-09-12 03:07:40', '2025-09-12 03:07:40'),
(40, 'FARURG', 'FARMÁCIA URGÊNCIA', '2025-09-30 02:01:18', '2025-09-30 02:01:18'),
(41, 'FARCAF', 'FARMÁCIA CAF', '2025-09-30 02:01:43', '2025-09-30 02:01:43'),
(42, 'FARFCT', 'FARMACOTÉCNICA', '2025-09-30 02:02:17', '2025-09-30 02:02:17'),
(43, 'FARMMH', 'FARMÁCIA MATERIAL MÉDICO HOSPITALAR', '2025-09-30 02:03:03', '2025-09-30 02:03:03'),
(44, 'FARCTI', 'FARMÁCIA CTI', '2025-09-30 02:03:45', '2025-09-30 02:03:45'),
(45, 'AMB', 'AMBULATÓRIO', '2025-09-30 02:17:14', '2025-09-30 02:17:14'),
(46, 'MULTI', 'SALA MULTI - 3º ANDAR ', '2025-10-01 00:16:15', '2025-10-01 00:16:15');

-- --------------------------------------------------------

--
-- Estrutura para tabela `pendencias_movimentacao`
--

CREATE TABLE `pendencias_movimentacao` (
  `id` int NOT NULL,
  `descricao` varchar(500) NOT NULL,
  `data_movimentacao` date NOT NULL,
  `data_registro` datetime DEFAULT CURRENT_TIMESTAMP,
  `setor` varchar(100) NOT NULL,
  `responsavel` varchar(100) NOT NULL,
  `observacoes` text,
  `regularizado` tinyint(1) DEFAULT '0',
  `user_id` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Despejando dados para a tabela `pendencias_movimentacao`
--

INSERT INTO `pendencias_movimentacao` (`id`, `descricao`, `data_movimentacao`, `data_registro`, `setor`, `responsavel`, `observacoes`, `regularizado`, `user_id`) VALUES
(2, 'ENVIAR EMAIL PARA INSTALAÇÃO DE ESTABILIZADOR E COMPUTADOR INSTALADOS NO NEP', '2025-09-28', '2025-09-29 22:59:19', 'NEP', 'DANIELA BRAICO', NULL, 1, 2),
(3, 'FOI INSTALADO COMPUTADOR NA SALA DE SIMULAÇÃO MAS NÃO FOI ENVIADO EMAIL PARA SER FEITO SEI PARA O SETOR', '2025-09-29', '2025-09-30 00:18:21', 'NEP', 'DANIELA BRAICO', NULL, 1, 2);

-- --------------------------------------------------------

--
-- Estrutura para tabela `sei_records`
--

CREATE TABLE `sei_records` (
  `id` int NOT NULL,
  `sei_number` varchar(100) NOT NULL,
  `coordinator_name` varchar(255) NOT NULL,
  `location` varchar(255) NOT NULL,
  `cost_center` varchar(100) NOT NULL,
  `creator_id` int NOT NULL,
  `created_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Despejando dados para a tabela `sei_records`
--

INSERT INTO `sei_records` (`id`, `sei_number`, `coordinator_name`, `location`, `cost_center`, `creator_id`, `created_at`) VALUES
(1, 'CHU/GADT/LAB/CDA', 'CAROLINA MALAQUIAS RODRIGUES', 'LABORATORIO', '-', 1, '2025-08-31 01:18:35'),
(2, 'FHEMIG/CHU/GEM', 'CRISTIANE CENACHI', 'GERENCIA MULTIDICIPLINAR', '-', 1, '2025-08-31 01:19:41'),
(3, 'FHEMIG/CHU/NEP/SECRETARIA', 'DANIELA BRAICO', 'NEP', '-', 1, '2025-08-31 01:20:36');

-- --------------------------------------------------------

--
-- Estrutura para tabela `setores`
--

CREATE TABLE `setores` (
  `id` int NOT NULL,
  `nome` varchar(100) NOT NULL,
  `nomenclatura_id` int DEFAULT NULL,
  `unidade_id` int NOT NULL,
  `responsavel` varchar(100) DEFAULT NULL,
  `telefone` varchar(20) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Despejando dados para a tabela `setores`
--

INSERT INTO `setores` (`id`, `nome`, `nomenclatura_id`, `unidade_id`, `responsavel`, `telefone`, `email`, `created_at`, `updated_at`) VALUES
(1, 'URGENCIA', 4, 2, 'PEDRO ZUPO CAMPOS', '3132399061', 'pedro.campos@fhemig.mg.gov.br', '2025-09-06 03:11:21', '2025-09-13 22:35:26'),
(2, 'TECNOLOGIA DA INFORMAÇÃO', 2, 2, 'MARCELO EUSTAQUIO CALDAS', '3132399236', 'marcelo.caldas@fhemig.mg.gov.br', '2025-09-06 03:16:09', '2025-09-13 22:31:55'),
(3, 'FARMACIA', 5, 2, 'MAISA APARECIDA GUATIMOSIM AZEVEDO', '3132399001', 'maisa.azevedo@fhemig.mg.gov.br', '2025-09-13 22:31:05', '2025-09-13 22:35:12'),
(4, 'HOTELARIA', 3, 2, 'VANIA', '3132399002', 'vania@fhemig.mg.gov.br', '2025-09-13 22:34:08', '2025-09-13 22:34:08'),
(5, 'CTI', 6, 2, 'NAYARA DOS SANTOS', '3132399003', 'clauger.neves@fhemig.mg.gov.br', '2025-09-13 22:37:06', '2025-10-13 04:06:46'),
(6, 'CONSULTÓRIO 9 A 15', 45, 2, 'DANIELLE', '3132399099', NULL, '2025-09-30 02:18:39', '2025-09-30 02:18:39');

-- --------------------------------------------------------

--
-- Estrutura para tabela `siads`
--

CREATE TABLE `siads` (
  `id` int NOT NULL,
  `ip` varchar(15) NOT NULL,
  `nomenclatura` varchar(100) NOT NULL,
  `placa_rede_antiga` varchar(50) DEFAULT NULL,
  `placa_rede_nova` varchar(50) DEFAULT NULL,
  `setor_id` int NOT NULL,
  `status` enum('Ativo','Inativo','Manutenção') DEFAULT 'Ativo',
  `observacoes` text,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `transfers`
--

CREATE TABLE `transfers` (
  `id` int NOT NULL,
  `transfer_number` varchar(20) NOT NULL,
  `date` datetime DEFAULT NULL,
  `movement_type` varchar(50) NOT NULL,
  `unit_id` int NOT NULL,
  `origin_sector` varchar(255) NOT NULL,
  `destination_sector` varchar(255) NOT NULL,
  `sender` varchar(255) NOT NULL,
  `receiver` varchar(255) NOT NULL,
  `observation` text,
  `creator_id` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Despejando dados para a tabela `transfers`
--

INSERT INTO `transfers` (`id`, `transfer_number`, `date`, `movement_type`, `unit_id`, `origin_sector`, `destination_sector`, `sender`, `receiver`, `observation`, `creator_id`) VALUES
(1, 'REC-000001', '2025-09-05 00:24:34', 'Retirada', 2, 'LABORATORIO', 'PATRIMONIO', 'CAROLINA', 'RODRIGO', '', 2);

-- --------------------------------------------------------

--
-- Estrutura para tabela `units`
--

CREATE TABLE `units` (
  `id` int NOT NULL,
  `code` varchar(10) NOT NULL,
  `description` varchar(255) NOT NULL,
  `created_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Despejando dados para a tabela `units`
--

INSERT INTO `units` (`id`, `code`, `description`, `created_at`) VALUES
(1, 'HJXXIII', 'HOSPITAL JOÃO XXIII', '2025-09-01 23:26:54'),
(2, 'HIJPII', 'HOSPITAL INFANTIL JOÃO PAULO II', '2025-09-01 23:27:15'),
(3, 'HMAL', 'HOSPITAL MARIA AMÉLIA LINS', '2025-09-01 23:27:33');

-- --------------------------------------------------------

--
-- Estrutura para tabela `users`
--

CREATE TABLE `users` (
  `id` int NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `masp` varchar(8) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` varchar(50) NOT NULL,
  `is_active` tinyint(1) DEFAULT NULL,
  `last_login` datetime DEFAULT NULL,
  `created_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Despejando dados para a tabela `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `masp`, `password`, `role`, `is_active`, `last_login`, `created_at`) VALUES
(1, 'Administrador', 'admin@hospital.com', '12345678', 'pbkdf2:sha256:600000$HbDITCl5XpgS9D7S$2c78ac7ed524325fb0c15fab38f3df23a9b22ac4a4b2175aeb0f5afb366b4721', 'Administrador', 1, '2025-10-14 00:45:44', '2025-08-30 23:41:25'),
(2, 'GUSTAVO CASTELO BRANCO AVELAR', 'gustavo.avelar@fhemig.mg.gov.br', '13330253', 'pbkdf2:sha256:600000$Ib8A8R5GE0gqXd17$2a0e92a51398ecec8510cf5d14fc414fd4473b8b584265e61a020dcdf5fb5e35', 'Técnico', 1, '2025-10-14 00:25:56', '2025-08-31 00:53:26'),
(3, 'MARCELO CALDAS', 'marcelo.caldas@fhemig.mg.gov.br', '89654123', 'pbkdf2:sha256:600000$vjZ3xyLk85g8TmJM$b42c2e110ba7d85d246fd6bbf1912dda9036119520f2471b60b4f00bc79294b1', 'Coordenador', 1, NULL, '2025-08-31 01:22:43'),
(4, 'LUCAS EDUARDO', 'lucas.eduardo@fhemig.mg.gov.br', '78965411', 'pbkdf2:sha256:600000$JTGKVRfskpYJnzee$4df7c3cc396fbc7a3abdb7f5407d2b49984a876b19bde7bd6210349aa6bef348', 'Analista de Rede', 1, '2025-10-02 23:52:24', '2025-10-02 23:47:21'),
(5, 'ARTHUR ANALISTA', 'arthur@fhemig.mg.gov.br', '45566321', 'pbkdf2:sha256:600000$K9zSTQeeFe7GrUbc$110d324c997db9f13d9981f2f5ce6c283f76b17aa35c1ac061feba65a2b4fd88', 'Analista de Rede', 1, '2025-10-14 00:44:37', '2025-10-11 01:18:07');

--
-- Índices para tabelas despejadas
--

--
-- Índices de tabela `alertas_garantia`
--
ALTER TABLE `alertas_garantia`
  ADD PRIMARY KEY (`id`),
  ADD KEY `garantia_id` (`garantia_id`);

--
-- Índices de tabela `equipamentos_novos`
--
ALTER TABLE `equipamentos_novos`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `patrimony_number` (`patrimony_number`),
  ADD KEY `setor_id` (`setor_id`),
  ADD KEY `fk_equipamentos_novos_unidade` (`unidade_id`);

--
-- Índices de tabela `equipments`
--
ALTER TABLE `equipments`
  ADD PRIMARY KEY (`patrimony_number`),
  ADD KEY `transfer_id` (`transfer_id`);

--
-- Índices de tabela `garantias`
--
ALTER TABLE `garantias`
  ADD PRIMARY KEY (`id`),
  ADD KEY `patrimony_number` (`patrimony_number`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `fk_garantias_unidade` (`unidade_id`),
  ADD KEY `fk_garantias_setor` (`setor_id`);

--
-- Índices de tabela `glicosimetros`
--
ALTER TABLE `glicosimetros`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `ip` (`ip`),
  ADD KEY `setor_id` (`setor_id`);

--
-- Índices de tabela `impressoras`
--
ALTER TABLE `impressoras`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `ip` (`ip`),
  ADD KEY `setor_id` (`setor_id`);

--
-- Índices de tabela `laudos`
--
ALTER TABLE `laudos`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `patrimony_number` (`patrimony_number`),
  ADD KEY `unit_id` (`unit_id`),
  ADD KEY `sei_id` (`sei_id`),
  ADD KEY `user_id` (`user_id`);

--
-- Índices de tabela `nomenclaturas_setores`
--
ALTER TABLE `nomenclaturas_setores`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `codigo` (`codigo`);

--
-- Índices de tabela `pendencias_movimentacao`
--
ALTER TABLE `pendencias_movimentacao`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Índices de tabela `sei_records`
--
ALTER TABLE `sei_records`
  ADD PRIMARY KEY (`id`),
  ADD KEY `creator_id` (`creator_id`);

--
-- Índices de tabela `setores`
--
ALTER TABLE `setores`
  ADD PRIMARY KEY (`id`),
  ADD KEY `nomenclatura_id` (`nomenclatura_id`),
  ADD KEY `unidade_id` (`unidade_id`);

--
-- Índices de tabela `siads`
--
ALTER TABLE `siads`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `ip` (`ip`),
  ADD KEY `setor_id` (`setor_id`);

--
-- Índices de tabela `transfers`
--
ALTER TABLE `transfers`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `transfer_number` (`transfer_number`),
  ADD KEY `unit_id` (`unit_id`),
  ADD KEY `creator_id` (`creator_id`);

--
-- Índices de tabela `units`
--
ALTER TABLE `units`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `code` (`code`);

--
-- Índices de tabela `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`),
  ADD UNIQUE KEY `masp` (`masp`);

--
-- AUTO_INCREMENT para tabelas despejadas
--

--
-- AUTO_INCREMENT de tabela `alertas_garantia`
--
ALTER TABLE `alertas_garantia`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `equipamentos_novos`
--
ALTER TABLE `equipamentos_novos`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `garantias`
--
ALTER TABLE `garantias`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de tabela `glicosimetros`
--
ALTER TABLE `glicosimetros`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `impressoras`
--
ALTER TABLE `impressoras`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT de tabela `laudos`
--
ALTER TABLE `laudos`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de tabela `nomenclaturas_setores`
--
ALTER TABLE `nomenclaturas_setores`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=47;

--
-- AUTO_INCREMENT de tabela `pendencias_movimentacao`
--
ALTER TABLE `pendencias_movimentacao`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de tabela `sei_records`
--
ALTER TABLE `sei_records`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de tabela `setores`
--
ALTER TABLE `setores`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT de tabela `siads`
--
ALTER TABLE `siads`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `transfers`
--
ALTER TABLE `transfers`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de tabela `units`
--
ALTER TABLE `units`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de tabela `users`
--
ALTER TABLE `users`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- Restrições para tabelas despejadas
--

--
-- Restrições para tabelas `alertas_garantia`
--
ALTER TABLE `alertas_garantia`
  ADD CONSTRAINT `alertas_garantia_ibfk_1` FOREIGN KEY (`garantia_id`) REFERENCES `garantias` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `equipamentos_novos`
--
ALTER TABLE `equipamentos_novos`
  ADD CONSTRAINT `equipamentos_novos_ibfk_1` FOREIGN KEY (`setor_id`) REFERENCES `setores` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_equipamentos_novos_unidade` FOREIGN KEY (`unidade_id`) REFERENCES `units` (`id`);

--
-- Restrições para tabelas `equipments`
--
ALTER TABLE `equipments`
  ADD CONSTRAINT `equipments_ibfk_1` FOREIGN KEY (`transfer_id`) REFERENCES `transfers` (`id`);

--
-- Restrições para tabelas `garantias`
--
ALTER TABLE `garantias`
  ADD CONSTRAINT `fk_garantias_setor` FOREIGN KEY (`setor_id`) REFERENCES `setores` (`id`),
  ADD CONSTRAINT `fk_garantias_unidade` FOREIGN KEY (`unidade_id`) REFERENCES `units` (`id`),
  ADD CONSTRAINT `garantias_ibfk_1` FOREIGN KEY (`patrimony_number`) REFERENCES `equipments` (`patrimony_number`) ON DELETE CASCADE,
  ADD CONSTRAINT `garantias_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `glicosimetros`
--
ALTER TABLE `glicosimetros`
  ADD CONSTRAINT `glicosimetros_ibfk_1` FOREIGN KEY (`setor_id`) REFERENCES `setores` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `impressoras`
--
ALTER TABLE `impressoras`
  ADD CONSTRAINT `impressoras_ibfk_1` FOREIGN KEY (`setor_id`) REFERENCES `setores` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `laudos`
--
ALTER TABLE `laudos`
  ADD CONSTRAINT `laudos_ibfk_1` FOREIGN KEY (`unit_id`) REFERENCES `units` (`id`),
  ADD CONSTRAINT `laudos_ibfk_2` FOREIGN KEY (`sei_id`) REFERENCES `sei_records` (`id`),
  ADD CONSTRAINT `laudos_ibfk_3` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Restrições para tabelas `pendencias_movimentacao`
--
ALTER TABLE `pendencias_movimentacao`
  ADD CONSTRAINT `pendencias_movimentacao_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Restrições para tabelas `sei_records`
--
ALTER TABLE `sei_records`
  ADD CONSTRAINT `sei_records_ibfk_1` FOREIGN KEY (`creator_id`) REFERENCES `users` (`id`);

--
-- Restrições para tabelas `setores`
--
ALTER TABLE `setores`
  ADD CONSTRAINT `setores_ibfk_1` FOREIGN KEY (`nomenclatura_id`) REFERENCES `nomenclaturas_setores` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `setores_ibfk_2` FOREIGN KEY (`unidade_id`) REFERENCES `units` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `siads`
--
ALTER TABLE `siads`
  ADD CONSTRAINT `siads_ibfk_1` FOREIGN KEY (`setor_id`) REFERENCES `setores` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `transfers`
--
ALTER TABLE `transfers`
  ADD CONSTRAINT `transfers_ibfk_1` FOREIGN KEY (`unit_id`) REFERENCES `units` (`id`),
  ADD CONSTRAINT `transfers_ibfk_2` FOREIGN KEY (`creator_id`) REFERENCES `users` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
