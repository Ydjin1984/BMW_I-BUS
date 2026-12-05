package b.g.l;

import android.content.Context;
import android.content.res.Resources;
import android.graphics.Bitmap;
import android.os.Build;
import android.view.PointerIcon;

/* JADX INFO: compiled from: PointerIconCompat.java */
/* JADX INFO: loaded from: classes.dex */
public final class z {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final PointerIcon f3274a;

    /* JADX INFO: compiled from: PointerIconCompat.java */
    static class a {
        static PointerIcon a(Bitmap bitmap, float f2, float f3) {
            return PointerIcon.create(bitmap, f2, f3);
        }

        static PointerIcon b(Context context, int i2) {
            return PointerIcon.getSystemIcon(context, i2);
        }

        static PointerIcon c(Resources resources, int i2) {
            return PointerIcon.load(resources, i2);
        }
    }

    private z(PointerIcon pointerIcon) {
        this.f3274a = pointerIcon;
    }

    public static z b(Context context, int i2) {
        return Build.VERSION.SDK_INT >= 24 ? new z(a.b(context, i2)) : new z(null);
    }

    public Object a() {
        return this.f3274a;
    }
}
