package com.e39.ak.e39ibus.app.r1.b;

/* JADX INFO: compiled from: CodesPDC.java */
/* JADX INFO: loaded from: classes.dex */
public class e {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final i[] f5764a = {new i(1, "Wandler vorne Mitte rechts"), new i(2, "Wandler vorne Mitte links"), new i(4, "Wandler vorne rechts"), new i(5, "Weggeber"), new i(6, "Wandler vorne links"), new i(8, "Wandler hinten Mitte rechts"), new i(9, "Tongeber vorne"), new i(10, "Wandler hinten Mitte links"), new i(12, "Wandler hinten rechts"), new i(13, "Wandler hinten links"), new i(19, "Taste"), new i(21, "Tongeber hinten"), new i(22, "Kontrollsignal"), new i(255, "unbekannter Fehlerort")};

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final i[] f5765b = {new i(16, "Wandler hinten links"), new i(17, "Wandler hinten rechts"), new i(18, "Wandler hinten Mitte links"), new i(19, "Wandler hinten Mitte rechts"), new i(20, "Wandler vorne links"), new i(21, "Wandler vorne rechts"), new i(22, "Wandler vorne Mitte links"), new i(23, "Wandler vorne Mitte rechts"), new i(24, "Spannung Wandler allgemein"), new i(32, "Tongeber hinten aus"), new i(33, "Tongeber hinten ein"), new i(34, "Tongeber vorne aus"), new i(35, "Tongeber vorne ein"), new i(36, "Funktionsanzeige aus"), new i(37, "Funktionsanzeige ein"), new i(38, "Weggeber"), new i(39, "Taste"), new i(40, "Mikrocomputer"), new i(255, "unbekannter Fehlerort")};

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final i[] f5766c = {new i(0, "--"), new i(2, "Wandlerleitung: Kurzschluss gegen Masse"), new i(3, "Leitungsunterbrechung"), new i(4, "Ausschwingfehler (Wandler schwingt zu lange nach)"), new i(5, "Schirm: Kurzschluss gegen Masse"), new i(6, "Kurzschluss Schirm Wandlerleitung"), new i(7, "Fehler momentan vorhanden"), new i(8, "sporadischer Fehler"), new i(16, "Kurzschluss gegen U-Batt"), new i(32, "Kurzschluss gegen Masse"), new i(48, "Leitungsunterbrechung"), new i(112, "Fehler momentan vorhanden"), new i(128, "sporadischer Fehler"), new i(255, "--")};

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final i[] f5767d = {new i(0, "--"), new i(1, "Kurzschluss Datenleitung gegen U-Batt"), new i(2, "Kurzschluss Versorgungs-/Datenleitung gegen Masse"), new i(3, "Leitungsunterbrechung"), new i(4, "Ausschwingfehler"), new i(5, "Fehler momentan vorhanden"), new i(6, "sporadischer Fehler"), new i(7, "Kurzschluss gegen U-Batt"), new i(8, "Kurzschluss gegen Masse"), new i(9, "Leitungsunterbrechung"), new i(10, "Fehler momentan vorhanden"), new i(11, "sporadischer Fehler"), new i(12, "Fehler im RAM"), new i(13, "Fehler Checksumme ROM"), new i(14, "Fehler Checksumme EEPROM"), new i(15, "Fehler momentan vorhanden"), new i(16, "sporadischer Fehler"), new i(255, "--")};

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private static final j[] f5768e = {new j(13, new int[]{255, 255, 0, 2, 0, 3, 0, 4, 0, 5, 0, 6, 0, 7, 0, 8}), new j(12, new int[]{255, 255, 0, 2, 0, 3, 0, 4, 0, 5, 0, 6, 0, 7, 0, 8}), new j(10, new int[]{255, 255, 0, 2, 0, 3, 0, 4, 0, 5, 0, 6, 0, 7, 0, 8}), new j(8, new int[]{255, 255, 0, 2, 0, 3, 0, 4, 0, 5, 0, 6, 0, 7, 0, 8}), new j(6, new int[]{255, 255, 0, 2, 0, 3, 0, 4, 0, 5, 0, 6, 0, 7, 0, 8}), new j(4, new int[]{255, 255, 0, 2, 0, 3, 0, 4, 0, 5, 0, 6, 0, 7, 0, 8}), new j(2, new int[]{255, 255, 0, 2, 0, 3, 0, 4, 0, 5, 0, 6, 0, 7, 0, 8}), new j(1, new int[]{255, 255, 0, 2, 0, 3, 0, 4, 0, 5, 0, 6, 0, 7, 0, 8}), new j(21, new int[]{0, 16, 0, 32, 0, 48, 255, 255, 255, 255, 255, 255, 0, 112, 0, 128}), new j(9, new int[]{0, 16, 0, 32, 0, 48, 255, 255, 255, 255, 255, 255, 0, 112, 0, 128}), new j(22, new int[]{0, 16, 0, 32, 0, 48, 255, 255, 255, 255, 255, 255, 0, 112, 0, 128}), new j(5, new int[]{0, 16, 0, 32, 0, 48, 255, 255, 255, 255, 255, 255, 0, 112, 0, 128}), new j(19, new int[]{0, 16, 0, 32, 0, 48, 255, 255, 255, 255, 255, 255, 0, 112, 0, 128})};

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private static final j[] f5769f = {new j(16, new int[]{0, 1, 0, 2, 0, 3, 0, 4, 0, 0, 0, 0, 0, 5, 0, 6}), new j(17, new int[]{0, 1, 0, 2, 0, 3, 0, 4, 0, 0, 0, 0, 0, 5, 0, 6}), new j(18, new int[]{0, 1, 0, 2, 0, 3, 0, 4, 0, 0, 0, 0, 0, 5, 0, 6}), new j(19, new int[]{0, 1, 0, 2, 0, 3, 0, 4, 0, 0, 0, 0, 0, 5, 0, 6}), new j(20, new int[]{0, 1, 0, 2, 0, 3, 0, 4, 0, 0, 0, 0, 0, 5, 0, 6}), new j(21, new int[]{0, 1, 0, 2, 0, 3, 0, 4, 0, 0, 0, 0, 0, 5, 0, 6}), new j(22, new int[]{0, 1, 0, 2, 0, 3, 0, 4, 0, 0, 0, 0, 0, 5, 0, 6}), new j(23, new int[]{0, 1, 0, 2, 0, 3, 0, 4, 0, 0, 0, 0, 0, 5, 0, 6}), new j(24, new int[]{0, 7, 0, 8, 0, 9, 255, 255, 0, 0, 0, 0, 0, 10, 0, 11}), new j(32, new int[]{0, 7, 0, 8, 0, 9, 255, 255, 0, 0, 0, 0, 0, 10, 0, 11}), new j(33, new int[]{0, 7, 0, 8, 0, 9, 255, 255, 0, 0, 0, 0, 0, 10, 0, 11}), new j(34, new int[]{0, 7, 0, 8, 0, 9, 255, 255, 0, 0, 0, 0, 0, 10, 0, 11}), new j(35, new int[]{0, 7, 0, 8, 0, 9, 255, 255, 0, 0, 0, 0, 0, 10, 0, 11}), new j(36, new int[]{0, 7, 0, 8, 0, 9, 255, 255, 0, 0, 0, 0, 0, 10, 0, 11}), new j(37, new int[]{0, 7, 0, 8, 0, 9, 255, 255, 0, 0, 0, 0, 0, 10, 0, 11}), new j(38, new int[]{0, 7, 0, 8, 0, 9, 255, 255, 0, 0, 0, 0, 0, 10, 0, 11}), new j(39, new int[]{0, 7, 0, 8, 0, 9, 255, 255, 0, 0, 0, 0, 0, 10, 0, 11}), new j(40, new int[]{0, 12, 0, 13, 0, 14, 255, 255, 0, 0, 0, 0, 0, 15, 0, 16})};

