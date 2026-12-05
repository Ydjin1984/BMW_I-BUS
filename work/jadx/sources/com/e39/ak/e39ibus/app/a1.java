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
    private static final String f4783b = d.a.a.a.a(3269202164603617573L);

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final String f4784c = d.a.a.a.a(3269203088021586213L);

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final String f4785d = d.a.a.a.a(3269202894748057893L);

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private static final String f4786e = d.a.a.a.a(3269202684294660389L);

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final int f4782a = Integer.valueOf(d.a.a.a.a(3269201391509504293L)).intValue();

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private static final int f4787f = Integer.valueOf(d.a.a.a.a(3269201400099438885L)).intValue();

    public static int a(Context context) {
        try {
            if (Objects.equals(new com.e39.ak.e39ibus.app.p028.a(d.a.a.a.a(3269203603417661733L).toLowerCase() + d.a.a.a.a(3269203577647857957L) + d.a.a.a.a(3269203586237792549L).toLowerCase() + d.a.a.a.a(3269203560467988773L).toLowerCase() + d.a.a.a.a(3269203569057923365L) + d.a.a.a.a(3269203543288119589L) + d.a.a.a.a(3269203551878054181L) + d.a.a.a.a(3269203526108250405L).toLowerCase() + d.a.a.a.a(3269203534698184997L)).a(d.a.a.a.a(3269203508928381221L)), d(context))) {
                return f4782a;
            }
        } catch (Exception e2) {
            e2.printStackTrace();
        }
        return f4787f;
    }

    public static int b(Context context) {
        try {
            com.e39.ak.e39ibus.app.p028.a aVar = new com.e39.ak.e39ibus.app.p028.a(MessageFormat.format(d.a.a.a.a(3269203315654852901L), d.a.a.a.a(3269204294907396389L).toLowerCase(), d.a.a.a.a(3269204303497330981L), d.a.a.a.a(3269204277727527205L).toLowerCase(), d.a.a.a.a(3269204286317461797L).toLowerCase(), d.a.a.a.a(3269204260547658021L), d.a.a.a.a(3269204269137592613L), d.a.a.a.a(3269204243367788837L), d.a.a.a.a(3269204251957723429L).toLowerCase(), d.a.a.a.a(3269204226187919653L)));
            if (Objects.equals(aVar.a(d.a.a.a.a(3269204234777854245L)), d(context)) || Objects.equals(aVar.a(d.a.a.a.a(3269204024324456741L)), e(context))) {
                return f4787f;
            }
        } catch (Exception e2) {
            e2.printStackTrace();
        }
        return f4782a;
    }

    public static int c(Context context) {
        try {
            com.e39.ak.e39ibus.app.p028.a aVar = new com.e39.ak.e39ibus.app.p028.a(d.a.a.a.a(3269203831050928421L).toLowerCase() + d.a.a.a.a(3269203839640863013L) + d.a.a.a.a(3269203813871059237L).toLowerCase() + d.a.a.a.a(3269203822460993829L).toLowerCase() + d.a.a.a.a(3269203796691190053L) + d.a.a.a.a(3269203805281124645L) + d.a.a.a.a(3269203779511320869L) + d.a.a.a.a(3269203788101255461L).toLowerCase() + d.a.a.a.a(3269203762331451685L));
            if (Objects.equals(aVar.a(d.a.a.a.a(3269203770921386277L)), e(context))) {
                return f4787f;
            }
            return !Objects.equals(aVar.a(d.a.a.a.a(3269202460956360997L)), d(context)) ? f4782a : f4787f;
        } catch (Exception e2) {
            e2.printStackTrace();
        }
    }

    static String d(Context context) {
        String strA = d.a.a.a.a(3269203637777400101L);
        try {
            for (Signature signature : context.getPackageManager().getPackageInfo(context.getPackageName(), 64).signatures) {
                signature.toByteArray();
                MessageDigest messageDigest = MessageDigest.getInstance(d.a.a.a.a(3269203633482432805L));
                messageDigest.update(signature.toByteArray());
                strA = Base64.encodeToString(messageDigest.digest(), 0).replace(d.a.a.a.a(3269203616302563621L), d.a.a.a.a(3269203590532759845L));
            }
        } catch (Exception e2) {
            e2.printStackTrace();
        }
        return strA;
    }

    static String e(Context context) {
        String strA = d.a.a.a.a(3269202267682832677L);
        try {
            for (Signature signature : context.getPackageManager().getPackageInfo(context.getPackageName(), 64).signatures) {
                signature.toByteArray();
                MessageDigest messageDigest = MessageDigest.getInstance(d.a.a.a.a(3269202280567734565L));
                messageDigest.update(signature.toByteArray());
                strA = Base64.encodeToString(messageDigest.digest(), 0).replace(d.a.a.a.a(3269202263387865381L), d.a.a.a.a(3269202237618061605L));
                byte b2 = -1;
                int iHashCode = strA.hashCode();
                if (iHashCode != 32) {
                    if (iHashCode != 74) {
                        if (iHashCode != 87) {
                            if (iHashCode == 90 && strA.equals(d.a.a.a.a(3269202224733159717L))) {
                                b2 = 3;
                            }
                        } else if (strA.equals(d.a.a.a.a(3269202216143225125L))) {
                            b2 = 2;
                        }
                    } else if (strA.equals(d.a.a.a.a(3269202241913028901L))) {
                        b2 = 1;
                    }
                } else if (strA.equals(d.a.a.a.a(3269202233323094309L))) {
                    b2 = 0;
                }
                if (b2 == 0) {
                    return d.a.a.a.a(3269202198963355941L);
                }
                if (b2 == 1) {
                    return d.a.a.a.a(3269202207553290533L);
                }
                if (b2 == 2) {
                    return d.a.a.a.a(3269202181783486757L);
                }
                if (b2 == 3) {
                    return d.a.a.a.a(3269202190373421349L);
                }
            }
        } catch (Exception e2) {
            e2.printStackTrace();
        }
        return strA;
    }
}
