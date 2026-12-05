package c.b.a.b.a0;

import android.R;
import android.annotation.TargetApi;
import android.content.res.ColorStateList;
import android.graphics.Color;
import android.os.Build;
import android.util.Log;
import android.util.StateSet;

/* JADX INFO: compiled from: RippleUtils.java */
/* JADX INFO: loaded from: classes.dex */
public class b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final boolean f3908a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final int[] f3909b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final int[] f3910c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final int[] f3911d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private static final int[] f3912e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private static final int[] f3913f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private static final int[] f3914g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private static final int[] f3915h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private static final int[] f3916i;
    private static final int[] j;
    private static final int[] k;
    static final String l;

    static {
        f3908a = Build.VERSION.SDK_INT >= 21;
        f3909b = new int[]{R.attr.state_pressed};
        f3910c = new int[]{R.attr.state_hovered, R.attr.state_focused};
        f3911d = new int[]{R.attr.state_focused};
        f3912e = new int[]{R.attr.state_hovered};
        f3913f = new int[]{R.attr.state_selected, R.attr.state_pressed};
        f3914g = new int[]{R.attr.state_selected, R.attr.state_hovered, R.attr.state_focused};
        f3915h = new int[]{R.attr.state_selected, R.attr.state_focused};
        f3916i = new int[]{R.attr.state_selected, R.attr.state_hovered};
        j = new int[]{R.attr.state_selected};
        k = new int[]{R.attr.state_enabled, R.attr.state_pressed};
        l = b.class.getSimpleName();
    }

    private b() {
    }

    public static ColorStateList a(ColorStateList colorStateList) {
        if (f3908a) {
            return new ColorStateList(new int[][]{j, StateSet.NOTHING}, new int[]{c(colorStateList, f3913f), c(colorStateList, f3909b)});
        }
        int[] iArr = f3913f;
        int[] iArr2 = f3914g;
        int[] iArr3 = f3915h;
        int[] iArr4 = f3916i;
        int[] iArr5 = f3909b;
        int[] iArr6 = f3910c;
        int[] iArr7 = f3911d;
        int[] iArr8 = f3912e;
        return new ColorStateList(new int[][]{iArr, iArr2, iArr3, iArr4, j, iArr5, iArr6, iArr7, iArr8, StateSet.NOTHING}, new int[]{c(colorStateList, iArr), c(colorStateList, iArr2), c(colorStateList, iArr3), c(colorStateList, iArr4), 0, c(colorStateList, iArr5), c(colorStateList, iArr6), c(colorStateList, iArr7), c(colorStateList, iArr8), 0});
    }

    @TargetApi(21)
    private static int b(int i2) {
        return b.g.e.a.f(i2, Math.min(Color.alpha(i2) * 2, 255));
    }

    private static int c(ColorStateList colorStateList, int[] iArr) {
        int colorForState = colorStateList != null ? colorStateList.getColorForState(iArr, colorStateList.getDefaultColor()) : 0;
        return f3908a ? b(colorForState) : colorForState;
    }

    public static ColorStateList d(ColorStateList colorStateList) {
        if (colorStateList == null) {
            return ColorStateList.valueOf(0);
        }
        int i2 = Build.VERSION.SDK_INT;
        if (i2 >= 22 && i2 <= 27 && Color.alpha(colorStateList.getDefaultColor()) == 0 && Color.alpha(colorStateList.getColorForState(k, 0)) != 0) {
            Log.w(l, "Use a non-transparent color for the default color as it will be used to finish ripple animations.");
        }
        return colorStateList;
    }

    public static boolean e(int[] iArr) {
        boolean z = false;
        boolean z2 = false;
        for (int i2 : iArr) {
            if (i2 == 16842910) {
                z = true;
            } else if (i2 == 16842908 || i2 == 16842919 || i2 == 16843623) {
                z2 = true;
            }
        }
        return z && z2;
    }
}
