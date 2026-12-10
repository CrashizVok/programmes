-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Gép: 127.0.0.1
-- Létrehozás ideje: 2026. Már 25. 09:04
-- Kiszolgáló verziója: 10.4.32-MariaDB
-- PHP verzió: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Adatbázis: `programmes`
--

-- --------------------------------------------------------

--
-- Tábla szerkezet ehhez a táblához `parties`
--

CREATE TABLE `parties` (
  `id` int(11) NOT NULL COMMENT 'Párt azonosítója',
  `name` varchar(255) NOT NULL COMMENT 'Párt neve',
  `full_name` varchar(500) DEFAULT NULL COMMENT 'Párt teljes neve',
  `founded_year` int(11) DEFAULT NULL COMMENT 'Alapítási éve',
  `description` text DEFAULT NULL COMMENT 'Párt leírása',
  `image` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Magyar politikai pártok';

--
-- A tábla adatainak kiíratása `parties`
--

INSERT INTO `parties` (`id`, `name`, `full_name`, `founded_year`, `description`, `image`, `created_at`, `updated_at`) VALUES
(1, 'Fidesz', 'Fidesz-Magyar Polgári Szövetség', 1988, 'Jobboldali, konzervatív párt', '/images/fidesz.svg', '2026-03-25 06:30:35', '2026-03-25 08:02:53'),
(2, 'MSZP', 'Magyar Szocialista Párt', 1989, 'Baloldali, szociáldemokrata párt', NULL, '2026-03-25 06:30:35', '2026-03-25 06:30:35'),
(3, 'DK', 'Demokratikus Koalíció', 2011, 'Centripetális, liberális párt', '/images/dk.jpg', '2026-03-25 06:30:35', '2026-03-25 08:03:08'),
(4, 'TISZA', 'Tisztelet és Szabadság Párt', 2023, 'Reformista párt', '/images/Tisza.svg', '2026-03-25 06:30:35', '2026-03-25 08:03:26'),
(5, 'Mi Hazánk', 'Mi Hazánk Mozgalom', 2017, 'Jobboldali, nemzeti radikális párt', '/images/mi-hazank.jpg', '2026-03-25 06:30:35', '2026-03-25 08:03:39'),
(6, 'MKKP', 'Magyar Kétfarkú Kutya Párt', 2006, 'Szatirikus, humorista párt', '/images/mkkp.png', '2026-03-25 06:30:35', '2026-03-25 08:03:54');

-- --------------------------------------------------------

--
-- Tábla szerkezet ehhez a táblához `programmes`
--

CREATE TABLE `programmes` (
  `id` int(11) NOT NULL COMMENT 'Program azonosítója',
  `party_id` int(11) NOT NULL COMMENT 'Párt ID (foreign key)',
  `title` varchar(500) NOT NULL COMMENT 'Program címe',
  `description` text DEFAULT NULL COMMENT 'Program leírása',
  `year` int(11) DEFAULT NULL COMMENT 'Program éve',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Politikai programok';

--
-- A tábla adatainak kiíratása `programmes`
--

INSERT INTO `programmes` (`id`, `party_id`, `title`, `description`, `year`, `created_at`, `updated_at`) VALUES
(1, 1, 'nincs programja', NULL, NULL, '2026-03-25 06:30:35', '2026-03-25 06:53:35'),
(2, 2, 'Szociális Magyarország', 'Szociális gondoskodás, munkahelyteremtés és egészségügyi fejlesztések', 2022, '2026-03-25 06:30:35', '2026-03-25 06:53:58'),
(3, 3, 'Dobrev Klára vállalásai', 'EU-integráció, jogállamiság és liberális reformok', 2022, '2026-03-25 06:30:35', '2026-03-25 06:54:15'),
(4, 4, 'A működő és emberséges Magyarország alapjai', 'Korrupció elleni harc, jogállamiság és gazdasági reformok', 2023, '2026-03-25 06:30:35', '2026-03-25 06:54:40'),
(5, 5, 'Virradat program', 'Bevándorlás ellenes politika és nemzeti szuverenitás védelme', 2022, '2026-03-25 06:30:35', '2026-03-25 06:54:58'),
(6, 6, 'MKKP program', 'Szatirikus kritika a politikai vezetés ellen', 2022, '2026-03-25 06:30:35', '2026-03-25 06:55:12');

-- --------------------------------------------------------

--
-- Tábla szerkezet ehhez a táblához `promises`
--

CREATE TABLE `promises` (
  `id` int(11) NOT NULL COMMENT 'Ígéret azonosítója',
  `programme_id` int(11) NOT NULL COMMENT 'Program ID (foreign key)',
  `title` varchar(500) NOT NULL COMMENT 'Ígéret címe',
  `description` text NOT NULL COMMENT 'Ígéret leírása',
  `category` varchar(100) DEFAULT NULL COMMENT 'Ígéret kategóriája',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Politikai ígéretek és kampánycélok';

--
-- A tábla adatainak kiíratása `promises`
--

INSERT INTO `promises` (`id`, `programme_id`, `title`, `description`, `category`, `created_at`, `updated_at`) VALUES
(1, 1, 'Széchenyi Plusz Program', 'Oligarchák feltőkésítése közpénzből', 'Gazdaság', '2026-03-25 06:30:35', '2026-03-25 06:56:21'),
(2, 1, 'Családvédelmi akcióterv', 'Családok létminimum alatt tartása', 'Család', '2026-03-25 06:30:35', '2026-03-25 06:56:54'),
(3, 1, 'Infláció', 'Forint gyengítése', 'Munkaerőpiac', '2026-03-25 06:30:35', '2026-03-25 06:57:15'),
(4, 1, 'Akkumulátor gyárak', 'Mérgezés, migráció, alacsony bérek támogatása', 'Közszolgáltatások', '2026-03-25 06:30:35', '2026-03-25 06:57:50'),
(5, 1, 'Támogatások', 'Támogatásnak hazudott hitelek, melyek kamataiból Lölő, Tiborcz és más barátok támogatása', 'Lakhatás', '2026-03-25 06:30:35', '2026-03-25 06:58:51'),
(6, 1, 'Energiapolitika', 'Orosz függőség fenntartása, bővítése kínai, koreai elköteleződéssel', 'Energia', '2026-03-25 06:30:35', '2026-03-25 06:59:25'),
(7, 2, 'Bérrendezés', 'Minden munkavállalónak méltó, megélhetési szintű bér biztosítása', 'Munkaerőpiac', '2026-03-25 06:30:35', '2026-03-25 06:30:35'),
(8, 2, 'Egészségügyi Forrásoknak Prioritás', 'Egészségügy finanszírozásának jelentős növelése és kapacitásbővítés', 'Egészségügy', '2026-03-25 06:30:35', '2026-03-25 06:30:35'),
(9, 2, 'Oktatás Fejlesztése', 'Tanárbérek emelése és oktatási infrastruktúra korszerűsítése', 'Oktatás', '2026-03-25 06:30:35', '2026-03-25 06:30:35'),
(10, 2, 'Szociális Segítségnyújtás Erősítése', 'Munkanélküli segély és szociális ellátások bővítése', 'Szociális', '2026-03-25 06:30:35', '2026-03-25 06:30:35'),
(11, 2, 'Közlekedés Fejlesztése', 'Közösségi közlekedés kínálatának és minőségének javítása', 'Közlekedés', '2026-03-25 06:30:35', '2026-03-25 06:30:35'),
(12, 2, 'Környezetvédelem', 'Klímavédelmi intézkedések és fenntartható fejlődés', 'Környezet', '2026-03-25 06:30:35', '2026-03-25 06:30:35'),
(13, 3, 'Jogállamiság Helyreállítása', 'Független bíróságok, szabad sajtó és véleményszabadság védelme', 'Jogállamiság', '2026-03-25 06:30:35', '2026-03-25 06:30:35'),
(14, 3, 'Korrupció Elleni Harc', 'Transzparencia és elszámoltathatóság előírása a közintézményi szféra számára', 'Korrupció', '2026-03-25 06:30:35', '2026-03-25 06:30:35'),
(15, 3, 'EU Forrásokhoz Való Hozzáférés', 'Az előítélkezési eljárások feloldása és EU-s támogatások visszanyerése', 'EU-integráció', '2026-03-25 06:30:35', '2026-03-25 06:30:35'),
(16, 3, 'Liberális Családpolitika', 'Azonos nemű párok és LGBTQ+ jogai védelme', 'Szociális', '2026-03-25 06:30:35', '2026-03-25 06:30:35'),
(17, 3, 'Osztott Felső Oktatás', 'Felsőoktatási rendszer és hallgatói jogok bővítése', 'Oktatás', '2026-03-25 06:30:35', '2026-03-25 07:14:05'),
(18, 3, 'Gazdasági Nyitottság', 'Ösztönzőket a külföldi befektetők és startupok vonzására', 'Gazdaság', '2026-03-25 06:30:35', '2026-03-25 06:30:35'),
(19, 4, 'Zéró tolerancia a korrupcióval', 'Független eljárások a közpénz eltékozlása ellen', 'Korrupció', '2026-03-25 06:30:35', '2026-03-25 07:14:31'),
(20, 4, 'Gazdasági racionalizálás', 'EU pénzek hazahozatala és a nemzetre fordítása', 'Gazdaság', '2026-03-25 06:30:35', '2026-03-25 07:14:55'),
(21, 4, 'Európai integráció megerősítése', 'EU konvenciók betartása és szolidaritás az uniós értékekkel', 'EU-integráció', '2026-03-25 06:30:35', '2026-03-25 07:15:27'),
(22, 4, 'Oktatási függetlenség', 'Az oktatás politikai befolyástól való függetlenítése', 'Oktatás', '2026-03-25 06:30:35', '2026-03-25 07:15:38'),
(23, 4, 'Sajtó szabadsága', 'A független média támogatása és szólásszabadság erősítése', 'Sajtó', '2026-03-25 06:30:35', '2026-03-25 07:15:55'),
(24, 4, 'Szociális fejlesztések', 'Egészségügy, oktatás és közlekedés fejlesztésére fordított költségvetési allokáció', 'Szociális', '2026-03-25 06:30:35', '2026-03-25 07:16:05'),
(25, 5, 'Bevándorlás megállítása', 'Szigorúbb bevándorlási szabályozás és illegális migráció elleni intézkedések', 'Migráció', '2026-03-25 06:30:35', '2026-03-25 07:16:21'),
(26, 5, 'Multikultúra ellen', 'A magyar nemzeti identitás és kultúra védelme és hangsúlyozása', 'Kultúra', '2026-03-25 06:30:35', '2026-03-25 07:16:41'),
(27, 5, 'Nemzetgazdaság védelme', 'Hazai termelés és vállalkozások ösztönzése külföldi verseny ellen', 'Gazdaság', '2026-03-25 06:30:35', '2026-03-25 07:16:50'),
(28, 5, 'Egyházak védelme', 'Keresztény értékek és erkölcsök nyilvános támogatása', 'Vallás', '2026-03-25 06:30:35', '2026-03-25 07:17:01'),
(29, 5, 'Nemzeti szuverenitás', 'Magyarország teljes függetlensége a nemzetközi szervezetektől', 'Szuverenitás', '2026-03-25 06:30:35', '2026-03-25 07:17:09'),
(30, 5, 'Magyar nyelv védelme', 'A magyar nyelv és kultúra oktatásának és használatának erősítése', 'Oktatás', '2026-03-25 06:30:35', '2026-03-25 07:17:19'),
(31, 6, 'Abszurd politikára válasz', 'Szatírikus megközelítésű kritika a jelenlegi politikai helyzetről', 'Szatíra', '2026-03-25 06:30:35', '2026-03-25 07:17:47'),
(32, 6, 'Közérdekű kritika', 'Érdekes és humoros módon felhívni a figyelmet fontos társadalmi problémákra', 'Közérdek', '2026-03-25 06:30:35', '2026-03-25 07:17:56'),
(33, 6, 'Vallásszabadság és szekularizáció', 'A vallásszabadság mellett a vallás és állam szétválasztása', 'Vallás', '2026-03-25 06:30:35', '2026-03-25 07:18:19'),
(34, 6, 'LGBTQ+ jogok támogatása', 'Az azonos nemű párok házassági joga és mindennemű LGBTQ+ jogok védelme', 'Szociális', '2026-03-25 06:30:35', '2026-03-25 07:18:32'),
(35, 6, 'Drogpolitika felülvizsgálata', 'A droghasználat medikalizálása és a drogliberalizáció támogatása', 'Egészségügy', '2026-03-25 06:30:35', '2026-03-25 07:18:43'),
(36, 6, 'Zéró tolerancia', 'Szatirikus kritika a nemzetközi politikáról és összeesküvés-elméletek elleni küzdelem', 'Nemzetközi', '2026-03-25 06:30:35', '2026-03-25 07:18:57'),
(37, 1, 'Elvesztette közpénz jellegét', 'Korlátlan közpénzlopás', 'Korrupció', '2026-03-25 07:00:58', '2026-03-25 07:00:58'),
(38, 1, 'Nagybirtokrendszer', 'Hatvanpuszta, zebrák, fa nélküli lombkoronasétány, víz nélküli csónakázótó, létminimum alatt tartott cselédhad.', 'Vármegyerendszer', '2026-03-25 07:02:01', '2026-03-25 07:02:01'),
(39, 1, 'Gyártósorok', 'Alacsony hozzáadott értékű összeszerelőüzemek migráns feketemunkásokkal.', 'Megszorítás', '2026-03-25 07:02:50', '2026-03-25 07:02:50'),
(40, 1, 'Egészségügy kivéreztetése', 'Lerobbant kórházak, zsírra szállt por, minimálbéres ápolónők, állandó forráshiány, Lölő magánhálózata.', 'Egészségügy', '2026-03-25 07:03:47', '2026-03-25 07:03:47'),
(41, 1, 'Mobilitás nélkül', 'EU források teljes ellopása és elapasztása, röghözkötés, hűbéri függés, kelet reklámozása miközben NER gyerekek nyugaton.', 'Mobilitás', '2026-03-25 07:04:52', '2026-03-25 07:04:52'),
(42, 1, 'Demokrácia az sz@r', 'Jogállamiság megroppantása, irányított választási autokrácia kiépítése, oktatás lezüllesztése, tankönyvek betiltása, ököljog alkalmazása.', 'Autokrácia', '2026-03-25 07:06:04', '2026-03-25 07:06:04'),
(43, 1, 'Alternatívák felszámolása', 'Valódi kritikusok elhallgattatása, kreált ellenségkép, kreált ellenzékiek, trollfarmok, egyeduralom előkészítése.', 'Autokrácia', '2026-03-25 07:06:59', '2026-03-25 07:06:59'),
(44, 1, 'Züllött kultúra', 'Győzike, Kis Grófo, Curtis. Kossuth díj értéke kevesebb, mint egy zokni.', 'Kultúra', '2026-03-25 07:09:26', '2026-03-25 07:09:26'),
(45, 1, 'Félelemre szoktatás', 'Mi sohasem hallgattatnánk el azokat, akik nem értenek egyet velünk. Illetve pont az ellenkezője. Ukrajna támadja Magyarországot, és még véletlenül sem történt orosz beavatkozás.', 'Rettegés', '2026-03-25 07:10:11', '2026-03-25 07:11:00'),
(46, 1, 'Erkölcs és etika', 'Kisfiúk abúzálása. Ki mennyit keres, annyit is ér. Szőlő utca, Zsolti bácsi, K. Endre, Balog Zoltán, plébánián megrontott gyerekek. F1d3sz3s m3l36 nem m3l36.', 'Kultúra', '2026-03-25 07:13:08', '2026-03-25 07:13:08');

--
-- Indexek a kiírt táblákhoz
--

--
-- A tábla indexei `parties`
--
ALTER TABLE `parties`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`),
  ADD KEY `idx_parties_name` (`name`),
  ADD KEY `idx_parties_founded_year` (`founded_year`);

--
-- A tábla indexei `programmes`
--
ALTER TABLE `programmes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_programmes_party_id` (`party_id`),
  ADD KEY `idx_programmes_year` (`year`),
  ADD KEY `idx_programmes_title` (`title`);

--
-- A tábla indexei `promises`
--
ALTER TABLE `promises`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_promises_programme_id` (`programme_id`),
  ADD KEY `idx_promises_category` (`category`),
  ADD KEY `idx_promises_title` (`title`);

--
-- A kiírt táblák AUTO_INCREMENT értéke
--

--
-- AUTO_INCREMENT a táblához `parties`
--
ALTER TABLE `parties`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT COMMENT 'Párt azonosítója', AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT a táblához `programmes`
--
ALTER TABLE `programmes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT COMMENT 'Program azonosítója', AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT a táblához `promises`
--
ALTER TABLE `promises`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT COMMENT 'Ígéret azonosítója', AUTO_INCREMENT=47;

--
-- Megkötések a kiírt táblákhoz
--

--
-- Megkötések a táblához `programmes`
--
ALTER TABLE `programmes`
  ADD CONSTRAINT `fk_programmes_party_id` FOREIGN KEY (`party_id`) REFERENCES `parties` (`id`) ON DELETE CASCADE;

--
-- Megkötések a táblához `promises`
--
ALTER TABLE `promises`
  ADD CONSTRAINT `fk_promises_programme_id` FOREIGN KEY (`programme_id`) REFERENCES `programmes` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
