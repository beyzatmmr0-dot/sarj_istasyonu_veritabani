-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Anamakine: 127.0.0.1
-- Üretim Zamanı: 16 Ara 2026, 13:26:02
-- Sunucu sürümü: 10.4.32-MariaDB
-- PHP Sürümü: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Veritabanı: `sarj_denemee`
--

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `araclar`
--

CREATE TABLE `araclar` (
  `AracID` int(11) NOT NULL,
  `KullaniciID` int(11) NOT NULL,
  `Plaka` varchar(15) NOT NULL,
  `Marka` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Tablo döküm verisi `araclar`
--

INSERT INTO `araclar` (`AracID`, `KullaniciID`, `Plaka`, `Marka`) VALUES
(1, 1, '60 AA 100', 'Togg'),
(2, 1, '60 AA 101', 'Renault'),
(3, 2, '55 BB 200', 'Tesla');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `istasyonlar`
--

CREATE TABLE `istasyonlar` (
  `IstasyonID` int(11) NOT NULL,
  `IstasyonAdi` varchar(100) NOT NULL,
  `Sehir` varchar(50) NOT NULL,
  `BirimFiyat` decimal(8,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Tablo döküm verisi `istasyonlar`
--

INSERT INTO `istasyonlar` (`IstasyonID`, `IstasyonAdi`, `Sehir`, `BirimFiyat`) VALUES
(1, 'Niksar Merkez', 'Tokat', 9.00),
(2, 'Samsun Sahil', 'Samsun', 14.00);

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `kullanicilar`
--

CREATE TABLE `kullanicilar` (
  `KullaniciID` int(11) NOT NULL,
  `ADSoyad` varchar(100) NOT NULL,
  `Telefon` varchar(15) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Tablo döküm verisi `kullanicilar`
--

INSERT INTO `kullanicilar` (`KullaniciID`, `ADSoyad`, `Telefon`) VALUES
(1, 'Ali Yıldız', '0505 250 05 01'),
(2, 'Ece Aydın', '0505 050 05 05');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `odemeler`
--

CREATE TABLE `odemeler` (
  `OdemeID` int(11) NOT NULL,
  `IslemID` int(11) NOT NULL,
  `Tutar` decimal(8,2) NOT NULL,
  `OdemeYontemi` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Tablo döküm verisi `odemeler`
--

INSERT INTO `odemeler` (`OdemeID`, `IslemID`, `Tutar`, `OdemeYontemi`) VALUES
(1, 1, 270.00, 'Kredi Kartı'),
(2, 2, 280.00, 'Mobil Uygulama'),
(3, 3, 560.00, 'Banka Kartı');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `sarjislemleri`
--

CREATE TABLE `sarjislemleri` (
  `IslemID` int(11) NOT NULL,
  `AracID` int(11) NOT NULL,
  `IstasyonID` int(11) NOT NULL,
  `Tarih` datetime NOT NULL,
  `EnerjiKWh` decimal(8,2) NOT NULL,
  `BirimFiyat` decimal(8,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Tablo döküm verisi `sarjislemleri`
--

INSERT INTO `sarjislemleri` (`IslemID`, `AracID`, `IstasyonID`, `Tarih`, `EnerjiKWh`, `BirimFiyat`) VALUES
(1, 1, 1, '2026-12-10 09:00:00', 30.00, 9.00),
(2, 2, 2, '2026-12-12 14:00:00', 20.00, 14.00),
(3, 3, 2, '2026-12-14 18:30:00', 40.00, 14.00);

--
-- Dökümü yapılmış tablolar için indeksler
--

--
-- Tablo için indeksler `araclar`
--
ALTER TABLE `araclar`
  ADD PRIMARY KEY (`AracID`),
  ADD UNIQUE KEY `Plaka` (`Plaka`),
  ADD KEY `KullaniciID` (`KullaniciID`);

--
-- Tablo için indeksler `istasyonlar`
--
ALTER TABLE `istasyonlar`
  ADD PRIMARY KEY (`IstasyonID`),
  ADD UNIQUE KEY `IstasyonAdi` (`IstasyonAdi`);

--
-- Tablo için indeksler `kullanicilar`
--
ALTER TABLE `kullanicilar`
  ADD PRIMARY KEY (`KullaniciID`);

--
-- Tablo için indeksler `odemeler`
--
ALTER TABLE `odemeler`
  ADD PRIMARY KEY (`OdemeID`),
  ADD UNIQUE KEY `IslemID` (`IslemID`);

--
-- Tablo için indeksler `sarjislemleri`
--
ALTER TABLE `sarjislemleri`
  ADD PRIMARY KEY (`IslemID`),
  ADD KEY `AracID` (`AracID`),
  ADD KEY `IstasyonID` (`IstasyonID`);

--
-- Dökümü yapılmış tablolar için AUTO_INCREMENT değeri
--

--
-- Tablo için AUTO_INCREMENT değeri `araclar`
--
ALTER TABLE `araclar`
  MODIFY `AracID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- Tablo için AUTO_INCREMENT değeri `istasyonlar`
--
ALTER TABLE `istasyonlar`
  MODIFY `IstasyonID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- Tablo için AUTO_INCREMENT değeri `kullanicilar`
--
ALTER TABLE `kullanicilar`
  MODIFY `KullaniciID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- Tablo için AUTO_INCREMENT değeri `odemeler`
--
ALTER TABLE `odemeler`
  MODIFY `OdemeID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Tablo için AUTO_INCREMENT değeri `sarjislemleri`
--
ALTER TABLE `sarjislemleri`
  MODIFY `IslemID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Dökümü yapılmış tablolar için kısıtlamalar
--

--
-- Tablo kısıtlamaları `araclar`
--
ALTER TABLE `araclar`
  ADD CONSTRAINT `araclar_ibfk_1` FOREIGN KEY (`KullaniciID`) REFERENCES `kullanicilar` (`KullaniciID`);

--
-- Tablo kısıtlamaları `odemeler`
--
ALTER TABLE `odemeler`
  ADD CONSTRAINT `odemeler_ibfk_1` FOREIGN KEY (`IslemID`) REFERENCES `sarjislemleri` (`IslemID`);

--
-- Tablo kısıtlamaları `sarjislemleri`
--
ALTER TABLE `sarjislemleri`
  ADD CONSTRAINT `sarjislemleri_ibfk_1` FOREIGN KEY (`AracID`) REFERENCES `araclar` (`AracID`),
  ADD CONSTRAINT `sarjislemleri_ibfk_2` FOREIGN KEY (`IstasyonID`) REFERENCES `istasyonlar` (`IstasyonID`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
