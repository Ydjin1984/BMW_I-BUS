package com.e39.ak.e39ibus.app.r1.b;

/* JADX INFO: compiled from: CodesLCMLSZ.java */
/* JADX INFO: loaded from: classes.dex */
public class d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final i[] f5760a = {new i(10, "RAM-Fehler des Mikro-Prozessors"), new i(11, "ROM-Fehler des Mikro-Prozessors"), new i(12, "EEPROM-Fehler des Mikro-Prozessors"), new i(13, "redundante Eingaenge melden Widerspruch"), new i(14, "PowerMOS-Statusleitung 1 staendig aktiv"), new i(15, "PowerMOS-Statusleitung 2 staendig aktiv"), new i(16, "PowerMOS-Statusleitung 3 staendig aktiv"), new i(17, "Reserve Block 1"), new i(20, "Bremslichtschalter, Leitung offen"), new i(21, "Bremslichtschalter, Kurzschluss gegen Masse"), new i(22, "LWR-Potentiometer offen"), new i(23, "Dimmer-Potentiometer offen"), new i(24, "Verbindung zum AHM ist gestoert"), new i(25, "BLK-Schalter / Leitung, Kurzschluss gegen Masse"), new i(26, "FL-/LH-Schalter, Kurzschluss gegen Masse"), new i(27, "Reserve Block 2"), new i(28, "Reserve Block 2"), new i(29, "Reserve Block 2"), new i(30, "Fehler am Treiberbaustein LWR"), new i(31, "Ansteuerung Q21/Q22 LWR"), new i(32, "Ansteuerung Q11/Q12 LWR"), new i(33, "Reserve Block 3"), new i(40, "thermischer Oelsensor defekt"), new i(41, "Reserve Block 4"), new i(42, "Reserve Block 4"), new i(50, "eine Klemme 30 fehlt"), new i(51, "Klemme R fehlt"), new i(52, "Klemme 15 fehlt"), new i(53, "Reserve Block 5"), new i(54, "Reserve Block 5"), new i(60, "Fehler Kommunikation mit Regen/Licht - Sensor"), new i(61, "Energiesparmode aktiv"), new i(62, "Fehler ALC Steuergerät"), new i(63, "Reserve Block 6"), new i(64, "Reserve Block 6"), new i(70, "sporadischer Fehler beim Ansteuern des LWR-Treibers"), new i(71, "Reserve Block 7"), new i(72, "Reserve Block 7"), new i(73, "Reserve Block 7"), new i(80, "EEPROM CCM"), new i(81, "Panzertuer offen"), new i(82, "Bremsfluessigkeit pruefen"), new i(83, "Oeldruck Motor"), new i(84, "Kuehlwassertemperatur"), new i(85, "Katalysator zu heiss"), new i(86, "Einspritzanlage"), new i(87, "Niveauregulierung"), new i(88, "Motornotprogramm"), new i(89, "Getriebenotprogramm"), new i(90, "Bremsbelaege"), new i(91, "Waschwasserstand"), new i(92, "Luftanlage pruefen"), new i(93, "Feuerloeschanlage pruefen"), new i(94, "Funkschluessel-Batterie"), new i(95, "Kuehlwasser pruefen"), new i(96, "Oelstand Motor, TOG"), new i(97, "Reifen defekt"), new i(98, "SBE-MRS-Fehler"), new i(99, "Getriebe ueberhitzt"), new i(100, "Reserve Block 9"), new i(101, "Reserve Block 9"), new i(102, "Reserve Block 9"), new i(103, "Reserve Block 9"), new i(104, "Reserve Block 9"), new i(105, "Reserve Block 9"), new i(106, "Reserve Block 9"), new i(107, "Reserve Block 9"), new i(108, "Reserve Block 9"), new i(109, "Reserve Block 9"), new i(110, "Reserve Block A"), new i(120, "Abblendlicht links defekt"), new i(121, "Abblendlicht rechts defekt"), new i(122, "Standlicht vorne links defekt"), new i(123, "Standlicht vorne rechts defekt"), new i(124, "Blinker vorne links defekt"), new i(125, "Blinker vorne rechts defekt"), new i(126, "Nebelscheinwerfer rechts defekt"), new i(127, "Nebelscheinwerfer links defekt"), new i(128, "Fernlicht links defekt"), new i(129, "Fernlicht rechts defekt"), new i(140, "Ruecklicht links defekt"), new i(141, "Ruecklicht rechts defekt"), new i(142, "Ruecklicht innen links defekt"), new i(143, "Ruecklicht innen rechts defekt"), new i(144, "Blinker hinten links defekt"), new i(145, "Blinker hinten rechts defekt"), new i(146, "Bremslicht links defekt"), new i(147, "Bremslicht rechts defekt"), new i(148, "Nebelschlusslicht links defekt"), new i(149, "Nebelschlusslicht rechts defekt"), new i(150, "Rueckfahrscheinwerfer links defekt"), new i(151, "Rueckfahrscheinwerfer rechts defekt"), new i(152, "Bremslicht mitte defekt"), new i(153, "Kennzeichenlicht defekt"), new i(255, "unbekannter Fehlerort")};

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final i[] f5761b = {new i(10, "RAM-Fehler des Mikro-Prozessors"), new i(11, "ROM-Fehler des Mikro-Prozessors"), new i(12, "EEPROM-Fehler des Mikro-Prozessors"), new i(13, "Diagnose-Leitung U12/2 defekt"), new i(14, "Diagnose-Leitung U12/1 defekt"), new i(15, "Diagnose-Leitung U11/2 defekt"), new i(16, "Kl. 30 A fehlerhaft"), new i(17, "Kl. 30 B fehlerhaft"), new i(18, "Diagnose-Leitung U11/1 defekt"), new i(19, "Diagnose-Leitung U10 defekt"), new i(20, "Leitung Bremslichtschalter, Unterbrechung"), new i(21, "Leitung Bremslichtschalter, Kurzschluss gegen Masse"), new i(22, "Leitung / Schalter Blinker, Kurzschluss gegen Masse"), new i(23, "Leitung / Schalter Fernlicht/Lichthupe, Kurzschluss gegen Masse"), new i(24, "Verbindung zum AHM ist gestoert"), new i(25, "Abblendlichtschalter- Eingaenge widerspruechlich"), new i(26, "Reserve Block 2"), new i(27, "Reserve Block 2"), new i(30, "Steuergeraetefehler im LWR-Teil"), new i(31, "Spulen Schrittmotoren defekt"), new i(32, "Reserve Block 3"), new i(33, "LWR, vorderer Beladungssensor Unterbrechung"), new i(34, "LWR, vorderer Beladungssensor Kurzschluss nach Masse"), new i(35, "LWR, hinterer Beladungssensor Unterbrechung"), new i(36, "LWR, hinterer Beladungssensor Kurzschluss nach Masse"), new i(37, "Reserve Block 3"), new i(40, "Klemme R fehlt"), new i(41, "Klemme 15 fehlt"), new i(42, "LWR-Poti defekt"), new i(43, "Dimmer-Poti defekt"), new i(44, "Reserve Block 4"), new i(45, "Reserve Block 4"), new i(46, "Reserve Block 4"), new i(47, "Reserve Block 4"), new i(50, "Bremslicht Mitte defekt"), new i(51, "Positionslicht rechts vorn defekt"), new i(52, "Bremslicht (E46/5 > 09/01: Schlusslicht) links defekt"), new i(53, "Bremslicht (E46/5 > 09/01: Schlusslicht) rechts defekt"), new i(54, "Blinker links vorn defekt"), new i(55, "Blinker rechts vorn defekt"), new i(56, "Positionslicht links vorn defekt"), new i(57, "Fernlicht  (E85 > 01/06: Positionslicht vorn) links defekt"), new i(58, "Fernlicht  (E85 > 01/06: Positionslicht vorn) rechts defekt"), new i(59, "Schlusslicht (E46/5 > 09/01: Bremslicht) links defekt"), new i(60, "Kennzeichenlicht defekt"), new i(61, "Schlusslicht (E46/5 > 09/01: Bremslicht) rechts defekt"), new i(62, "Nebelschlusslicht (E46/4 > 09/01: Schlusslicht 2 links,  E85US > 01/06: zweistufiges Bremslicht links) defekt"), new i(63, "Blinker links hinten defekt"), new i(64, "Blinker rechts hinten defekt"), new i(65, "Abblendlicht rechts defekt"), new i(66, "Abblendlicht links defekt"), new i(67, "Zusatzblinker links defekt"), new i(68, "Zusatzblinker rechts defekt"), new i(69, "Schlusslicht 2 (E85: Blinker vorn) rechts defekt"), new i(70, "Schlusslicht 3 (E85: Blinker vorn) links defekt"), new i(71, "Schlusslicht 3 (E85 > 01/06: zweistufiges Bremslicht) rechts defekt"), new i(72, "ein Scheinwerfer nicht aktiviert wegen Blendgefahr durch Kurvenlicht"), new i(73, "Reserve Block 7"), new i(74, "Anhaenger, Blinker links defekt"), new i(75, "Anhaenger, Blinker rechts defekt"), new i(76, "Reserve Block 7"), new i(77, "Reserve Block 7"), new i(80, "sporadischer Fehler bei Ansteuerung LWR-Treiber"), new i(81, "FWT-Mode"), new i(255, "unbekannter Fehlerort")};

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final i[] f5762c = {new i(0, "Bremslichtschalter defekt"), new i(1, "Leitung Dimmerpoti, Unterbrechung"), new i(2, "Klemme 15"), new i(3, "Klemme 30, A oder B fehlt"), new i(4, "Kommunikation Anhaengermodul unterbrochen"), new i(5, "LM-interner Datenbus defekt"), new i(6, "LM-interne Schalterabfrageschaltung defekt"), new i(7, "LM-interne Versorgungsspannung fehlerhaft"), new i(255, "unbekannte Fehlerart")};

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final i[] f5763d = {new i(0, "Fehler momentan nicht vorhanden"), new i(32, "Fehler momentan vorhanden")};

    public static String a(int i2) {
        for (i iVar : f5760a) {
            if (iVar.f5788a == i2) {
                return iVar.f5789b;
            }
        }
        i[] iVarArr = f5760a;
        return iVarArr[iVarArr.length - 1].f5789b;
    }

    public static String b(int i2) {
        i[] iVarArr = f5763d;
        return (i2 & iVarArr[1].f5788a) == iVarArr[1].f5788a ? iVarArr[1].f5789b : iVarArr[0].f5789b;
    }

    public static String c(int i2) {
        for (i iVar : f5762c) {
            if (iVar.f5788a == i2) {
                return iVar.f5789b;
            }
        }
        i[] iVarArr = f5762c;
        return iVarArr[iVarArr.length - 1].f5789b;
    }

    public static String d(int i2) {
        for (i iVar : f5761b) {
            if (iVar.f5788a == i2) {
                return iVar.f5789b;
            }
        }
        i[] iVarArr = f5761b;
        return iVarArr[iVarArr.length - 1].f5789b;
    }
}
