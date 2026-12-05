package b.e.b.a;

import android.view.View;
import b.e.a.k.a.e;

/* JADX INFO: compiled from: ViewSpline.java */
/* JADX INFO: loaded from: classes.dex */
public abstract class c extends e {

    /* JADX INFO: compiled from: ViewSpline.java */
    public static class a extends c {
        @Override // b.e.b.a.c
        public void b(View view, float f2) {
        }

        public void c(View view, float f2, double d2, double d3) {
            view.setRotation(a(f2) + ((float) Math.toDegrees(Math.atan2(d3, d2))));
        }
    }

    public abstract void b(View view, float f2);
}
