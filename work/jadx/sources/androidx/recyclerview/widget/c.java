package androidx.recyclerview.widget;

/* JADX INFO: compiled from: BatchingListUpdateCallback.java */
/* JADX INFO: loaded from: classes.dex */
public class c implements l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    final l f2221a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    int f2222b = 0;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    int f2223c = -1;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    int f2224d = -1;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    Object f2225e = null;

    public c(l lVar) {
        this.f2221a = lVar;
    }

    @Override // androidx.recyclerview.widget.l
    public void a(int i2, int i3) {
        int i4;
        if (this.f2222b == 2 && (i4 = this.f2223c) >= i2 && i4 <= i2 + i3) {
            this.f2224d += i3;
            this.f2223c = i2;
        } else {
            e();
            this.f2223c = i2;
            this.f2224d = i3;
            this.f2222b = 2;
        }
    }

    @Override // androidx.recyclerview.widget.l
    public void b(int i2, int i3) {
        int i4;
        if (this.f2222b == 1 && i2 >= (i4 = this.f2223c)) {
            int i5 = this.f2224d;
            if (i2 <= i4 + i5) {
                this.f2224d = i5 + i3;
                this.f2223c = Math.min(i2, i4);
                return;
            }
        }
        e();
        this.f2223c = i2;
        this.f2224d = i3;
        this.f2222b = 1;
    }

    @Override // androidx.recyclerview.widget.l
    public void c(int i2, int i3) {
        e();
        this.f2221a.c(i2, i3);
    }

    @Override // androidx.recyclerview.widget.l
    public void d(int i2, int i3, Object obj) {
        int i4;
        if (this.f2222b == 3) {
            int i5 = this.f2223c;
            int i6 = this.f2224d;
            if (i2 <= i5 + i6 && (i4 = i2 + i3) >= i5 && this.f2225e == obj) {
                this.f2223c = Math.min(i2, i5);
                this.f2224d = Math.max(i6 + i5, i4) - this.f2223c;
                return;
            }
        }
        e();
        this.f2223c = i2;
        this.f2224d = i3;
        this.f2225e = obj;
        this.f2222b = 3;
    }

    public void e() {
        int i2 = this.f2222b;
        if (i2 == 0) {
            return;
        }
        if (i2 == 1) {
            this.f2221a.b(this.f2223c, this.f2224d);
        } else if (i2 == 2) {
            this.f2221a.a(this.f2223c, this.f2224d);
        } else if (i2 == 3) {
            this.f2221a.d(this.f2223c, this.f2224d, this.f2225e);
        }
        this.f2225e = null;
        this.f2222b = 0;
    }
}
