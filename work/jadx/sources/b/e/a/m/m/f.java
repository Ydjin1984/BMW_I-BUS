package b.e.a.m.m;

import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: compiled from: DependencyNode.java */
/* JADX INFO: loaded from: classes.dex */
public class f implements d {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    p f2861d;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    int f2863f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public int f2864g;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public d f2858a = null;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public boolean f2859b = false;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public boolean f2860c = false;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    a f2862e = a.UNKNOWN;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    int f2865h = 1;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    g f2866i = null;
    public boolean j = false;
    List<d> k = new ArrayList();
    List<f> l = new ArrayList();

    /* JADX INFO: compiled from: DependencyNode.java */
    enum a {
        UNKNOWN,
        HORIZONTAL_DIMENSION,
        VERTICAL_DIMENSION,
        LEFT,
        RIGHT,
        TOP,
        BOTTOM,
        BASELINE
    }

    public f(p pVar) {
        this.f2861d = pVar;
    }

    @Override // b.e.a.m.m.d
    public void a(d dVar) {
        Iterator<f> it = this.l.iterator();
        while (it.hasNext()) {
            if (!it.next().j) {
                return;
            }
        }
        this.f2860c = true;
        d dVar2 = this.f2858a;
        if (dVar2 != null) {
            dVar2.a(this);
        }
        if (this.f2859b) {
            this.f2861d.a(this);
            return;
        }
        f fVar = null;
        int i2 = 0;
        for (f fVar2 : this.l) {
            if (!(fVar2 instanceof g)) {
                i2++;
                fVar = fVar2;
            }
        }
        if (fVar != null && i2 == 1 && fVar.j) {
            g gVar = this.f2866i;
            if (gVar != null) {
                if (!gVar.j) {
                    return;
                } else {
                    this.f2863f = this.f2865h * gVar.f2864g;
                }
            }
            d(fVar.f2864g + this.f2863f);
        }
        d dVar3 = this.f2858a;
        if (dVar3 != null) {
            dVar3.a(this);
        }
    }

    public void b(d dVar) {
        this.k.add(dVar);
        if (this.j) {
            dVar.a(dVar);
        }
    }

    public void c() {
        this.l.clear();
        this.k.clear();
        this.j = false;
        this.f2864g = 0;
        this.f2860c = false;
        this.f2859b = false;
    }

    public void d(int i2) {
        if (this.j) {
            return;
        }
        this.j = true;
        this.f2864g = i2;
        for (d dVar : this.k) {
            dVar.a(dVar);
        }
    }

    public String toString() {
        StringBuilder sb = new StringBuilder();
        sb.append(this.f2861d.f2904b.r());
        sb.append(":");
        sb.append(this.f2862e);
        sb.append("(");
        sb.append(this.j ? Integer.valueOf(this.f2864g) : "unresolved");
        sb.append(") <t=");
        sb.append(this.l.size());
        sb.append(":d=");
        sb.append(this.k.size());
        sb.append(">");
        return sb.toString();
    }
}