    public static String a(int i2) {
        for (i iVar : f5765b) {
            if (iVar.f5788a == i2) {
                return iVar.f5789b;
            }
        }
        i[] iVarArr = f5765b;
        return iVarArr[iVarArr.length - 1].f5789b;
    }

    public static String b(int i2) {
        for (i iVar : f5767d) {
            if (iVar.f5788a == i2) {
                return iVar.f5789b;
            }
        }
        i[] iVarArr = f5767d;
        return iVarArr[iVarArr.length - 1].f5789b;
    }

    public static String[] c(int i2, int i3) {
        String strSubstring;
        j[] jVarArr = f5769f;
        int length = jVarArr.length;
        int i4 = 0;
        while (true) {
            strSubstring = "";
            if (i4 >= length) {
                break;
            }
            j jVar = jVarArr[i4];
            if (jVar.f5790a == i2) {
                for (int i5 = 0; i5 < 8; i5++) {
                    int i6 = 1 << i5;
                    int i7 = (i3 & i6) == i6 ? jVar.f5791b[(i5 * 2) + 1] : jVar.f5791b[i5 * 2];
                    if (i7 != 0 && i7 != 255) {
                        strSubstring = strSubstring + b(i7) + ";";
                    }
                }
                break;
            }
            i4++;
        }
        if (strSubstring.length() > 0) {
            strSubstring = strSubstring.substring(0, strSubstring.length() - 1);
        }
        return strSubstring.split(";");
    }

    public static String d(int i2) {
        for (i iVar : f5764a) {
            if (iVar.f5788a == i2) {
                return iVar.f5789b;
            }
        }
        i[] iVarArr = f5764a;
        return iVarArr[iVarArr.length - 1].f5789b;
    }

    public static String e(int i2) {
        for (i iVar : f5766c) {
            if (iVar.f5788a == i2) {
                return iVar.f5789b;
            }
        }
        i[] iVarArr = f5766c;
        return iVarArr[iVarArr.length - 1].f5789b;
    }

    public static String[] f(int i2, int i3) {
        String strSubstring;
        j[] jVarArr = f5768e;
        int length = jVarArr.length;
        int i4 = 0;
        while (true) {
            strSubstring = "";
            if (i4 >= length) {
                break;
            }
            j jVar = jVarArr[i4];
            if (jVar.f5790a == i2) {
                for (int i5 = 0; i5 < 8; i5++) {
                    int i6 = 1 << i5;
                    int i7 = (i3 & i6) == i6 ? jVar.f5791b[(i5 * 2) + 1] : jVar.f5791b[i5 * 2];
                    if (i7 != 0 && i7 != 255) {
                        strSubstring = strSubstring + e(i7) + ";";
                    }
                }
                break;
            }
            i4++;
        }
        if (strSubstring.length() > 0) {
            strSubstring = strSubstring.substring(0, strSubstring.length() - 1);
        }
        return strSubstring.split(";");
    }

    public static int g(int i2) {
        i[] iVarArr = f5765b;
        return i2 > iVarArr.length + (-1) ? iVarArr[iVarArr.length - 1].f5788a : iVarArr[i2].f5788a;
    }
}
