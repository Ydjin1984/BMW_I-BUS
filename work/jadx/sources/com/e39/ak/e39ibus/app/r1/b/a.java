package com.e39.ak.e39ibus.app.r1.b;

/* JADX INFO: compiled from: CodesDSP.java */
/* JADX INFO: loaded from: classes.dex */
public class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final i[] f5739a = {new i(1, "I-BUS-Kollision"), new i(2, "kein polling des DSP"), new i(4, "kein I-BUS Echo am DSP"), new i(5, "unbekannten Diagnosebefehl erhalten"), new i(255, "unbekannter Fehlerort")};

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final i[] f5740b = {new i(1, "Fehler DSP_1"), new i(2, "Fehler DSP_2"), new i(3, "Fehler externes RAM"), new i(4, "Checksummenfehler Controller-Flash"), new i(5, "Checksummenfehler im internen EEPROM"), new i(6, "Checksummenfehler im externen EEPROM (Lear)"), new i(7, "Checksummenfehler im externen EEPROM (BMW)"), new i(8, "Initialisierungsfehler AK-Receiver"), new i(9, "Uebertemperatur InRoom1 - Subwooferabschaltung"), new i(16, "Uebertemperatur InRoom2 - Endstufenabschaltung"), new i(17, "Uebertemperatur Schaltnetzteil - Subwooferabschaltung"), new i(18, "Unterspannung Klemme 30 bei Selbsttest erkannt"), new i(19, "Unterspannung Radio ein bei Selbsttest erkannt"), new i(255, "unbekannter Fehlerort")};

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final i[] f5741c = {new i(1, "Fehler DSP_1"), new i(2, "Fehler DSP_2"), new i(3, "Fehler externes RAM"), new i(4, "Checksummenfehler Controller-Flash"), new i(5, "Checksummenfehler im internen EEPROM"), new i(6, "Checksummenfehler im externen EEPROM (Lear)"), new i(7, "Checksummenfehler im externen EEPROM (BMW)"), new i(8, "Initialisierungsfehler AK-Receiver"), new i(9, "Uebertemperatur 1 - Subwooferabschaltung"), new i(16, "Uebertemperatur 2 - Notabschaltung"), new i(18, "Unterspannung Klemme 30 bei Selbsttest erkannt"), new i(19, "Unterspannung Radio ein bei Selbsttest erkannt"), new i(255, "unbekannter Fehlerort")};

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final i[] f5742d = {new i(1, "Fehler DSP Funktion links"), new i(2, "Fehler DSP Funktion rechts"), new i(3, "Fehler externes RAM links"), new i(4, "Fehler externes RAM rechts"), new i(5, "DSP konnte nicht initialisiert werden"), new i(6, "Unterspannung Klemme 30 bei Selbsttest erkannt"), new i(7, "Unterspannung Radio ein bei Selbsttest erkannt"), new i(8, "Uebertemperatur SW-Kanal abgeschaltet"), new i(9, "Checksummenfehler im internen EEPROM (UTL)"), new i(16, "Checksummenfehler im externen EEPROM (UTL)"), new i(17, "Checksummenfehler im externen EEPROM (BMW)"), new i(255, "unbekannter Fehlerort")};

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private static final i[] f5743e = {new i(0, "Fehler momentan nicht vorhanden"), new i(32, "Fehler momentan vorhanden")};

    public static String a(int i2) {
        for (i iVar : f5742d) {
            if (iVar.f5788a == i2) {
                return iVar.f5789b;
            }
        }
        i[] iVarArr = f5742d;
        return iVarArr[iVarArr.length - 1].f5789b;
    }

    public static String b(int i2) {
        for (i iVar : f5741c) {
            if (iVar.f5788a == i2) {
                return iVar.f5789b;
            }
        }
        i[] iVarArr = f5741c;
        return iVarArr[iVarArr.length - 1].f5789b;
    }

    public static String c(int i2) {
        for (i iVar : f5739a) {
            if (iVar.f5788a == i2) {
                return iVar.f5789b;
            }
        }
        i[] iVarArr = f5739a;
        return iVarArr[iVarArr.length - 1].f5789b;
    }

    public static String d(int i2) {
        i[] iVarArr = f5743e;
        return (i2 & iVarArr[1].f5788a) == iVarArr[1].f5788a ? iVarArr[1].f5789b : iVarArr[0].f5789b;
    }

    public static String e(int i2) {
        for (i iVar : f5740b) {
            if (iVar.f5788a == i2) {
                return iVar.f5789b;
            }
        }
        i[] iVarArr = f5740b;
        return iVarArr[iVarArr.length - 1].f5789b;
    }

    public static String f(int i2, int i3) {
        if (i2 == 1) {
            return c(i3);
        }
        if (i2 != 6) {
            if (i2 == 3) {
                return e(i3);
            }
            if (i2 != 4) {
                return a(i3);
            }
        }
        return b(i3);
    }
}
