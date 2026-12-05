package c.b.a.b.r;

import android.os.Build;

/* JADX INFO: compiled from: CircularRevealHelper.java */
/* JADX INFO: loaded from: classes.dex */
public class c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final int f4144a;

    static {
        int i2 = Build.VERSION.SDK_INT;
        if (i2 >= 21) {
            f4144a = 2;
        } else if (i2 >= 18) {
            f4144a = 1;
        } else {
            f4144a = 0;
        }
    }
}
