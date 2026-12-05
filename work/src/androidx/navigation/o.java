package androidx.navigation;

/* JADX INFO: compiled from: NavOptions.java */
/* JADX INFO: loaded from: classes.dex */
public final class o {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private boolean f1891a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private int f1892b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private boolean f1893c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private int f1894d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private int f1895e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private int f1896f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private int f1897g;

    /* JADX INFO: compiled from: NavOptions.java */
    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        boolean f1898a;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        boolean f1900c;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        int f1899b = -1;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        int f1901d = -1;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        int f1902e = -1;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        int f1903f = -1;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        int f1904g = -1;

        public o a() {
            return new o(this.f1898a, this.f1899b, this.f1900c, this.f1901d, this.f1902e, this.f1903f, this.f1904g);
        }

        public a b(int i2) {
            this.f1901d = i2;
            return this;
        }

        public a c(int i2) {
            this.f1902e = i2;
            return this;
        }

        public a d(boolean z) {
            this.f1898a = z;
            return this;
        }

        public a e(int i2) {
            this.f1903f = i2;
            return this;
        }

        public a f(int i2) {
            this.f1904g = i2;
            return this;
        }

        public a g(int i2, boolean z) {
            this.f1899b = i2;
            this.f1900c = z;
            return this;
        }
    }

    o(boolean z, int i2, boolean z2, int i3, int i4, int i5, int i6) {
        this.f1891a = z;
        this.f1892b = i2;
        this.f1893c = z2;
        this.f1894d = i3;
        this.f1895e = i4;
        this.f1896f = i5;
        this.f1897g = i6;
    }

    public int a() {
        return this.f1894d;
    }

    public int b() {
        return this.f1895e;
    }

    public int c() {
        return this.f1896f;
    }

    public int d() {
        return this.f1897g;
    }

    public int e() {
        return this.f1892b;
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj == null || o.class != obj.getClass()) {
            return false;
        }
        o oVar = (o) obj;
        return this.f1891a == oVar.f1891a && this.f1892b == oVar.f1892b && this.f1893c == oVar.f1893c && this.f1894d == oVar.f1894d && this.f1895e == oVar.f1895e && this.f1896f == oVar.f1896f && this.f1897g == oVar.f1897g;
    }

    public boolean f() {
        return this.f1893c;
    }

    public boolean g() {
        return this.f1891a;
    }

    public int hashCode() {
        return ((((((((((((g() ? 1 : 0) * 31) + e()) * 31) + (f() ? 1 : 0)) * 31) + a()) * 31) + b()) * 31) + c()) * 31) + d();
    }
}
