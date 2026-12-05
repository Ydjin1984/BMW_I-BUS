package b.e.a.k.a;

import java.text.DecimalFormat;
import java.util.ArrayList;

/* JADX INFO: compiled from: KeyCycleOscillator.java */
/* JADX INFO: loaded from: classes.dex */
public abstract class d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private a f2761a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private String f2762b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private int f2763c = 0;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private String f2764d = null;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f2765e = 0;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    ArrayList<b> f2766f = new ArrayList<>();

    /* JADX INFO: compiled from: KeyCycleOscillator.java */
    static class a {
        public double a(float f2) {
            throw null;
        }
    }

    /* JADX INFO: compiled from: KeyCycleOscillator.java */
    static class b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        int f2767a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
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
