package b.s;

import android.annotation.SuppressLint;
import android.view.View;

/* JADX INFO: compiled from: ViewUtilsApi19.java */
/* JADX INFO: loaded from: classes.dex */
class d0 extends i0 {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private static boolean f3487e = true;

    d0() {
    }

    @Override // b.s.i0
    public void a(View view) {
    }

    @Override // b.s.i0
    @SuppressLint({"NewApi"})
    public float c(View view) {
        if (f3487e) {
            try {
                return view.getTransitionAlpha();
            } catch (NoSuchMethodError unused) {
                f3487e = false;
            }
        }
        return view.getAlpha();
    }

    @Override // b.s.i0
    public void d(View view) {
    }

    @Override // b.s.i0
    @SuppressLint({"NewApi"})
    public void f(View view, float f2) {
        if (f3487e) {
            try {
                view.setTransitionAlpha(f2);
                return;
            } catch (NoSuchMethodError unused) {
                f3487e = false;
            }
        }
        view.setAlpha(f2);
    }
}
