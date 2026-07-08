-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Hôte : 127.0.0.1
-- Généré le : mer. 08 juil. 2026 à 16:08
-- Version du serveur : 10.4.32-MariaDB
-- Version de PHP : 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de données : `compta`
--

-- --------------------------------------------------------

--
-- Structure de la table `article`
--

CREATE TABLE `article` (
  `ID` int(6) NOT NULL,
  `REF` varchar(6) NOT NULL,
  `DESIGNATION` varchar(30) NOT NULL,
  `PRIX` decimal(10,2) NOT NULL,
  `ID_FOU` int(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Déchargement des données de la table `article`
--

INSERT INTO `article` (`ID`, `REF`, `DESIGNATION`, `PRIX`, `ID_FOU`) VALUES
(2, 'A01', 'Perceuse P1', 74.99, 1),
(3, 'F01', 'Boulon laiton 4 x 40 mm (sache', 2.25, 2),
(4, 'F02', 'Boulon laiton 5 x 40 mm (sache', 4.45, 2),
(5, 'D01', 'Boulon laiton 5 x 40 mm (sache', 4.40, 3),
(6, 'A02', 'Meuleuse 125mm', 37.85, 1),
(7, 'D03', 'Boulon acier zingué 4 x 40mm (', 1.80, 3),
(8, 'A03', 'Perceuse à colonne', 185.25, 1),
(9, 'D04', 'Coffret mêches à bois', 12.25, 3),
(10, 'F03', 'Coffret mêches plates', 6.25, 2),
(11, 'F04', 'Fraises d’encastrement', 8.14, 2);

-- --------------------------------------------------------

--
-- Structure de la table `bon`
--

CREATE TABLE `bon` (
  `ID` int(6) NOT NULL,
  `numero` varchar(20) NOT NULL,
  `date_cmde` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `delai` date NOT NULL,
  `ID_FOU` int(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `bon`
--

INSERT INTO `bon` (`ID`, `numero`, `date_cmde`, `delai`, `ID_FOU`) VALUES
(12, 'A01', '2026-07-07 22:00:00', '0000-00-00', 1),
(13, 'A01', '2026-07-07 22:00:00', '0000-00-00', 1),
(14, 'A01', '2026-07-07 22:00:00', '0000-00-00', 1),
(15, 'A02', '2026-08-06 22:00:00', '0000-00-00', 1),
(16, 'A02', '2026-08-06 22:00:00', '0000-00-00', 1),
(17, 'A02', '2026-08-06 22:00:00', '0000-00-00', 1),
(18, 'A02', '2026-08-06 22:00:00', '0000-00-00', 1),
(19, 'A03', '2026-08-06 22:00:00', '0000-00-00', 1);

-- --------------------------------------------------------

--
-- Structure de la table `compo`
--

CREATE TABLE `compo` (
  `ID` int(6) NOT NULL,
  `qte` int(3) NOT NULL,
  `id_art` int(6) NOT NULL,
  `id_bon` int(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Structure de la table `fournisseur`
--

CREATE TABLE `fournisseur` (
  `ID` int(6) NOT NULL,
  `NOM` varchar(30) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `fournisseur`
--

INSERT INTO `fournisseur` (`ID`, `NOM`) VALUES
(1, 'Francaise d`Imports'),
(2, 'FDM SA'),
(3, 'Dubois & Fils');

--
-- Index pour les tables déchargées
--

--
-- Index pour la table `article`
--
ALTER TABLE `article`
  ADD PRIMARY KEY (`ID`),
  ADD KEY `ID_FOU` (`ID_FOU`);

--
-- Index pour la table `bon`
--
ALTER TABLE `bon`
  ADD PRIMARY KEY (`ID`),
  ADD KEY `ID_FOU` (`ID_FOU`);

--
-- Index pour la table `compo`
--
ALTER TABLE `compo`
  ADD PRIMARY KEY (`ID`),
  ADD KEY `id_bon` (`id_bon`),
  ADD KEY `id_art` (`id_art`);

--
-- Index pour la table `fournisseur`
--
ALTER TABLE `fournisseur`
  ADD PRIMARY KEY (`ID`);

--
-- AUTO_INCREMENT pour les tables déchargées
--

--
-- AUTO_INCREMENT pour la table `article`
--
ALTER TABLE `article`
  MODIFY `ID` int(6) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT pour la table `bon`
--
ALTER TABLE `bon`
  MODIFY `ID` int(6) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT pour la table `compo`
--
ALTER TABLE `compo`
  MODIFY `ID` int(6) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `fournisseur`
--
ALTER TABLE `fournisseur`
  MODIFY `ID` int(6) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Contraintes pour les tables déchargées
--

--
-- Contraintes pour la table `article`
--
ALTER TABLE `article`
  ADD CONSTRAINT `article_ibfk_1` FOREIGN KEY (`ID_FOU`) REFERENCES `fournisseur` (`ID`);

--
-- Contraintes pour la table `bon`
--
ALTER TABLE `bon`
  ADD CONSTRAINT `bon_ibfk_1` FOREIGN KEY (`ID_FOU`) REFERENCES `fournisseur` (`ID`);

--
-- Contraintes pour la table `compo`
--
ALTER TABLE `compo`
  ADD CONSTRAINT `compo_ibfk_1` FOREIGN KEY (`id_bon`) REFERENCES `bon` (`ID`),
  ADD CONSTRAINT `compo_ibfk_2` FOREIGN KEY (`id_art`) REFERENCES `article` (`ID`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
