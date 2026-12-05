package b.s;

import android.annotation.SuppressLint;
import android.graphics.Matrix;
import android.view.View;

/* JADX INFO: compiled from: ViewUtilsApi21.java */
/* JADX INFO: loaded from: classes.dex */
class e0 extends d0 {

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private static boolean f3506f = true;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private static boolean f3507g = true;

    e0() {
    }

    @Override // b.s.i0
    @SuppressLint({"NewApi"})
    public void h(View view, Matrix matrix) {
        if (f3506f) {
            try {
                view.transformMatrixToGlobal(matrix);
            } catch (NoSuchMethodError unused) {
                f3506f = false;
            }
        }
    }

    @Override // b.s.i0
    @SuppressLint({"NewApi"})
    public void i(View view, Matrix matrix) {
        if (f3507g) {
            try {
                view.transformMatrixToLocal(matrix);
            } catch (NoSuchMethodError unused) {
                f3507g = false;
            }
        }
    }
}
