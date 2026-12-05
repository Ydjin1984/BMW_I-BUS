package b.e.a.m.m;

import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.Iterator;

/* JADX INFO: compiled from: WidgetGroup.java */
/* JADX INFO: loaded from: classes.dex */
public class o {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    static int f2888a;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    int f2890c;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    int f2892e;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    ArrayList<b.e.a.m.e> f2889b = new ArrayList<>();

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    boolean f2891d = false;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    ArrayList<a> f2893f = null;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private int f2894g = -1;

    /* JADX INFO: compiled from: WidgetGroup.java */
    class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        WeakReference<b.e.a.m.e> f2895a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        int f2896b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        int f2897c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        int f2898d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        int f2899e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        int f2900f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        int f2901g;

        public a(b.e.a.m.e eVar, b.e.a.d dVar, int i2) {
            this.f2895a = new WeakReference<>(eVar);
            this.f2896b = dVar.x(eVar.O);
            this.f2897c = dVar.x(eVar.P);
            this.f2898d = dVar.x(eVar.Q);
            this.f2899e = dVar.x(eVar.R);
            this.f2900f = dVar.x(eVar.S);
            this.f2901g = i2;
        }
    }

    public o(int i2) {
        this.f2890c = -1;
        this.f2892e = 0;
        int i3 = f2888a;
        f2888a = i3 + 1;
        this.f2890c = i3;
        this.f2892e = i2;
    }

    private String e() {
        int i2 = this.f2892e;
        if (i2 == 0) {
            return "Horizontal";
        }
        if (i2 == 1) {
            return "Vertical";
        }
        return i2 == 2 ? "Both" : "Unknown";
    }

    private int j(b.e.a.d dVar, ArrayList<b.e.a.m.e> arrayList, int i2) {
        int iX;
        int iX2;
        b.e.a.m.f fVar = (b.e.a.m.f) arrayList.get(0).I();
        dVar.D();
        fVar.g(dVar, false);
        for (int i3 = 0; i3 < arrayList.size(); i3++) {
            arrayList.get(i3).g(dVar, false);
        }
        if (i2 == 0 && fVar.V0 > 0) {
            b.e.a.m.b.b(fVar, dVar, arrayList, 0);
        }
        if (i2 == 1 && fVar.W0 > 0) {
            b.e.a.m.b.b(fVar, dVar, arrayList, 1);
        }
        try {
            dVar.z();
        } catch (Exception e2) {
            e2.printStackTrace();
        }
        this.f2893f = new ArrayList<>();
        for (int i4 = 0; i4 < arrayList.size(); i4++) {
            this.f2893f.add(new a(arrayList.get(i4), dVar, i2));
        }
        if (i2 == 0) {
            iX = dVar.x(fVar.O);
            iX2 = dVar.x(fVar.Q);
            dVar.D();
        } else {
            iX = dVar.x(fVar.P);
            iX2 = dVar.x(fVar.R);
            dVar.D();
        }
        return iX2 - iX;
    }

    public boolean a(b.e.a.m.e eVar) {
        if (this.f2889b.contains(eVar)) {
            return false;
        }
        this.f2889b.add(eVar);
        return true;
    }

    public void b(ArrayList<o> arrayList) {
        int size = this.f2889b.size();
        if (this.f2894g != -1 && size > 0) {
            for (int i2 = 0; i2 < arrayList.size(); i2++) {
                o oVar = arrayList.get(i2);
                if (this.f2894g == oVar.f2890c) {
                    g(this.f2892e, oVar);
                }
            }
        }
        if (size == 0) {
            arrayList.remove(this);
        }
    }

    public int c() {
        return this.f2890c;
    }

    public int d() {
        return this.f2892e;
    }

    public int f(b.e.a.d dVar, int i2) {
        if (this.f2889b.size() == 0) {
            return 0;
        }
        return j(dVar, this.f2889b, i2);
    }

    public void g(int i2, o oVar) {
        for (b.e.a.m.e eVar : this.f2889b) {
            oVar.a(eVar);
            if (i2 == 0) {
                eVar.H0 = oVar.c();
            } else {
                eVar.I0 = oVar.c();
            }
        }
        this.f2894g = oVar.f2890c;
    }

    public void h(boolean z) {
        this.f2891d = z;
    }

    public void i(int i2) {
        this.f2892e = i2;
    }

    public String toString() {
        String str = e() + " [" + this.f2890c + "] <";
        Iterator<b.e.a.m.e> it = this.f2889b.iterator();
        while (it.hasNext()) {
            str = str + " " + it.next().r();
        }
        return str + " >";
    }
}
