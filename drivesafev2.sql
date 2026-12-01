-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Gép: 127.0.0.1
-- Létrehozás ideje: 2026. Dec 01. 10:27
-- Kiszolgáló verziója: 10.11.16-MariaDB
-- PHP verzió: 8.5.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Adatbázis: `drivesafev2`
--

-- --------------------------------------------------------

--
-- Tábla szerkezet ehhez a táblához `befizetesek`
--

CREATE TABLE `befizetesek` (
  `befizetes_id` int(11) NOT NULL,
  `kotveny_id` int(11) NOT NULL,
  `idoszak` varchar(20) NOT NULL,
  `osszeg` decimal(12,2) NOT NULL,
  `hatarido` date NOT NULL,
  `fizetesi_datum` datetime DEFAULT NULL,
  `statusz` enum('fuggoben','rendezve','sikertelen') NOT NULL DEFAULT 'fuggoben'
) ;

--
-- A tábla adatainak kiíratása `befizetesek`
--

INSERT INTO `befizetesek` (`befizetes_id`, `kotveny_id`, `idoszak`, `osszeg`, `hatarido`, `fizetesi_datum`, `statusz`) VALUES
(1, 1, '2026 Q4', 148500.00, '2026-11-10', '2026-11-08 10:15:00', 'rendezve'),
(2, 2, '2026 Q4', 24900.00, '2026-12-01', NULL, 'fuggoben');

-- --------------------------------------------------------

--
-- Tábla szerkezet ehhez a táblához `biztositasi_csomagok`
--

CREATE TABLE `biztositasi_csomagok` (
  `csomag_id` int(11) NOT NULL,
  `csomag_neve` varchar(100) NOT NULL,
  `tipus` enum('KASZKO','KGFB') NOT NULL,
  `leiras` text DEFAULT NULL,
  `fedezet_leiras` varchar(500) DEFAULT NULL,
  `asszisztencia_leiras` varchar(255) DEFAULT NULL,
  `alap_dij` decimal(12,2) NOT NULL,
  `alap_onresz` decimal(12,2) NOT NULL DEFAULT 0.00,
  `aktiv` tinyint(1) NOT NULL DEFAULT 1
) ;

--
-- A tábla adatainak kiíratása `biztositasi_csomagok`
--

INSERT INTO `biztositasi_csomagok` (`csomag_id`, `csomag_neve`, `tipus`, `leiras`, `fedezet_leiras`, `asszisztencia_leiras`, `alap_dij`, `alap_onresz`, `aktiv`) VALUES
(1, 'KASZKÓ Prémium Extra', 'KASZKO', 'Teljes körű casco biztosítás törés-, lopás- és elemi kár fedezettel.', 'Teljes körű törés-, lopás- és elemi kár védelem', '0–24 órás európai autómentés', 420000.00, 50000.00, 1),
(2, 'KGFB Standard + Önrész Védő', 'KGFB', 'Kötelező gépjármű-felelősségbiztosítás kiegészítő önrész védelemmel.', 'Kötelező felelősségbiztosítási fedezet', '0–24 órás hazai autómentés', 90000.00, 0.00, 1);

-- --------------------------------------------------------

--
-- Tábla szerkezet ehhez a táblához `felhasznalok`
--

