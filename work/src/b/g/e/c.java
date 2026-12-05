package b.g.e;

import android.graphics.Paint;
import android.graphics.Rect;
import android.os.Build;

/* JADX INFO: compiled from: PaintCompat.java */
/* JADX INFO: loaded from: classes.dex */
public final class c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final ThreadLocal<b.g.k.d<Rect, Rect>> f3010a = new ThreadLocal<>();

    /* JADX INFO: compiled from: PaintCompat.java */
    static class a {
        static boolean a(Paint paint, String str) {
            return paint.hasGlyph(str);
        }
    }

    public static boolean a(Paint paint, String str) {
        if (Build.VERSION.SDK_INT >= 23) {
            return a.a(paint, str);
        }
        int length = str.length();
        if (length == 1 && Character.isWhitespace(str.charAt(0))) {
            return true;
        }
        float fMeasureText = paint.measureText("\udfffd");
        float fMeasureText2 = paint.measureText("m");
        float fMeasureText3 = paint.measureText(str);
        float fMeasureText4 = 0.0f;
        if (fMeasureText3 == 0.0f) {
            return false;
        }
        if (str.codePointCount(0, str.length()) > 1) {
            if (fMeasureText3 > fMeasureText2 * 2.0f) {
                return false;
            }
            int i2 = 0;
            while (i2 < length) {
                int iCharCount = Character.charCount(str.codePointAt(i2)) + i2;
                fMeasureText4 += paint.measureText(str, i2, iCharCount);
                i2 = iCharCount;
            }
            if (fMeasureText3 >= fMeasureText4) {
                return false;
            }
        }
        if (fMeasureText3 != fMeasureText) {
            return true;
        }
        b.g.k.d<Rect, Rect> dVarB = b();
        paint.getTextBounds("\udfffd", 0, 2, dVarB.f3135a);
        paint.getTextBounds(str, 0, length, dVarB.f3136b);
        return !dVarB.f3135a.equals(dVarB.f3136b);
    }

    private static b.g.k.d<Rect, Rect> b() {
        ThreadLocal<b.g.k.d<Rect, Rect>> threadLocal = f3010a;
        b.g.k.d<Rect, Rect> dVar = threadLocal.get();
        if (dVar == null) {
            b.g.k.d<Rect, Rect> dVar2 = new b.g.k.d<>(new Rect(), new Rect());
            threadLocal.set(dVar2);
            return dVar2;
        }
        dVar.f3135a.setEmpty();
        dVar.f3136b.setEmpty();
        return dVar;
    }
}
