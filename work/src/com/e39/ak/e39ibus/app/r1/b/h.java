package com.e39.ak.e39ibus.app.r1.b;

/* JADX INFO: compiled from: ECUIdentity.java */
/* JADX INFO: loaded from: classes.dex */
public class h {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f5779a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f5780b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f5781c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f5782d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f5783e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public String f5784f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public int f5785g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f5786h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f5787i;
    public String j;
    public String k;

    public h() {
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:187:0x01f8 A[RETURN, SYNTHETIC] */
    public String a(String str) {
        str.hashCode();
        switch (str) {
            case "GM":
                int i2 = this.f5780b;
                if (i2 >= 0 && i2 < 32) {
                    return "ZKE4";
                }
                if (i2 >= 32 && i2 < 35) {
                    return "ZKE3 GM1";
                }
                if (i2 == 37) {
                    return "ZKE3 GM5";
                }
                if (i2 == 129) {
                    return "ZKE3 GM4";
                }
                if (i2 == 133) {
                    return "ZKE3 GM6";
                }
                if (i2 == 64 || i2 == 80 || i2 == 65 || i2 == 81 || i2 == 66 || i2 == 82) {
                    return "ZKE5";
                }
                if (i2 == 69 || i2 == 85 || i2 == 70 || i2 == 86) {
                    return "ZKE5 S12";
                }
                if (i2 == 160) {
                    return "BC1";
                }
                if (i2 == 163) {
                    return "BC1RD";
                }
                return "Unknown ECU Name";
            case "DSP":
                int i3 = this.f5780b;
                if (i3 == 1) {
                    return "DSP";
                }
                if (i3 == 3) {
                    return "TOP DSP";
                }
                if (i3 == 4) {
                    return "DSP2 R";
                }
                if (i3 == 5) {
                    return "DSP R50";
                }
                if (i3 == 6) {
                    return "TOP DSP2";
                }
                if (i3 >= 7) {
                    return "DSP2";
                }
                return "Unknown ECU Name";
            case "PDC":
                int i4 = this.f5780b;
                if (i4 == 0) {
                    return "PDCE38";
                }
                if (i4 == 1) {
                    return "PDCACT";
                }
                return "Unknown ECU Name";
            case "IHKA":
                if (Integer.parseInt(this.j.replaceAll(" ", "").substring(2, 4), 16) == 4) {
                    return "ATC40";
                }
                int i5 = this.f5780b;
                if (i5 == 0) {
                    return "IHKA38";
                }
                if (i5 == 1) {
                    return "IHKA38 2";
                }
                if (i5 == 2) {
                    return "IHKA38 3";
                }
                if (i5 == 4) {
                    return "IHKR38";
                }
                if (i5 == 16) {
                    return "IHKA36";
                }
                if (i5 == 32) {
                    return "IHKA39";
                }
                if (i5 == 33) {
                    return "IHKA39 2";
                }
                if (i5 == 34) {
                    return "IHKA39 3";
                }
                if (i5 == 35) {
                    return "IHKA39 4";
                }
                if (i5 == 80) {
                    return "IHKA39 5";
                }
                if (i5 == 36) {
                    return "IHR39";
                }
                if (i5 == 48) {
                    return "IHKA46";
                }
                if (i5 == 49 || i5 == 50) {
                    return "IHKA46 2";
                }
                if (i5 == 51) {
                    return "IHKA46 3";
                }
                if (i5 == 52) {
                    return "IHKR39";
                }
                if (i5 == 64) {
                    return "IHKS52";
                }
                if (i5 == 68) {
                    return "IHKR46";
                }
                if (i5 == 96) {
                    return "IHKA85";
                }
                if (i5 == 100 || i5 == 104) {
                    return "IHKS85";
                }
                if (i5 == 128) {
                    return "IHKAR50";
                }
                if (i5 == 129) {
                    return "IHKAR50R";
                }
                if (i5 == 131) {
                    return "IHKA83";
                }
                return "Unknown ECU Name";
            case "LCM/LSZ":
                int i6 = this.f5780b;
                if (i6 <= 9) {
                    return "LME38";
                }
                if (i6 == 16) {
                    return "LCM";
                }
                if (i6 == 17) {
                    return "LCM A";
                }
                if (i6 == 18 && this.f5779a == 22) {
                    return "LCM II";
                }
                if (i6 == 19 || (i6 == 18 && this.f5779a == 23)) {
                    return "LCM III";
                }
                if (i6 == 20) {
                    return "LCM IV";
                }
                if (i6 >= 32 && i6 <= 47) {
                    return "LSZ";
                }
                if (i6 == 48) {
                    return "LSZ 2";
                }
                if (i6 == 64) {
                    return "LM2 83";
                }
                return "Unknown ECU Name";
            default:
                return "Unknown ECU Name";
        }
    }

    String b(int i2) {
        if (i2 == 56) {
            return "Sachs";
        }
        if (i2 == 57) {
            return "ITT";
        }
        switch (i2) {
            case 1:
                return "Reinshagen => Delphi";
            case 2:
                return "Kostal";
            case 3:
                return "Hella";
            case 4:
                return "Siemens";
            case 5:
                return "Eaton";
            case 6:
                return "UTA";
            case 7:
                return "Helbako";
            case 8:
                return "Bosch";
            case 9:
                return "Loewe => Lear";
            default:
                switch (i2) {
                    case 16:
                        return "VDO";
                    case 17:
                        return "Valeo";
                    case 18:
                        return "MBB";
                    case 19:
                        return "Kammerer";
                    case 20:
                        return "SWF";
                    case 21:
                        return "Blaupunkt";
                    case 22:
                        return "Philips";
                    case 23:
                        return "Alpine";
                    case 24:
                        return "Teves";
                    case 25:
                        return "Elektromatik Suedafrika";
                    default:
                        switch (i2) {
                            case 32:
                                return "Becker";
                            case 33:
                                return "Preh";
                            case 34:
                                return "Alps";
                            case 35:
                                return "Motorola";
                            case 36:
                                return "Temic";
                            case 37:
                                return "Webasto";
                            case 38:
                                return "MotoMeter";
                            case 39:
                                return "Delphi PHI";
                            case 40:
                                return "DODUCO => BERU";
                            case 41:
                                return "DENSO";
                            default:
                                switch (i2) {
                                    case 48:
                                        return "NEC";
                                    case 49:
                                        return "DASA";
                                    case 50:
                                        return "Pioneer";
                                    case 51:
                                        return "Jatco";
                                    case 52:
                                        return "Fuba";
                                    case 53:
                                        return "UK-NSI";
                                    case 54:
                                        return "AABG";
                                    default:
                                        switch (i2) {
                                            case 64:
                                                return "FTE";
                                            case 65:
                                                return "Megamos";
                                            case 66:
                                                return "TRW";
                                            case 67:
                                                return "Wabco";
                                            case 68:
                                                return "ISAD Electronic Systems";
                                            case 69:
                                                return "HEC (Hella Electronics Corporation)";
                                            case 70:
                                                return "Gemel";
                                            case 71:
                                                return "ZF";
                                            case 72:
                                                return "GMPT";
                                            case 73:
                                                return "Harman Kardon";
                                            default:
                                                switch (i2) {
                                                    case 80:
                                                        return "Remes";
                                                    case 81:
                                                        return "ZF Lenksysteme";
                                                    case 82:
                                                        return "Magneti Marelli";
                                                    case 83:
                                                        return "Borg Instruments";
                                                    case 84:
                                                        return "GETRAG";
                                                    case 85:
                                                        return "BHTC (Behr Hella Thermocontrol)";
                                                    case 86:
                                                        return "Siemens VDO Automotive";
                                                    case 87:
                                                        return "Visteon";
                                                    case 88:
                                                        return "Autoliv";
                                                    case 89:
                                                        return "Haberl";
                                                    default:
                                                        switch (i2) {
                                                            case 96:
                                                                return "Magna Steyr";
                                                            case 97:
                                                                return "Marquardt";
                                                            case 98:
                                                                return "AB-Elektronik";
                                                            case 99:
                                                                return "Siemens VDO Borg";
                                                            case 100:
                                                                return "Hirschmann Electronics";
                                                            case 101:
                                                                return "Hoerbiger Electronics";
                                                            case 102:
                                                                return "Thyssen Krupp Automotive Mechatronics";
                                                            case 103:
                                                                return "Gentex GmbH";
                                                            case 104:
                                                                return "Atena GmbH";
                                                            case 105:
                                                                return "Magna-Donelly";
                                                            default:
                                                                switch (i2) {
                                                                    case 112:
                                                                        return "Koyo Steering Europe";
                                                                    case 113:
                                                                        return "NSI B.V";
                                                                    case 114:
                                                                        return "ASIN AWCO.LTD";
                                                                    case 115:
                                                                        return "Shorlock";
                                                                    case 116:
                                                                        return "Schrader";
                                                                    case 117:
                                                                        return "BERU Electronics GmbH";
                                                                    case 118:
                                                                        return "CEL";
                                                                    default:
                                                                        return "unbekannter Hersteller";
                                                                }
                                                        }
                                                }
                                        }
                                }
                        }
                }
        }
    }

    public h(int[] iArr) {
        this.j = com.e39.ak.e39ibus.app.d3.c.a.b(new int[]{iArr[4], iArr[5], iArr[6], iArr[7]}).substring(1).replaceAll(" ", "");
        this.f5786h = iArr[8];
        this.f5779a = iArr[9];
        this.f5780b = iArr[10];
        this.f5781c = iArr[11];
        this.f5782d = iArr[12];
        this.f5783e = iArr[13];
        int i2 = iArr[14];
        this.f5785g = i2;
        this.f5784f = b(i2);
        this.f5787i = iArr[15];
    }
}