CREATE TABLE `felhasznalok` (
  `felhasznalo_id` int(11) NOT NULL,
  `nev` varchar(120) NOT NULL,
  `email` varchar(255) NOT NULL,
  `jelszo_hash` varchar(255) NOT NULL,
  `telefon` varchar(30) DEFAULT NULL,
  `cim` varchar(255) DEFAULT NULL,
  `szerepkor` enum('felhasznalo','admin') NOT NULL DEFAULT 'felhasznalo',
  `aktiv` tinyint(1) NOT NULL DEFAULT 1,
  `letrehozas_datum` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- A tábla adatainak kiíratása `felhasznalok`
--

INSERT INTO `felhasznalok` (`felhasznalo_id`, `nev`, `email`, `jelszo_hash`, `telefon`, `cim`, `szerepkor`, `aktiv`, `letrehozas_datum`) VALUES
(1, 'Varga Botond', 'botond.varga@example.com', '$2b$12$PLACEHOLDER_REPLACE_WITH_REAL_HASH_FROM_BACKEND', '+36 30 123 4567', 'Budapest, Példa utca 1.', 'felhasznalo', 1, '2026-12-01 10:08:38'),
(2, 'DriveSafe Admin', 'admin@drivesafe.example', '$2b$12$PLACEHOLDER_REPLACE_WITH_REAL_HASH_FROM_BACKEND', NULL, NULL, 'admin', 1, '2026-12-01 10:08:38');

-- --------------------------------------------------------

--
-- Tábla szerkezet ehhez a táblához `jarmuvek`
--

CREATE TABLE `jarmuvek` (
  `jarmu_id` int(11) NOT NULL,
  `felhasznalo_id` int(11) NOT NULL,
  `alvazszam` varchar(17) DEFAULT NULL,
  `gyarto` varchar(60) NOT NULL,
  `modell` varchar(100) NOT NULL,
  `gyartasi_ev` smallint(6) NOT NULL,
  `rendszam` varchar(12) NOT NULL,
  `jarmu_tipus` varchar(40) DEFAULT NULL,
  `becsult_ertek` decimal(12,2) NOT NULL,
  `telematika_aktiv` tinyint(1) NOT NULL DEFAULT 0,
  `letrehozas_datum` datetime NOT NULL DEFAULT current_timestamp()
) ;

--
-- A tábla adatainak kiíratása `jarmuvek`
--

INSERT INTO `jarmuvek` (`jarmu_id`, `felhasznalo_id`, `alvazszam`, `gyarto`, `modell`, `gyartasi_ev`, `rendszam`, `jarmu_tipus`, `becsult_ertek`, `telematika_aktiv`, `letrehozas_datum`) VALUES
(1, 1, 'WBS8M9C50M5K12345', 'BMW', 'M3 Competition', 2021, 'ABC-123', 'szemelyauto', 24500000.00, 1, '2026-12-01 10:08:38'),
(2, 1, 'WVWZZZAUZJP012345', 'VW', 'Golf 7 TSI', 2018, 'XYZ-789', 'szemelyauto', 5200000.00, 1, '2026-12-01 10:08:38');

-- --------------------------------------------------------

--
-- Tábla szerkezet ehhez a táblához `jutalmak`
--

CREATE TABLE `jutalmak` (
  `jutalom_id` int(11) NOT NULL,
  `jutalom_neve` varchar(150) NOT NULL,
  `szukseges_pont` int(11) NOT NULL,
  `kedvezmeny_szazalek` int(11) DEFAULT NULL,
  `aktiv` tinyint(1) NOT NULL DEFAULT 1
) ;

--
-- A tábla adatainak kiíratása `jutalmak`
--

INSERT INTO `jutalmak` (`jutalom_id`, `jutalom_neve`, `szukseges_pont`, `kedvezmeny_szazalek`, `aktiv`) VALUES
(1, '15% kedvezmény a következő KASZKÓ díjból', 1000, 15, 1),
(2, 'Ingyenes éves gumicsere', 1500, NULL, 1),
(3, '20% autókozmetika kupon', 800, 20, 1);

-- --------------------------------------------------------

--
-- Tábla szerkezet ehhez a táblához `jutalom_bevaltasok`
--

CREATE TABLE `jutalom_bevaltasok` (
  `bevaltas_id` int(11) NOT NULL,
  `felhasznalo_id` int(11) NOT NULL,
  `jutalom_id` int(11) NOT NULL,
  `felhasznalt_pont` int(11) NOT NULL,
  `kupon_kod` varchar(32) NOT NULL,
  `bevaltas_datum` datetime NOT NULL DEFAULT current_timestamp(),
  `felhasznalva_datum` datetime DEFAULT NULL
) ;

-- --------------------------------------------------------

--
-- Tábla szerkezet ehhez a táblához `karbantartasok`
--

CREATE TABLE `karbantartasok` (
  `karbantartas_id` int(11) NOT NULL,
  `jarmu_id` int(11) NOT NULL,
  `megnevezes` varchar(150) NOT NULL,
  `esedekesseg_datum` date NOT NULL,
  `allapot` enum('esedekes','elvegezve') NOT NULL DEFAULT 'esedekes',
  `jutalom_pont` int(11) NOT NULL DEFAULT 0,
  `elvegezve_datum` date DEFAULT NULL
) ;

--
-- A tábla adatainak kiíratása `karbantartasok`
--

INSERT INTO `karbantartasok` (`karbantartas_id`, `jarmu_id`, `megnevezes`, `esedekesseg_datum`, `allapot`, `jutalom_pont`, `elvegezve_datum`) VALUES
(1, 1, 'Éves olaj- és szűrőcsere', '2026-11-20', 'esedekes', 150, NULL),
(2, 2, 'Fékfolyadék ellenőrzés', '2026-12-15', 'esedekes', 80, NULL),
(3, 1, 'Téli gumiabroncs csere', '2026-10-15', 'elvegezve', 300, '2026-10-02');

-- --------------------------------------------------------

--
-- Tábla szerkezet ehhez a táblához `karesemenyek`
--

CREATE TABLE `karesemenyek` (
  `kar_id` int(11) NOT NULL,
  `kar_szam` varchar(20) NOT NULL,
  `kotveny_id` int(11) NOT NULL,
  `esemeny_datum` datetime NOT NULL,
  `helyszin` varchar(255) NOT NULL,
  `leiras` text DEFAULT NULL,
  `igenyelt_osszeg` decimal(12,2) DEFAULT NULL,
  `kifizetett_osszeg` decimal(12,2) DEFAULT NULL,
  `statusz` enum('elbiralas_alatt','jovahagyva','elutasitva','kifizetve') NOT NULL DEFAULT 'elbiralas_alatt',
  `admin_megjegyzes` text DEFAULT NULL,
  `bejelentes_datum` datetime NOT NULL DEFAULT current_timestamp()
) ;

--
-- A tábla adatainak kiíratása `karesemenyek`
--

INSERT INTO `karesemenyek` (`kar_id`, `kar_szam`, `kotveny_id`, `esemeny_datum`, `helyszin`, `leiras`, `igenyelt_osszeg`, `kifizetett_osszeg`, `statusz`, `admin_megjegyzes`, `bejelentes_datum`) VALUES
(1, 'KAR-2026-0891', 1, '2026-10-14 09:15:00', 'Budapest, Váci út 45.', 'Parkolási koccanás, jobb első lökhárító sérült.', 420000.00, NULL, 'elbiralas_alatt', NULL, '2026-10-14 09:40:00'),
(2, 'KAR-2025-0142', 2, '2025-06-20 17:30:00', 'Székesfehérvár, M7 52km', 'Ütközés az autópályán, hátsó lökhárító és csomagtérajtó sérült.', 185000.00, 185000.00, 'kifizetve', 'Kárszakértői jelentés alapján jóváhagyva.', '2025-06-20 18:05:00');

-- --------------------------------------------------------

--
-- Tábla szerkezet ehhez a táblához `kar_fotok`
--

CREATE TABLE `kar_fotok` (
  `foto_id` int(11) NOT NULL,
  `kar_id` int(11) NOT NULL,
  `fajlnev` varchar(255) NOT NULL,
  `fajl_utvonal` varchar(500) NOT NULL,
  `mime_tipus` varchar(100) DEFAULT NULL,
  `feltoltes_datum` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- A tábla adatainak kiíratása `kar_fotok`
--

INSERT INTO `kar_fotok` (`foto_id`, `kar_id`, `fajlnev`, `fajl_utvonal`, `mime_tipus`, `feltoltes_datum`) VALUES
(1, 1, 'serules_01.jpg', 'uploads/claims/KAR-2026-0891/serules_01.jpg', 'image/jpeg', '2026-12-01 10:08:38'),
(2, 1, 'serules_02.jpg', 'uploads/claims/KAR-2026-0891/serules_02.jpg', 'image/jpeg', '2026-12-01 10:08:38');

-- --------------------------------------------------------

--
-- Tábla szerkezet ehhez a táblához `kar_statusz_naplo`
--

CREATE TABLE `kar_statusz_naplo` (
  `naplo_id` int(11) NOT NULL,
  `kar_id` int(11) NOT NULL,
  `regi_statusz` varchar(30) DEFAULT NULL,
  `uj_statusz` varchar(30) NOT NULL,
  `megjegyzes` varchar(500) DEFAULT NULL,
  `modositotta` int(11) DEFAULT NULL,
  `idopont` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- A tábla adatainak kiíratása `kar_statusz_naplo`
--

INSERT INTO `kar_statusz_naplo` (`naplo_id`, `kar_id`, `regi_statusz`, `uj_statusz`, `megjegyzes`, `modositotta`, `idopont`) VALUES
(1, 1, NULL, 'elbiralas_alatt', 'Káresemény bejelentve (SOS)', 1, '2026-10-14 09:40:00'),
(2, 2, NULL, 'elbiralas_alatt', 'Káresemény bejelentve', 1, '2025-06-20 18:05:00'),
(3, 2, 'elbiralas_alatt', 'jovahagyva', 'Kárszakértői jelentés alapján', 2, '2025-07-03 11:20:00'),
(4, 2, 'jovahagyva', 'kifizetve', 'Kártérítés kiutalva', 2, '2025-07-10 09:00:00');

-- --------------------------------------------------------

--
-- Tábla szerkezet ehhez a táblához `kotvenyek`
--

CREATE TABLE `kotvenyek` (
  `kotveny_id` int(11) NOT NULL,
  `kotveny_szam` varchar(20) NOT NULL,
  `felhasznalo_id` int(11) NOT NULL,
  `jarmu_id` int(11) NOT NULL,
  `csomag_id` int(11) NOT NULL,
  `kezdeti_datum` date NOT NULL,
  `lejarati_datum` date NOT NULL,
  `fizetett_dij` decimal(12,2) NOT NULL,
  `statusz` enum('fuggoben','aktiv','lejart','megszunt') NOT NULL DEFAULT 'fuggoben',
  `letrehozas_datum` datetime NOT NULL DEFAULT current_timestamp()
) ;

--
-- A tábla adatainak kiíratása `kotvenyek`
--

INSERT INTO `kotvenyek` (`kotveny_id`, `kotveny_szam`, `felhasznalo_id`, `jarmu_id`, `csomag_id`, `kezdeti_datum`, `lejarati_datum`, `fizetett_dij`, `statusz`, `letrehozas_datum`) VALUES
(1, 'KOT-2026-001', 1, 1, 1, '2026-01-01', '2026-12-31', 594000.00, 'aktiv', '2026-12-01 10:08:38'),
(2, 'KOT-2026-002', 1, 2, 2, '2025-01-01', '2026-12-31', 99600.00, 'aktiv', '2026-12-01 10:08:38');

-- --------------------------------------------------------

--
-- Tábla szerkezet ehhez a táblához `pont_egyenleg`
--

CREATE TABLE `pont_egyenleg` (
  `egyenleg_id` int(11) NOT NULL,
  `felhasznalo_id` int(11) NOT NULL,
  `aktualis_pontszam` int(11) NOT NULL DEFAULT 0
) ;

--
-- A tábla adatainak kiíratása `pont_egyenleg`
--

INSERT INTO `pont_egyenleg` (`egyenleg_id`, `felhasznalo_id`, `aktualis_pontszam`) VALUES
(1, 1, 1250);

-- --------------------------------------------------------

--
-- Tábla szerkezet ehhez a táblához `pont_tranzakciok`
--

CREATE TABLE `pont_tranzakciok` (
  `tranzakcio_id` int(11) NOT NULL,
  `felhasznalo_id` int(11) NOT NULL,
  `pont_valtozas` int(11) NOT NULL,
  `ok_tipus` enum('biztonsagos_vezetes','karbantartas','jutalom_bevaltas','admin_korrekcio','egyeb') NOT NULL,
  `leiras` varchar(255) DEFAULT NULL,
  `karbantartas_id` int(11) DEFAULT NULL,
  `bevaltas_id` int(11) DEFAULT NULL,
  `letrehozva` datetime NOT NULL DEFAULT current_timestamp()
) ;

--
-- A tábla adatainak kiíratása `pont_tranzakciok`
--

INSERT INTO `pont_tranzakciok` (`tranzakcio_id`, `felhasznalo_id`, `pont_valtozas`, `ok_tipus`, `leiras`, `karbantartas_id`, `bevaltas_id`, `letrehozva`) VALUES
(1, 1, 500, 'biztonsagos_vezetes', 'Biztonságos vezetés – 2026 Q2', NULL, NULL, '2026-07-01 08:00:00'),
(2, 1, 450, 'biztonsagos_vezetes', 'Biztonságos vezetés – 2026 Q3', NULL, NULL, '2026-10-01 08:00:00'),
(3, 1, 300, 'karbantartas', 'Igazolt karbantartás: Téli gumiabroncs csere', 3, NULL, '2026-10-02 16:30:00');

--
-- Eseményindítók `pont_tranzakciok`
--
DELIMITER $$
CREATE TRIGGER `trg_pont_tranzakciok_ai` AFTER INSERT ON `pont_tranzakciok` FOR EACH ROW BEGIN
  -- make sure the balance row exists (a 0 row always passes the CHECK) ...
  INSERT INTO pont_egyenleg (felhasznalo_id, aktualis_pontszam)
  VALUES (NEW.felhasznalo_id, 0)
  ON DUPLICATE KEY UPDATE aktualis_pontszam = aktualis_pontszam;
  -- ... then apply the change; this is where the CHECK rejects overspending
  UPDATE pont_egyenleg
     SET aktualis_pontszam = aktualis_pontszam + NEW.pont_valtozas
   WHERE felhasznalo_id = NEW.felhasznalo_id;
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- A nézet helyettes szerkezete `v_befizetesek_reszletek`
-- (Lásd alább az aktuális nézetet)
--
CREATE TABLE `v_befizetesek_reszletek` (
`befizetes_id` int(11)
,`felhasznalo_id` int(11)
,`kotveny_id` int(11)
,`kotveny_szam` varchar(20)
,`megnevezes` varchar(123)
,`csomag_neve` varchar(100)
,`idoszak` varchar(20)
,`jarmu_id` int(11)
,`jarmu_nev` varchar(161)
,`rendszam` varchar(12)
,`osszeg` decimal(12,2)
,`hatarido` date
,`statusz` enum('fuggoben','rendezve','sikertelen')
,`fizetesi_datum` datetime
,`kesedelmes` int(1)
);

-- --------------------------------------------------------

--
-- A nézet helyettes szerkezete `v_felhasznalo_attekintes`
-- (Lásd alább az aktuális nézetet)
--
CREATE TABLE `v_felhasznalo_attekintes` (
`felhasznalo_id` int(11)
,`nev` varchar(120)
,`jarmu_db` bigint(21)
,`aktiv_kotveny_db` bigint(21)
,`aktualis_pontszam` int(11)
,`nyitott_karbantartas_db` bigint(21)
,`nyitott_karesemeny_db` bigint(21)
,`kovetkezo_jutalom_pont` int(11)
,`kovetkezo_jutalom_neve` varchar(150)
);

-- --------------------------------------------------------

--
-- A nézet helyettes szerkezete `v_felhasznalo_jutalmak`
-- (Lásd alább az aktuális nézetet)
--
CREATE TABLE `v_felhasznalo_jutalmak` (
`felhasznalo_id` int(11)
,`jutalom_id` int(11)
,`jutalom_neve` varchar(150)
,`szukseges_pont` int(11)
,`kedvezmeny_szazalek` int(11)
,`aktualis_pontszam` int(11)
,`bevalthato` int(1)
,`bevaltva_db` bigint(21)
);

-- --------------------------------------------------------

--
-- A nézet helyettes szerkezete `v_jarmuvek_kotvenyekkel`
-- (Lásd alább az aktuális nézetet)
--
CREATE TABLE `v_jarmuvek_kotvenyekkel` (
`jarmu_id` int(11)
,`felhasznalo_id` int(11)
,`jarmu_nev` varchar(161)
,`gyarto` varchar(60)
,`modell` varchar(100)
,`rendszam` varchar(12)
,`gyartasi_ev` smallint(6)
,`becsult_ertek` decimal(12,2)
,`telematika_aktiv` tinyint(1)
,`kotveny_id` int(11)
,`kotveny_szam` varchar(20)
,`kotveny_statusz` enum('fuggoben','aktiv','lejart','megszunt')
,`csomag_neve` varchar(100)
,`biztositas_tipus` enum('KASZKO','KGFB')
);

-- --------------------------------------------------------

--
-- A nézet helyettes szerkezete `v_karbantartasok_reszletek`
-- (Lásd alább az aktuális nézetet)
--
CREATE TABLE `v_karbantartasok_reszletek` (
`karbantartas_id` int(11)
,`felhasznalo_id` int(11)
,`jarmu_id` int(11)
,`jarmu_nev` varchar(161)
,`rendszam` varchar(12)
,`megnevezes` varchar(150)
,`esedekesseg_datum` date
,`allapot` enum('esedekes','elvegezve')
,`jutalom_pont` int(11)
,`elvegezve_datum` date
,`napok_hatra` int(8)
);

-- --------------------------------------------------------

--
-- A nézet helyettes szerkezete `v_karesemenyek_reszletek`
-- (Lásd alább az aktuális nézetet)
--
CREATE TABLE `v_karesemenyek_reszletek` (
`kar_id` int(11)
,`kar_szam` varchar(20)
,`felhasznalo_id` int(11)
,`kotveny_id` int(11)
,`kotveny_szam` varchar(20)
,`jarmu_id` int(11)
,`jarmu_nev` varchar(161)
,`rendszam` varchar(12)
,`esemeny_datum` datetime
,`helyszin` varchar(255)
,`leiras` text
,`igenyelt_osszeg` decimal(12,2)
,`kifizetett_osszeg` decimal(12,2)
,`statusz` enum('elbiralas_alatt','jovahagyva','elutasitva','kifizetve')
,`bejelentes_datum` datetime
,`foto_db` bigint(21)
);

-- --------------------------------------------------------

--
-- A nézet helyettes szerkezete `v_kotvenyek_reszletek`
-- (Lásd alább az aktuális nézetet)
--
CREATE TABLE `v_kotvenyek_reszletek` (
`kotveny_id` int(11)
,`kotveny_szam` varchar(20)
,`felhasznalo_id` int(11)
,`statusz` enum('fuggoben','aktiv','lejart','megszunt')
,`kezdeti_datum` date
,`lejarati_datum` date
,`fizetett_dij` decimal(12,2)
,`jarmu_id` int(11)
,`jarmu_nev` varchar(161)
,`rendszam` varchar(12)
,`becsult_ertek` decimal(12,2)
,`csomag_id` int(11)
,`csomag_neve` varchar(100)
,`biztositas_tipus` enum('KASZKO','KGFB')
,`fedezet_leiras` varchar(500)
,`asszisztencia_leiras` varchar(255)
,`alap_onresz` decimal(12,2)
);

--
-- Indexek a kiírt táblákhoz
--

--
-- A tábla indexei `befizetesek`
--
ALTER TABLE `befizetesek`
  ADD PRIMARY KEY (`befizetes_id`),
  ADD UNIQUE KEY `uq_befizetes_idoszak` (`kotveny_id`,`idoszak`),
  ADD KEY `ix_befizetesek_statusz` (`statusz`,`hatarido`);

--
-- A tábla indexei `biztositasi_csomagok`
--
ALTER TABLE `biztositasi_csomagok`
  ADD PRIMARY KEY (`csomag_id`),
  ADD UNIQUE KEY `uq_csomagok_nev` (`csomag_neve`);

--
-- A tábla indexei `felhasznalok`
--
ALTER TABLE `felhasznalok`
  ADD PRIMARY KEY (`felhasznalo_id`),
  ADD UNIQUE KEY `uq_felhasznalok_email` (`email`);

--
-- A tábla indexei `jarmuvek`
--
ALTER TABLE `jarmuvek`
  ADD PRIMARY KEY (`jarmu_id`),
  ADD UNIQUE KEY `uq_jarmuvek_rendszam` (`rendszam`),
  ADD UNIQUE KEY `uq_jarmu_tulaj` (`jarmu_id`,`felhasznalo_id`),
  ADD UNIQUE KEY `uq_jarmuvek_alvazszam` (`alvazszam`),
  ADD KEY `ix_jarmuvek_felhasznalo` (`felhasznalo_id`);

--
-- A tábla indexei `jutalmak`
--
ALTER TABLE `jutalmak`
  ADD PRIMARY KEY (`jutalom_id`);

--
-- A tábla indexei `jutalom_bevaltasok`
--
ALTER TABLE `jutalom_bevaltasok`
  ADD PRIMARY KEY (`bevaltas_id`),
  ADD UNIQUE KEY `uq_bevaltas_kupon` (`kupon_kod`),
  ADD KEY `ix_bevaltas_user` (`felhasznalo_id`,`jutalom_id`),
  ADD KEY `ix_bevaltas_jutalom` (`jutalom_id`);

--
-- A tábla indexei `karbantartasok`
--
ALTER TABLE `karbantartasok`
  ADD PRIMARY KEY (`karbantartas_id`),
  ADD KEY `ix_karbantartasok_jarmu` (`jarmu_id`,`allapot`,`esedekesseg_datum`);

--
-- A tábla indexei `karesemenyek`
--
ALTER TABLE `karesemenyek`
  ADD PRIMARY KEY (`kar_id`),
  ADD UNIQUE KEY `uq_karesemenyek_szam` (`kar_szam`),
  ADD KEY `ix_karesemenyek_kotveny` (`kotveny_id`),
  ADD KEY `ix_karesemenyek_statusz` (`statusz`,`bejelentes_datum`);

--
-- A tábla indexei `kar_fotok`
--
ALTER TABLE `kar_fotok`
  ADD PRIMARY KEY (`foto_id`),
  ADD KEY `ix_kar_fotok_kar` (`kar_id`);

--
-- A tábla indexei `kar_statusz_naplo`
--
ALTER TABLE `kar_statusz_naplo`
  ADD PRIMARY KEY (`naplo_id`),
  ADD KEY `ix_kar_naplo_kar` (`kar_id`,`idopont`),
  ADD KEY `fk_kar_naplo_user` (`modositotta`);

--
-- A tábla indexei `kotvenyek`
--
ALTER TABLE `kotvenyek`
  ADD PRIMARY KEY (`kotveny_id`),
  ADD UNIQUE KEY `uq_kotvenyek_szam` (`kotveny_szam`),
  ADD KEY `ix_kotvenyek_jarmu_tulaj` (`jarmu_id`,`felhasznalo_id`),
  ADD KEY `ix_kotvenyek_felhasznalo` (`felhasznalo_id`,`statusz`),
  ADD KEY `ix_kotvenyek_csomag` (`csomag_id`),
  ADD KEY `ix_kotvenyek_lejarat` (`statusz`,`lejarati_datum`);

--
-- A tábla indexei `pont_egyenleg`
--
ALTER TABLE `pont_egyenleg`
  ADD PRIMARY KEY (`egyenleg_id`),
  ADD UNIQUE KEY `uq_egyenleg_felhasznalo` (`felhasznalo_id`);

--
-- A tábla indexei `pont_tranzakciok`
--
ALTER TABLE `pont_tranzakciok`
  ADD PRIMARY KEY (`tranzakcio_id`),
  ADD UNIQUE KEY `uq_pont_karbantartas` (`karbantartas_id`),
  ADD UNIQUE KEY `uq_pont_bevaltas` (`bevaltas_id`),
  ADD KEY `ix_pont_user` (`felhasznalo_id`,`letrehozva`);

--
-- A kiírt táblák AUTO_INCREMENT értéke
--

--
-- AUTO_INCREMENT a táblához `befizetesek`
--
ALTER TABLE `befizetesek`
  MODIFY `befizetes_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT a táblához `biztositasi_csomagok`
--
ALTER TABLE `biztositasi_csomagok`
  MODIFY `csomag_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT a táblához `felhasznalok`
--
ALTER TABLE `felhasznalok`
  MODIFY `felhasznalo_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT a táblához `jarmuvek`
--
ALTER TABLE `jarmuvek`
  MODIFY `jarmu_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT a táblához `jutalmak`
--
ALTER TABLE `jutalmak`
  MODIFY `jutalom_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT a táblához `jutalom_bevaltasok`
--
ALTER TABLE `jutalom_bevaltasok`
  MODIFY `bevaltas_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT a táblához `karbantartasok`
--
ALTER TABLE `karbantartasok`
  MODIFY `karbantartas_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT a táblához `karesemenyek`
--
ALTER TABLE `karesemenyek`
  MODIFY `kar_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT a táblához `kar_fotok`
--
ALTER TABLE `kar_fotok`
  MODIFY `foto_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT a táblához `kar_statusz_naplo`
--
ALTER TABLE `kar_statusz_naplo`
  MODIFY `naplo_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT a táblához `kotvenyek`
--
ALTER TABLE `kotvenyek`
  MODIFY `kotveny_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT a táblához `pont_egyenleg`
--
ALTER TABLE `pont_egyenleg`
  MODIFY `egyenleg_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT a táblához `pont_tranzakciok`
--
ALTER TABLE `pont_tranzakciok`
  MODIFY `tranzakcio_id` int(11) NOT NULL AUTO_INCREMENT;

-- --------------------------------------------------------

--
-- Nézet szerkezete `v_befizetesek_reszletek`
--
DROP TABLE IF EXISTS `v_befizetesek_reszletek`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `v_befizetesek_reszletek`  AS SELECT `b`.`befizetes_id` AS `befizetes_id`, `k`.`felhasznalo_id` AS `felhasznalo_id`, `k`.`kotveny_id` AS `kotveny_id`, `k`.`kotveny_szam` AS `kotveny_szam`, concat(`cs`.`csomag_neve`,' – ',`b`.`idoszak`) AS `megnevezes`, `cs`.`csomag_neve` AS `csomag_neve`, `b`.`idoszak` AS `idoszak`, `j`.`jarmu_id` AS `jarmu_id`, concat(`j`.`gyarto`,' ',`j`.`modell`) AS `jarmu_nev`, `j`.`rendszam` AS `rendszam`, `b`.`osszeg` AS `osszeg`, `b`.`hatarido` AS `hatarido`, `b`.`statusz` AS `statusz`, `b`.`fizetesi_datum` AS `fizetesi_datum`, CASE WHEN `b`.`statusz` = 'fuggoben' AND `b`.`hatarido` < curdate() THEN 1 ELSE 0 END AS `kesedelmes` FROM (((`befizetesek` `b` join `kotvenyek` `k` on(`k`.`kotveny_id` = `b`.`kotveny_id`)) join `jarmuvek` `j` on(`j`.`jarmu_id` = `k`.`jarmu_id`)) join `biztositasi_csomagok` `cs` on(`cs`.`csomag_id` = `k`.`csomag_id`)) ;

-- --------------------------------------------------------

--
-- Nézet szerkezete `v_felhasznalo_attekintes`
--
DROP TABLE IF EXISTS `v_felhasznalo_attekintes`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `v_felhasznalo_attekintes`  AS SELECT `f`.`felhasznalo_id` AS `felhasznalo_id`, `f`.`nev` AS `nev`, (select count(0) from `jarmuvek` `j` where `j`.`felhasznalo_id` = `f`.`felhasznalo_id`) AS `jarmu_db`, (select count(0) from `kotvenyek` `k` where `k`.`felhasznalo_id` = `f`.`felhasznalo_id` and `k`.`statusz` = 'aktiv') AS `aktiv_kotveny_db`, coalesce(`pe`.`aktualis_pontszam`,0) AS `aktualis_pontszam`, (select count(0) from (`karbantartasok` `kb` join `jarmuvek` `j2` on(`j2`.`jarmu_id` = `kb`.`jarmu_id`)) where `j2`.`felhasznalo_id` = `f`.`felhasznalo_id` and `kb`.`allapot` = 'esedekes') AS `nyitott_karbantartas_db`, (select count(0) from (`karesemenyek` `ke` join `kotvenyek` `k2` on(`k2`.`kotveny_id` = `ke`.`kotveny_id`)) where `k2`.`felhasznalo_id` = `f`.`felhasznalo_id` and `ke`.`statusz` = 'elbiralas_alatt') AS `nyitott_karesemeny_db`, (select `ju`.`szukseges_pont` from `jutalmak` `ju` where `ju`.`aktiv` = 1 and `ju`.`szukseges_pont` > coalesce(`pe`.`aktualis_pontszam`,0) order by `ju`.`szukseges_pont` limit 1) AS `kovetkezo_jutalom_pont`, (select `ju`.`jutalom_neve` from `jutalmak` `ju` where `ju`.`aktiv` = 1 and `ju`.`szukseges_pont` > coalesce(`pe`.`aktualis_pontszam`,0) order by `ju`.`szukseges_pont` limit 1) AS `kovetkezo_jutalom_neve` FROM (`felhasznalok` `f` left join `pont_egyenleg` `pe` on(`pe`.`felhasznalo_id` = `f`.`felhasznalo_id`)) ;

-- --------------------------------------------------------

--
-- Nézet szerkezete `v_felhasznalo_jutalmak`
--
DROP TABLE IF EXISTS `v_felhasznalo_jutalmak`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `v_felhasznalo_jutalmak`  AS SELECT `f`.`felhasznalo_id` AS `felhasznalo_id`, `ju`.`jutalom_id` AS `jutalom_id`, `ju`.`jutalom_neve` AS `jutalom_neve`, `ju`.`szukseges_pont` AS `szukseges_pont`, `ju`.`kedvezmeny_szazalek` AS `kedvezmeny_szazalek`, coalesce(`pe`.`aktualis_pontszam`,0) AS `aktualis_pontszam`, CASE WHEN coalesce(`pe`.`aktualis_pontszam`,0) >= `ju`.`szukseges_pont` THEN 1 ELSE 0 END AS `bevalthato`, (select count(0) from `jutalom_bevaltasok` `jb` where `jb`.`felhasznalo_id` = `f`.`felhasznalo_id` and `jb`.`jutalom_id` = `ju`.`jutalom_id`) AS `bevaltva_db` FROM ((`felhasznalok` `f` join `jutalmak` `ju`) left join `pont_egyenleg` `pe` on(`pe`.`felhasznalo_id` = `f`.`felhasznalo_id`)) WHERE `ju`.`aktiv` = 1 AND `f`.`szerepkor` = 'felhasznalo' ;

-- --------------------------------------------------------

--
-- Nézet szerkezete `v_jarmuvek_kotvenyekkel`
--
DROP TABLE IF EXISTS `v_jarmuvek_kotvenyekkel`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `v_jarmuvek_kotvenyekkel`  AS SELECT `j`.`jarmu_id` AS `jarmu_id`, `j`.`felhasznalo_id` AS `felhasznalo_id`, concat(`j`.`gyarto`,' ',`j`.`modell`) AS `jarmu_nev`, `j`.`gyarto` AS `gyarto`, `j`.`modell` AS `modell`, `j`.`rendszam` AS `rendszam`, `j`.`gyartasi_ev` AS `gyartasi_ev`, `j`.`becsult_ertek` AS `becsult_ertek`, `j`.`telematika_aktiv` AS `telematika_aktiv`, `k`.`kotveny_id` AS `kotveny_id`, `k`.`kotveny_szam` AS `kotveny_szam`, `k`.`statusz` AS `kotveny_statusz`, `cs`.`csomag_neve` AS `csomag_neve`, `cs`.`tipus` AS `biztositas_tipus` FROM ((`jarmuvek` `j` left join `kotvenyek` `k` on(`k`.`jarmu_id` = `j`.`jarmu_id` and `k`.`statusz` in ('fuggoben','aktiv'))) left join `biztositasi_csomagok` `cs` on(`cs`.`csomag_id` = `k`.`csomag_id`)) ;

-- --------------------------------------------------------

--
-- Nézet szerkezete `v_karbantartasok_reszletek`
--
DROP TABLE IF EXISTS `v_karbantartasok_reszletek`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `v_karbantartasok_reszletek`  AS SELECT `kb`.`karbantartas_id` AS `karbantartas_id`, `j`.`felhasznalo_id` AS `felhasznalo_id`, `j`.`jarmu_id` AS `jarmu_id`, concat(`j`.`gyarto`,' ',`j`.`modell`) AS `jarmu_nev`, `j`.`rendszam` AS `rendszam`, `kb`.`megnevezes` AS `megnevezes`, `kb`.`esedekesseg_datum` AS `esedekesseg_datum`, `kb`.`allapot` AS `allapot`, `kb`.`jutalom_pont` AS `jutalom_pont`, `kb`.`elvegezve_datum` AS `elvegezve_datum`, to_days(`kb`.`esedekesseg_datum`) - to_days(curdate()) AS `napok_hatra` FROM (`karbantartasok` `kb` join `jarmuvek` `j` on(`j`.`jarmu_id` = `kb`.`jarmu_id`)) ;

-- --------------------------------------------------------

--
-- Nézet szerkezete `v_karesemenyek_reszletek`
--
DROP TABLE IF EXISTS `v_karesemenyek_reszletek`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `v_karesemenyek_reszletek`  AS SELECT `ke`.`kar_id` AS `kar_id`, `ke`.`kar_szam` AS `kar_szam`, `k`.`felhasznalo_id` AS `felhasznalo_id`, `k`.`kotveny_id` AS `kotveny_id`, `k`.`kotveny_szam` AS `kotveny_szam`, `j`.`jarmu_id` AS `jarmu_id`, concat(`j`.`gyarto`,' ',`j`.`modell`) AS `jarmu_nev`, `j`.`rendszam` AS `rendszam`, `ke`.`esemeny_datum` AS `esemeny_datum`, `ke`.`helyszin` AS `helyszin`, `ke`.`leiras` AS `leiras`, `ke`.`igenyelt_osszeg` AS `igenyelt_osszeg`, `ke`.`kifizetett_osszeg` AS `kifizetett_osszeg`, `ke`.`statusz` AS `statusz`, `ke`.`bejelentes_datum` AS `bejelentes_datum`, (select count(0) from `kar_fotok` `kf` where `kf`.`kar_id` = `ke`.`kar_id`) AS `foto_db` FROM ((`karesemenyek` `ke` join `kotvenyek` `k` on(`k`.`kotveny_id` = `ke`.`kotveny_id`)) join `jarmuvek` `j` on(`j`.`jarmu_id` = `k`.`jarmu_id`)) ;

-- --------------------------------------------------------

--
-- Nézet szerkezete `v_kotvenyek_reszletek`
--
DROP TABLE IF EXISTS `v_kotvenyek_reszletek`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `v_kotvenyek_reszletek`  AS SELECT `k`.`kotveny_id` AS `kotveny_id`, `k`.`kotveny_szam` AS `kotveny_szam`, `k`.`felhasznalo_id` AS `felhasznalo_id`, `k`.`statusz` AS `statusz`, `k`.`kezdeti_datum` AS `kezdeti_datum`, `k`.`lejarati_datum` AS `lejarati_datum`, `k`.`fizetett_dij` AS `fizetett_dij`, `j`.`jarmu_id` AS `jarmu_id`, concat(`j`.`gyarto`,' ',`j`.`modell`) AS `jarmu_nev`, `j`.`rendszam` AS `rendszam`, `j`.`becsult_ertek` AS `becsult_ertek`, `cs`.`csomag_id` AS `csomag_id`, `cs`.`csomag_neve` AS `csomag_neve`, `cs`.`tipus` AS `biztositas_tipus`, `cs`.`fedezet_leiras` AS `fedezet_leiras`, `cs`.`asszisztencia_leiras` AS `asszisztencia_leiras`, `cs`.`alap_onresz` AS `alap_onresz` FROM ((`kotvenyek` `k` join `jarmuvek` `j` on(`j`.`jarmu_id` = `k`.`jarmu_id`)) join `biztositasi_csomagok` `cs` on(`cs`.`csomag_id` = `k`.`csomag_id`)) ;

--
-- Megkötések a kiírt táblákhoz
--

--
-- Megkötések a táblához `befizetesek`
--
ALTER TABLE `befizetesek`
  ADD CONSTRAINT `fk_befizetesek_kotveny` FOREIGN KEY (`kotveny_id`) REFERENCES `kotvenyek` (`kotveny_id`);

--
-- Megkötések a táblához `jarmuvek`
--
ALTER TABLE `jarmuvek`
  ADD CONSTRAINT `fk_jarmuvek_felhasznalo` FOREIGN KEY (`felhasznalo_id`) REFERENCES `felhasznalok` (`felhasznalo_id`);

--
-- Megkötések a táblához `jutalom_bevaltasok`
--
ALTER TABLE `jutalom_bevaltasok`
  ADD CONSTRAINT `fk_bevaltas_jutalom` FOREIGN KEY (`jutalom_id`) REFERENCES `jutalmak` (`jutalom_id`),
  ADD CONSTRAINT `fk_bevaltas_user` FOREIGN KEY (`felhasznalo_id`) REFERENCES `felhasznalok` (`felhasznalo_id`);

--
-- Megkötések a táblához `karbantartasok`
--
ALTER TABLE `karbantartasok`
  ADD CONSTRAINT `fk_karbantartasok_jarmu` FOREIGN KEY (`jarmu_id`) REFERENCES `jarmuvek` (`jarmu_id`) ON DELETE CASCADE;

--
-- Megkötések a táblához `karesemenyek`
--
ALTER TABLE `karesemenyek`
  ADD CONSTRAINT `fk_karesemenyek_kotveny` FOREIGN KEY (`kotveny_id`) REFERENCES `kotvenyek` (`kotveny_id`);

--
-- Megkötések a táblához `kar_fotok`
--
ALTER TABLE `kar_fotok`
  ADD CONSTRAINT `fk_kar_fotok_kar` FOREIGN KEY (`kar_id`) REFERENCES `karesemenyek` (`kar_id`) ON DELETE CASCADE;

--
-- Megkötések a táblához `kar_statusz_naplo`
--
ALTER TABLE `kar_statusz_naplo`
  ADD CONSTRAINT `fk_kar_naplo_kar` FOREIGN KEY (`kar_id`) REFERENCES `karesemenyek` (`kar_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_kar_naplo_user` FOREIGN KEY (`modositotta`) REFERENCES `felhasznalok` (`felhasznalo_id`) ON DELETE SET NULL;

--
-- Megkötések a táblához `kotvenyek`
--
ALTER TABLE `kotvenyek`
  ADD CONSTRAINT `fk_kotvenyek_csomag` FOREIGN KEY (`csomag_id`) REFERENCES `biztositasi_csomagok` (`csomag_id`),
  ADD CONSTRAINT `fk_kotvenyek_jarmu_tulaj` FOREIGN KEY (`jarmu_id`,`felhasznalo_id`) REFERENCES `jarmuvek` (`jarmu_id`, `felhasznalo_id`);

--
-- Megkötések a táblához `pont_egyenleg`
--
ALTER TABLE `pont_egyenleg`
  ADD CONSTRAINT `fk_egyenleg_felhasznalo` FOREIGN KEY (`felhasznalo_id`) REFERENCES `felhasznalok` (`felhasznalo_id`) ON DELETE CASCADE;

--
-- Megkötések a táblához `pont_tranzakciok`
--
ALTER TABLE `pont_tranzakciok`
  ADD CONSTRAINT `fk_pont_bevaltas` FOREIGN KEY (`bevaltas_id`) REFERENCES `jutalom_bevaltasok` (`bevaltas_id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_pont_karbantartas` FOREIGN KEY (`karbantartas_id`) REFERENCES `karbantartasok` (`karbantartas_id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_pont_user` FOREIGN KEY (`felhasznalo_id`) REFERENCES `felhasznalok` (`felhasznalo_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
