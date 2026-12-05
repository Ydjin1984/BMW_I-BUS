package b.e.a.m;

import b.e.a.m.m.o;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.Iterator;

/* JADX INFO: compiled from: ConstraintAnchor.java */
/* JADX INFO: loaded from: classes.dex */
public class d {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private int f2802b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private boolean f2803c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final e f2804d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final b f2805e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public d f2806f;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    b.e.a.i f2809i;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private HashSet<d> f2801a = null;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public int f2807g = 0;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    int f2808h = Integer.MIN_VALUE;

    /* JADX INFO: compiled from: ConstraintAnchor.java */
    static /* synthetic */ class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        static final /* synthetic */ int[] f2810a;

        static {
            int[] iArr = new int[b.values().length];
            f2810a = iArr;
            try {
                iArr[b.CENTER.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                f2810a[b.LEFT.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                f2810a[b.RIGHT.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                f2810a[b.TOP.ordinal()] = 4;
            } catch (NoSuchFieldError unused4) {
            }
            try {
                f2810a[b.BOTTOM.ordinal()] = 5;
            } catch (NoSuchFieldError unused5) {
            }
            try {
                f2810a[b.BASELINE.ordinal()] = 6;
            } catch (NoSuchFieldError unused6) {
            }
            try {
                f2810a[b.CENTER_X.ordinal()] = 7;
            } catch (NoSuchFieldError unused7) {
            }
            try {
                f2810a[b.CENTER_Y.ordinal()] = 8;
            } catch (NoSuchFieldError unused8) {
            }
            try {
                f2810a[b.NONE.ordinal()] = 9;
            } catch (NoSuchFieldError unused9) {
            }
        }
    }

    /* JADX INFO: compiled from: ConstraintAnchor.java */
    public enum b {
        NONE,
        LEFT,
        TOP,
        RIGHT,
        BOTTOM,
        BASELINE,
        CENTER,
        CENTER_X,
        CENTER_Y
    }

    public d(e eVar, b bVar) {
        this.f2804d = eVar;
        this.f2805e = bVar;
    }

    public boolean a(d dVar, int i2, int i3, boolean z) {
        if (dVar == null) {
            p();
            return true;
        }
        if (!z && !o(dVar)) {
            return false;
        }
        this.f2806f = dVar;
        if (dVar.f2801a == null) {
            dVar.f2801a = new HashSet<>();
        }
        HashSet<d> hashSet = this.f2806f.f2801a;
        if (hashSet != null) {
            hashSet.add(this);
        }
        this.f2807g = i2;
        this.f2808h = i3;
        return true;
    }

    public void b(int i2, ArrayList<o> arrayList, o oVar) {
        HashSet<d> hashSet = this.f2801a;
        if (hashSet != null) {
            Iterator<d> it = hashSet.iterator();
            while (it.hasNext()) {
                b.e.a.m.m.i.a(it.next().f2804d, i2, arrayList, oVar);
            }
        }
    }

    public HashSet<d> c() {
        return this.f2801a;
    }

    public int d() {
        if (this.f2803c) {
            return this.f2802b;
        }
        return 0;
    }

    public int e() {
        d dVar;
        if (this.f2804d.Q() == 8) {
            return 0;
        }
        return (this.f2808h == Integer.MIN_VALUE || (dVar = this.f2806f) == null || dVar.f2804d.Q() != 8) ? this.f2807g : this.f2808h;
    }

    public final d f() {
        switch (a.f2810a[this.f2805e.ordinal()]) {
            case 1:
            case 6:
            case 7:
            case 8:
            case 9:
                return null;
            case 2:
                return this.f2804d.Q;
            case 3:
                return this.f2804d.O;
            case 4:
                return this.f2804d.R;
            case 5:
                return this.f2804d.P;
            default:
                throw new AssertionError(this.f2805e.name());
        }
    }

    public e g() {
        return this.f2804d;
    }

    public b.e.a.i h() {
        return this.f2809i;
    }

    public d i() {
        return this.f2806f;
    }

    public b j() {
        return this.f2805e;
    }

    public boolean k() {
        HashSet<d> hashSet = this.f2801a;
        if (hashSet == null) {
            return false;
        }
        Iterator<d> it = hashSet.iterator();
        while (it.hasNext()) {
            if (it.next().f().n()) {
                return true;
            }
        }
        return false;
    }

    public boolean l() {
        HashSet<d> hashSet = this.f2801a;
        return hashSet != null && hashSet.size() > 0;
    }

    public boolean m() {
        return this.f2803c;
    }

    public boolean n() {
        return this.f2806f != null;
    }

    public boolean o(d dVar) {
        if (dVar == null) {
            return false;
        }
        b bVarJ = dVar.j();
        b bVar = this.f2805e;
        if (bVarJ == bVar) {
            return bVar != b.BASELINE || (dVar.g().U() && g().U());
        }
        switch (a.f2810a[bVar.ordinal()]) {
            case 1:
                return (bVarJ == b.BASELINE || bVarJ == b.CENTER_X || bVarJ == b.CENTER_Y) ? false : true;
            case 2:
            case 3:
                boolean z = bVarJ == b.LEFT || bVarJ == b.RIGHT;
                if (dVar.g() instanceof g) {
                    return z || bVarJ == b.CENTER_X;
                }
                return z;
            case 4:
            case 5:
                boolean z2 = bVarJ == b.TOP || bVarJ == b.BOTTOM;
                if (dVar.g() instanceof g) {
                    return z2 || bVarJ == b.CENTER_Y;
                }
                return z2;
            case 6:
                return (bVarJ == b.LEFT || bVarJ == b.RIGHT) ? false : true;
            case 7:
            case 8:
            case 9:
                return false;
            default:
                throw new AssertionError(this.f2805e.name());
        }
    }

    public void p() {
        HashSet<d> hashSet;
        d dVar = this.f2806f;
        if (dVar != null && (hashSet = dVar.f2801a) != null) {
            hashSet.remove(this);
            if (this.f2806f.f2801a.size() == 0) {
                this.f2806f.f2801a = null;
            }
        }
        this.f2801a = null;
        this.f2806f = null;
        this.f2807g = 0;
        this.f2808h = Integer.MIN_VALUE;
        this.f2803c = false;
        this.f2802b = 0;
    }

    public void q() {
        this.f2803c = false;
        this.f2802b = 0;
    }

    public void r(b.e.a.c cVar) {
        b.e.a.i iVar = this.f2809i;
        if (iVar == null) {
            this.f2809i = new b.e.a.i(b.e.a.i.a.UNRESTRICTED, null);
        } else {
            iVar.e();
        }
    }

    public void s(int i2) {
        this.f2802b = i2;
        this.f2803c = true;
    }

    public String toString() {
        return this.f2804d.r() + ":" + this.f2805e.toString();
    }
}
