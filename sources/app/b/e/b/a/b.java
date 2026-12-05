package b.e.b.a;

import android.view.View;

/* JADX INFO: compiled from: ViewOscillator.java */
/* JADX INFO: loaded from: classes.dex */
public abstract class b extends b.e.a.k.a.d {

    /* JADX INFO: compiled from: ViewOscillator.java */
    public static class a extends b {
        @Override // b.e.b.a.b
        public void b(View view, float f2) {
        }

        public void c(View view, float f2, double d2, double d3) {
            view.setRotation(a(f2) + ((float) Math.toDegrees(Math.atan2(d3, d2))));
        }
    }

    public abstract void b(View view, float f2);
}
