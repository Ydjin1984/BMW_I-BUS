package androidx.appcompat.widget;

/* JADX INFO: compiled from: RtlSpacingHelper.java */
/* JADX INFO: loaded from: classes.dex */
class t0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private int f801a = 0;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private int f802b = 0;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private int f803c = Integer.MIN_VALUE;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private int f804d = Integer.MIN_VALUE;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private int f805e = 0;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private int f806f = 0;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private boolean f807g = false;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private boolean f808h = false;

    t0() {
    }

    public int a() {
        return this.f807g ? this.f801a : this.f802b;
    }

    public int b() {
        return this.f801a;
    }

    public int c() {
        return this.f802b;
    }

    public int d() {
        return this.f807g ? this.f802b : this.f801a;
    }

    public void e(int i2, int i3) {
        this.f808h = false;
        if (i2 != Integer.MIN_VALUE) {
            this.f805e = i2;
            this.f801a = i2;
        }
        if (i3 != Integer.MIN_VALUE) {
            this.f806f = i3;
            this.f802b = i3;
        }
    }

    public void f(boolean z) {
        if (z == this.f807g) {
            return;
        }
        this.f807g = z;
        if (!this.f808h) {
            this.f801a = this.f805e;
            this.f802b = this.f806f;
            return;
        }
        if (z) {
            int i2 = this.f804d;
            if (i2 == Integer.MIN_VALUE) {
                i2 = this.f805e;
            }
            this.f801a = i2;
            int i3 = this.f803c;
            if (i3 == Integer.MIN_VALUE) {
                i3 = this.f806f;
            }
            this.f802b = i3;
            return;
        }
        int i4 = this.f803c;
        if (i4 == Integer.MIN_VALUE) {
            i4 = this.f805e;
        }
        this.f801a = i4;
        int i5 = this.f804d;
        if (i5 == Integer.MIN_VALUE) {
            i5 = this.f806f;
        }
        this.f802b = i5;
    }

    public void g(int i2, int i3) {
        this.f803c = i2;
        this.f804d = i3;
        this.f808h = true;
        if (this.f807g) {
            if (i3 != Integer.MIN_VALUE) {
                this.f801a = i3;
            }
            if (i2 != Integer.MIN_VALUE) {
                this.f802b = i2;
                return;
            }
            return;
        }
        if (i2 != Integer.MIN_VALUE) {
            this.f801a = i2;
        }
        if (i3 != Integer.MIN_VALUE) {
            this.f802b = i3;
        }
    }
}
