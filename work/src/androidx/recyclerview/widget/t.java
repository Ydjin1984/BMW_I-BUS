package androidx.recyclerview.widget;

import android.view.View;

/* JADX INFO: compiled from: ViewBoundsCheck.java */
/* JADX INFO: loaded from: classes.dex */
class t {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    final b f2351a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    a f2352b = new a();

    /* JADX INFO: compiled from: ViewBoundsCheck.java */
    static class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        int f2353a = 0;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        int f2354b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        int f2355c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        int f2356d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        int f2357e;

        a() {
        }

        void a(int i2) {
            this.f2353a = i2 | this.f2353a;
        }

        boolean b() {
            int i2 = this.f2353a;
            if ((i2 & 7) != 0 && (i2 & (c(this.f2356d, this.f2354b) << 0)) == 0) {
                return false;
            }
            int i3 = this.f2353a;
            if ((i3 & 112) != 0 && (i3 & (c(this.f2356d, this.f2355c) << 4)) == 0) {
                return false;
            }
            int i4 = this.f2353a;
            if ((i4 & 1792) != 0 && (i4 & (c(this.f2357e, this.f2354b) << 8)) == 0) {
                return false;
            }
            int i5 = this.f2353a;
            return (i5 & 28672) == 0 || (i5 & (c(this.f2357e, this.f2355c) << 12)) != 0;
        }

        int c(int i2, int i3) {
            if (i2 > i3) {
                return 1;
            }
            return i2 == i3 ? 2 : 4;
        }

        void d() {
            this.f2353a = 0;
        }

        void e(int i2, int i3, int i4, int i5) {
            this.f2354b = i2;
            this.f2355c = i3;
            this.f2356d = i4;
            this.f2357e = i5;
        }
    }

    /* JADX INFO: compiled from: ViewBoundsCheck.java */
    interface b {
        View a(int i2);

        int b();

        int c();

        int d(View view);

        int e(View view);
    }

    t(b bVar) {
        this.f2351a = bVar;
    }

    View a(int i2, int i3, int i4, int i5) {
        int iC = this.f2351a.c();
        int iB = this.f2351a.b();
        int i6 = i3 > i2 ? 1 : -1;
        View view = null;
        while (i2 != i3) {
            View viewA = this.f2351a.a(i2);
            this.f2352b.e(iC, iB, this.f2351a.e(viewA), this.f2351a.d(viewA));
            if (i4 != 0) {
                this.f2352b.d();
                this.f2352b.a(i4);
                if (this.f2352b.b()) {
                    return viewA;
                }
            }
            if (i5 != 0) {
                this.f2352b.d();
                this.f2352b.a(i5);
                if (this.f2352b.b()) {
                    view = viewA;
                }
            }
            i2 += i6;
        }
        return view;
    }

    boolean b(View view, int i2) {
        this.f2352b.e(this.f2351a.c(), this.f2351a.b(), this.f2351a.e(view), this.f2351a.d(view));
        if (i2 == 0) {
            return false;
        }
        this.f2352b.d();
        this.f2352b.a(i2);
        return this.f2352b.b();
    }
}
