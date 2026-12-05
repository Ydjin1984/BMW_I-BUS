package androidx.activity;

import android.app.Activity;
import android.view.View;
import android.view.inputmethod.InputMethodManager;
import androidx.lifecycle.g;
import androidx.lifecycle.i;
import androidx.lifecycle.k;
import java.lang.reflect.Field;

/* JADX INFO: loaded from: classes.dex */
final class ImmLeaksCleaner implements i {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static int f99a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static Field f100b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static Field f101c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static Field f102d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private Activity f103e;

    ImmLeaksCleaner(Activity activity) {
        this.f103e = activity;
    }

    private static void h() {
        try {
            f99a = 2;
            Field declaredField = InputMethodManager.class.getDeclaredField("mServedView");
            f101c = declaredField;
            declaredField.setAccessible(true);
            Field declaredField2 = InputMethodManager.class.getDeclaredField("mNextServedView");
            f102d = declaredField2;
            declaredField2.setAccessible(true);
            Field declaredField3 = InputMethodManager.class.getDeclaredField("mH");
            f100b = declaredField3;
            declaredField3.setAccessible(true);
            f99a = 1;
        } catch (NoSuchFieldException unused) {
        }
    }

    @Override // androidx.lifecycle.i
    public void d(k kVar, g.b bVar) {
        if (bVar != g.b.ON_DESTROY) {
            return;
        }
        if (f99a == 0) {
            h();
        }
        if (f99a == 1) {
            InputMethodManager inputMethodManager = (InputMethodManager) this.f103e.getSystemService("input_method");
            try {
                Object obj = f100b.get(inputMethodManager);
                if (obj == null) {
                    return;
                }
                synchronized (obj) {
                    try {
                        try {
                            View view = (View) f101c.get(inputMethodManager);
                            if (view == null) {
                                return;
                            }
                            if (view.isAttachedToWindow()) {
                                return;
                            }
                            try {
                                f102d.set(inputMethodManager, null);
                                inputMethodManager.isActive();
                            } catch (IllegalAccessException unused) {
                            }
                        } catch (Throwable th) {
                            throw th;
                        }
                    } catch (ClassCastException unused2) {
                    } catch (IllegalAccessException unused3) {
                    }
                }
            } catch (IllegalAccessException unused4) {
            }
        }
    }
}
