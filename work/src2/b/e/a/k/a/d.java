package b.e.a.k.a;

import java.text.DecimalFormat;
import java.util.ArrayList;

/* JADX INFO: compiled from: KeyCycleOscillator.java */
/* JADX INFO: loaded from: classes.dex */
public abstract class d {
    private a f2761a;
    private String f2762b;
    private int f2763c = 0;
    private String f2764d = null;
    public int f2765e = 0;
    ArrayList<b> f2766f = new ArrayList<>();

    /* JADX INFO: compiled from: KeyCycleOscillator.java */
    static class a {
        public double a(float f2) {
            throw null;
        }
    }

    /* JADX INFO: compiled from: KeyCycleOscillator.java */
    static class b {
        int f2767a;
        float f2768b;
    }

    public float a(float f2) {
        return (float) this.f2761a.a(f2);
    }

    public String toString() {
        String str = this.f2762b;
        DecimalFormat decimalFormat = new DecimalFormat("##.##");
        for (b bVar : this.f2766f) {
            str = str + "[" + bVar.f2767a + " , " + decimalFormat.format(bVar.f2768b) + "] ";
        }
        return str;
    }
}
