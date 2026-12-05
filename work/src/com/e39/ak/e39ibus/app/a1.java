package com.e39.ak.e39ibus.app;

import android.content.Context;
import android.content.pm.Signature;
import android.util.Base64;
import java.security.MessageDigest;
import java.text.MessageFormat;
import java.util.Objects;

/* JADX INFO: compiled from: CheckSigning.java */
/* JADX INFO: loaded from: classes.dex */
public class a1 {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f4783b = "noyPH00UZ1G7WfIi6EAFP924k52OLouP7scC/u98pMk=";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final String f4784c = "C+Jo2pRZChfqoUeIaB1VNqsVZ4UjMagrlpAew7lE4p8=";

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final String f4785d = "noyPH00UZ1G7WfIi6EAFP924k52OLouP7scC/u98pMk=";

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private static final String f4786e = "C+Jo2pRZChfqoUeIaB1VNqsVZ4UjMagrlpAew7lE4p8=";

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final int f4782a = Integer.valueOf("0").intValue();

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private static final int f4787f = Integer.valueOf("1").intValue();

    public static int a(Context context) {
        try {
            if (Objects.equals(new com.e39.ak.e39ibus.app.p028.a("F".toLowerCase() + "5" + "C".toLowerCase() + "K".toLowerCase() + "U" + "4" + "3" + "V".toLowerCase() + "4").a("C+Jo2pRZChfqoUeIaB1VNqsVZ4UjMagrlpAew7lE4p8="), d(context))) {
                return f4782a;
            }
        } catch (Exception e2) {
            e2.printStackTrace();
        }
        return f4787f;
    }

    public static int b(Context context) {
        try {
            com.e39.ak.e39ibus.app.p028.a aVar = new com.e39.ak.e39ibus.app.p028.a(MessageFormat.format("{0}{1}{2}{3}{4}{5}{6}{7}{8}", "F".toLowerCase(), "5", "C".toLowerCase(), "K".toLowerCase(), "U", "4", "3", "V".toLowerCase(), "4"));
            if (Objects.equals(aVar.a("noyPH00UZ1G7WfIi6EAFP924k52OLouP7scC/u98pMk="), d(context)) || Objects.equals(aVar.a("C+Jo2pRZChfqoUeIaB1VNqsVZ4UjMagrlpAew7lE4p8="), e(context))) {
                return f4787f;
            }
        } catch (Exception e2) {
            e2.printStackTrace();
        }
        return f4782a;
    }

    public static int c(Context context) {
        try {
            com.e39.ak.e39ibus.app.p028.a aVar = new com.e39.ak.e39ibus.app.p028.a("F".toLowerCase() + "5" + "C".toLowerCase() + "K".toLowerCase() + "U" + "4" + "3" + "V".toLowerCase() + "4");
            if (Objects.equals(aVar.a("noyPH00UZ1G7WfIi6EAFP924k52OLouP7scC/u98pMk="), e(context))) {
                return f4787f;
            }
            return !Objects.equals(aVar.a("C+Jo2pRZChfqoUeIaB1VNqsVZ4UjMagrlpAew7lE4p8="), d(context)) ? f4782a : f4787f;
        } catch (Exception e2) {
            e2.printStackTrace();
        }
    }

    static String d(Context context) {
        String strA = "";
        try {
            for (Signature signature : context.getPackageManager().getPackageInfo(context.getPackageName(), 64).signatures) {
                signature.toByteArray();
                MessageDigest messageDigest = MessageDigest.getInstance("SHA");
                messageDigest.update(signature.toByteArray());
                strA = Base64.encodeToString(messageDigest.digest(), 0).replace("\n", "");
            }
        } catch (Exception e2) {
            e2.printStackTrace();
        }
        return strA;
    }

    static String e(Context context) {
        String strA = "";
        try {
            for (Signature signature : context.getPackageManager().getPackageInfo(context.getPackageName(), 64).signatures) {
                signature.toByteArray();
                MessageDigest messageDigest = MessageDigest.getInstance("SHA");
                messageDigest.update(signature.toByteArray());
                strA = Base64.encodeToString(messageDigest.digest(), 0).replace("\n", "");
                byte b2 = -1;
                int iHashCode = strA.hashCode();
                if (iHashCode != 32) {
                    if (iHashCode != 74) {
                        if (iHashCode != 87) {
                            if (iHashCode == 90 && strA.equals("Z")) {
                                b2 = 3;
                            }
                        } else if (strA.equals("W")) {
                            b2 = 2;
                        }
                    } else if (strA.equals("J")) {
                        b2 = 1;
                    }
                } else if (strA.equals(" ")) {
                    b2 = 0;
                }
                if (b2 == 0) {
                    return "1";
                }
                if (b2 == 1) {
                    return "M";
                }
                if (b2 == 2) {
                    return "H";
                }
                if (b2 == 3) {
                    return "P";
                }
            }
        } catch (Exception e2) {
            e2.printStackTrace();
        }
        return strA;
    }
}
