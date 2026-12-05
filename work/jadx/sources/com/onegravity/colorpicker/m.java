package com.onegravity.colorpicker;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Color;
import android.util.DisplayMetrics;
import android.view.Display;
import android.view.WindowManager;
import java.util.Locale;

/* JADX INFO: compiled from: Util.java */
/* JADX INFO: loaded from: classes.dex */
public class m {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static float f7234a = Float.MAX_VALUE;

    public static Bitmap a(int i2, int i3) {
        try {
            return Bitmap.createBitmap(i2, i3, Bitmap.Config.ARGB_8888);
        } catch (Throwable unused) {
            System.gc();
            try {
                return Bitmap.createBitmap(i2, i3, Bitmap.Config.ARGB_8888);
            } catch (Throwable unused2) {
                return null;
            }
        }
    }

    public static String[] b(int i2) {
        String upperCase = Integer.toHexString(Color.alpha(i2)).toUpperCase(Locale.getDefault());
        String upperCase2 = Integer.toHexString(Color.red(i2)).toUpperCase(Locale.getDefault());
        String upperCase3 = Integer.toHexString(Color.green(i2)).toUpperCase(Locale.getDefault());
        String upperCase4 = Integer.toHexString(Color.blue(i2)).toUpperCase(Locale.getDefault());
        return new String[]{("00" + upperCase).substring(upperCase.length()), ("00" + upperCase2).substring(upperCase2.length()), ("00" + upperCase3).substring(upperCase3.length()), ("00" + upperCase4).substring(upperCase4.length())};
    }

    public static int c(String str, String str2, String str3, String str4, boolean z) {
        int i2 = z ? Integer.parseInt(str, 16) : 255;
        int i3 = Integer.parseInt(str2, 16);
        int i4 = Integer.parseInt(str3, 16);
        int i5 = Integer.parseInt(str4, 16);
        if (!z) {
            i2 = 0;
        }
        return Color.argb(i2, i3, i4, i5);
    }

    public static float d(Context context) {
        if (f7234a == Float.MAX_VALUE) {
            Display defaultDisplay = ((WindowManager) context.getSystemService("window")).getDefaultDisplay();
            DisplayMetrics displayMetrics = new DisplayMetrics();
            defaultDisplay.getMetrics(displayMetrics);
            f7234a = displayMetrics.density;
        }
        return f7234a;
    }
}
