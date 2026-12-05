package b.e.b.a;

import android.view.View;
import b.e.a.k.a.f;

/* JADX INFO: compiled from: ViewTimeCycle.java */
/* JADX INFO: loaded from: classes.dex */
public abstract class d extends f {

    /* JADX INFO: compiled from: ViewTimeCycle.java */
    public static class a extends d {
        @Override // b.e.b.a.d
        public boolean b(View view, float f2, long j, b.e.a.k.a.c cVar) {
            return this.f2781h;
        }

        public boolean c(View view, b.e.a.k.a.c cVar, float f2, long j, double d2, double d3) {
            view.setRotation(a(f2, j, view, cVar) + ((float) Math.toDegrees(Math.atan2(d3, d2))));
            return this.f2781h;
        }
    }

    public float a(float f2, long j, View view, b.e.a.k.a.c cVar) {
        this.f2774a.c(f2, this.f2780g);
        float[] fArr = this.f2780g;
        float f3 = fArr[1];
        if (f3 == 0.0f) {
            this.f2781h = false;
            return fArr[2];
        }
        if (Float.isNaN(this.j)) {
            throw null;
        }
        long j2 = j - this.f2782i;
        double d2 = this.j;
        double d3 = j2;
        Double.isNaN(d3);
        double d4 = f3;
        Double.isNaN(d4);
        Double.isNaN(d2);
        this.j = (float) ((d2 + ((d3 * 1.0E-9d) * d4)) % 1.0d);
        throw null;
    }

    public abstract boolean b(View view, float f2, long j, b.e.a.k.a.c cVar);
}
