package androidx.recyclerview.widget;

import java.util.ArrayList;
import java.util.List;

/* JADX INFO: compiled from: AdapterHelper.java */
/* JADX INFO: loaded from: classes.dex */
class a implements m.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private b.g.k.e<b> f2208a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    final ArrayList<b> f2209b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    final ArrayList<b> f2210c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    final InterfaceC0039a f2211d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    Runnable f2212e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    final boolean f2213f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    final m f2214g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private int f2215h;

    /* JADX INFO: renamed from: androidx.recyclerview.widget.a$a, reason: collision with other inner class name */
    /* JADX INFO: compiled from: AdapterHelper.java */
    interface InterfaceC0039a {
        void a(int i2, int i3);

        void b(b bVar);

        RecyclerView.d0 c(int i2);

        void d(int i2, int i3);

        void e(int i2, int i3);

        void f(b bVar);

        void g(int i2, int i3);

        void h(int i2, int i3, Object obj);
    }

    /* JADX INFO: compiled from: AdapterHelper.java */
    static class b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        int f2216a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        int f2217b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        Object f2218c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        int f2219d;

        b(int i2, int i3, int i4, Object obj) {
            this.f2216a = i2;
            this.f2217b = i3;
            this.f2219d = i4;
            this.f2218c = obj;
        }

        String a() {
            int i2 = this.f2216a;
            if (i2 == 1) {
                return "add";
            }
            if (i2 == 2) {
                return "rm";
            }
            if (i2 != 4) {
                return i2 != 8 ? "??" : "mv";
            }
            return "up";
        }

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (obj == null || b.class != obj.getClass()) {
                return false;
            }
            b bVar = (b) obj;
            int i2 = this.f2216a;
            if (i2 != bVar.f2216a) {
                return false;
            }
            if (i2 == 8 && Math.abs(this.f2219d - this.f2217b) == 1 && this.f2219d == bVar.f2217b && this.f2217b == bVar.f2219d) {
                return true;
            }
            if (this.f2219d != bVar.f2219d || this.f2217b != bVar.f2217b) {
                return false;
            }
            Object obj2 = this.f2218c;
            if (obj2 != null) {
                if (!obj2.equals(bVar.f2218c)) {
                    return false;
                }
            } else if (bVar.f2218c != null) {
                return false;
            }
            return true;
        }

        public int hashCode() {
            return (((this.f2216a * 31) + this.f2217b) * 31) + this.f2219d;
        }

        public String toString() {
            return Integer.toHexString(System.identityHashCode(this)) + "[" + a() + ",s:" + this.f2217b + "c:" + this.f2219d + ",p:" + this.f2218c + "]";
        }
    }

    a(InterfaceC0039a interfaceC0039a) {
        this(interfaceC0039a, false);
    }

    private void c(b bVar) {
        v(bVar);
    }

    private void d(b bVar) {
        v(bVar);
    }

    private void f(b bVar) {
        boolean z;
        byte b2;
        int i2 = bVar.f2217b;
        int i3 = bVar.f2219d + i2;
        byte b3 = -1;
        int i4 = i2;
        int i5 = 0;
        while (i4 < i3) {
            if (this.f2211d.c(i4) != null || h(i4)) {
                if (b3 == 0) {
                    k(b(2, i2, i5, null));
                    z = true;
                } else {
                    z = false;
                }
                b2 = 1;
            } else {
                if (b3 == 1) {
                    v(b(2, i2, i5, null));
                    z = true;
                } else {
                    z = false;
                }
                b2 = 0;
            }
            if (z) {
                i4 -= i5;
                i3 -= i5;
                i5 = 1;
            } else {
                i5++;
            }
            i4++;
            b3 = b2;
        }
        if (i5 != bVar.f2219d) {
            a(bVar);
            bVar = b(2, i2, i5, null);
        }
        if (b3 == 0) {
            k(bVar);
        } else {
            v(bVar);
        }
    }

    private void g(b bVar) {
        int i2 = bVar.f2217b;
        int i3 = bVar.f2219d + i2;
        int i4 = i2;
        byte b2 = -1;
        int i5 = 0;
        while (i2 < i3) {
            if (this.f2211d.c(i2) != null || h(i2)) {
                if (b2 == 0) {
                    k(b(4, i4, i5, bVar.f2218c));
                    i4 = i2;
                    i5 = 0;
                }
                b2 = 1;
            } else {
                if (b2 == 1) {
                    v(b(4, i4, i5, bVar.f2218c));
                    i4 = i2;
                    i5 = 0;
                }
                b2 = 0;
            }
            i5++;
            i2++;
        }
        if (i5 != bVar.f2219d) {
            Object obj = bVar.f2218c;
            a(bVar);
            bVar = b(4, i4, i5, obj);
        }
        if (b2 == 0) {
            k(bVar);
        } else {
            v(bVar);
        }
    }

    private boolean h(int i2) {
        int size = this.f2210c.size();
        for (int i3 = 0; i3 < size; i3++) {
            b bVar = this.f2210c.get(i3);
            int i4 = bVar.f2216a;
            if (i4 == 8) {
                if (n(bVar.f2219d, i3 + 1) == i2) {
                    return true;
                }
            } else if (i4 == 1) {
                int i5 = bVar.f2217b;
                int i6 = bVar.f2219d + i5;
                while (i5 < i6) {
                    if (n(i5, i3 + 1) == i2) {
                        return true;
                    }
                    i5++;
                }
            } else {
                continue;
            }
        }
        return false;
    }

    private void k(b bVar) {
        int i2;
        int i3 = bVar.f2216a;
        if (i3 == 1 || i3 == 8) {
            throw new IllegalArgumentException("should not dispatch add or move for pre layout");
        }
        int iZ = z(bVar.f2217b, i3);
        int i4 = bVar.f2217b;
        int i5 = bVar.f2216a;
        if (i5 == 2) {
            i2 = 0;
        } else {
            if (i5 != 4) {
                throw new IllegalArgumentException("op should be remove or update." + bVar);
            }
            i2 = 1;
        }
        int i6 = 1;
        for (int i7 = 1; i7 < bVar.f2219d; i7++) {
            int iZ2 = z(bVar.f2217b + (i2 * i7), bVar.f2216a);
            int i8 = bVar.f2216a;
            if (i8 == 2 ? iZ2 == iZ : i8 == 4 && iZ2 == iZ + 1) {
                i6++;
            } else {
                b bVarB = b(i8, iZ, i6, bVar.f2218c);
                l(bVarB, i4);
                a(bVarB);
                if (bVar.f2216a == 4) {
                    i4 += i6;
                }
                iZ = iZ2;
                i6 = 1;
            }
        }
        Object obj = bVar.f2218c;
        a(bVar);
        if (i6 > 0) {
            b bVarB2 = b(bVar.f2216a, iZ, i6, obj);
            l(bVarB2, i4);
            a(bVarB2);
        }
    }

    private void v(b bVar) {
        this.f2210c.add(bVar);
        int i2 = bVar.f2216a;
        if (i2 == 1) {
            this.f2211d.g(bVar.f2217b, bVar.f2219d);
            return;
        }
        if (i2 == 2) {
            this.f2211d.e(bVar.f2217b, bVar.f2219d);
            return;
        }
        if (i2 == 4) {
            this.f2211d.h(bVar.f2217b, bVar.f2219d, bVar.f2218c);
        } else {
            if (i2 == 8) {
                this.f2211d.a(bVar.f2217b, bVar.f2219d);
                return;
            }
            throw new IllegalArgumentException("Unknown update op type for " + bVar);
        }
    }

    private int z(int i2, int i3) {
        int i4;
        int i5;
        for (int size = this.f2210c.size() - 1; size >= 0; size--) {
            b bVar = this.f2210c.get(size);
            int i6 = bVar.f2216a;
            if (i6 == 8) {
                int i7 = bVar.f2217b;
                int i8 = bVar.f2219d;
                if (i7 < i8) {
                    i5 = i7;
                    i4 = i8;
                } else {
                    i4 = i7;
                    i5 = i8;
                }
                if (i2 < i5 || i2 > i4) {
                    if (i2 < i7) {
                        if (i3 == 1) {
                            bVar.f2217b = i7 + 1;
                            bVar.f2219d = i8 + 1;
                        } else if (i3 == 2) {
                            bVar.f2217b = i7 - 1;
                            bVar.f2219d = i8 - 1;
                        }
                    }
                } else if (i5 == i7) {
                    if (i3 == 1) {
                        bVar.f2219d = i8 + 1;
                    } else if (i3 == 2) {
                        bVar.f2219d = i8 - 1;
                    }
                    i2++;
                } else {
                    if (i3 == 1) {
                        bVar.f2217b = i7 + 1;
                    } else if (i3 == 2) {
                        bVar.f2217b = i7 - 1;
                    }
                    i2--;
                }
            } else {
                int i9 = bVar.f2217b;
                if (i9 <= i2) {
                    if (i6 == 1) {
                        i2 -= bVar.f2219d;
                    } else if (i6 == 2) {
                        i2 += bVar.f2219d;
                    }
                } else if (i3 == 1) {
                    bVar.f2217b = i9 + 1;
                } else if (i3 == 2) {
                    bVar.f2217b = i9 - 1;
                }
            }
        }
        for (int size2 = this.f2210c.size() - 1; size2 >= 0; size2--) {
            b bVar2 = this.f2210c.get(size2);
            if (bVar2.f2216a == 8) {
                int i10 = bVar2.f2219d;
                if (i10 == bVar2.f2217b || i10 < 0) {
                    this.f2210c.remove(size2);
                    a(bVar2);
                }
            } else if (bVar2.f2219d <= 0) {
                this.f2210c.remove(size2);
                a(bVar2);
            }
        }
        return i2;
    }

    @Override // androidx.recyclerview.widget.m.a
    public void a(b bVar) {
        if (this.f2213f) {
            return;
        }
        bVar.f2218c = null;
        this.f2208a.a(bVar);
    }

    @Override // androidx.recyclerview.widget.m.a
    public b b(int i2, int i3, int i4, Object obj) {
        b bVarB = this.f2208a.b();
        if (bVarB == null) {
            return new b(i2, i3, i4, obj);
        }
        bVarB.f2216a = i2;
        bVarB.f2217b = i3;
        bVarB.f2219d = i4;
        bVarB.f2218c = obj;
        return bVarB;
    }

    public int e(int i2) {
        int size = this.f2209b.size();
        for (int i3 = 0; i3 < size; i3++) {
            b bVar = this.f2209b.get(i3);
            int i4 = bVar.f2216a;
            if (i4 != 1) {
                if (i4 == 2) {
                    int i5 = bVar.f2217b;
                    if (i5 <= i2) {
                        int i6 = bVar.f2219d;
                        if (i5 + i6 > i2) {
                            return -1;
                        }
                        i2 -= i6;
                    } else {
                        continue;
                    }
                } else if (i4 == 8) {
                    int i7 = bVar.f2217b;
                    if (i7 == i2) {
                        i2 = bVar.f2219d;
                    } else {
                        if (i7 < i2) {
                            i2--;
                        }
                        if (bVar.f2219d <= i2) {
                            i2++;
                        }
                    }
                }
            } else if (bVar.f2217b <= i2) {
                i2 += bVar.f2219d;
            }
        }
        return i2;
    }

    void i() {
        int size = this.f2210c.size();
        for (int i2 = 0; i2 < size; i2++) {
            this.f2211d.b(this.f2210c.get(i2));
        }
        x(this.f2210c);
        this.f2215h = 0;
    }

    void j() {
        i();
        int size = this.f2209b.size();
        for (int i2 = 0; i2 < size; i2++) {
            b bVar = this.f2209b.get(i2);
            int i3 = bVar.f2216a;
            if (i3 == 1) {
                this.f2211d.b(bVar);
                this.f2211d.g(bVar.f2217b, bVar.f2219d);
            } else if (i3 == 2) {
                this.f2211d.b(bVar);
                this.f2211d.d(bVar.f2217b, bVar.f2219d);
            } else if (i3 == 4) {
                this.f2211d.b(bVar);
                this.f2211d.h(bVar.f2217b, bVar.f2219d, bVar.f2218c);
            } else if (i3 == 8) {
                this.f2211d.b(bVar);
                this.f2211d.a(bVar.f2217b, bVar.f2219d);
            }
            Runnable runnable = this.f2212e;
            if (runnable != null) {
                runnable.run();
            }
        }
        x(this.f2209b);
        this.f2215h = 0;
    }

    void l(b bVar, int i2) {
        this.f2211d.f(bVar);
        int i3 = bVar.f2216a;
        if (i3 == 2) {
            this.f2211d.d(i2, bVar.f2219d);
        } else {
            if (i3 != 4) {
                throw new IllegalArgumentException("only remove and update ops can be dispatched in first pass");
            }
            this.f2211d.h(i2, bVar.f2219d, bVar.f2218c);
        }
    }

    int m(int i2) {
        return n(i2, 0);
    }

    int n(int i2, int i3) {
        int size = this.f2210c.size();
        while (i3 < size) {
            b bVar = this.f2210c.get(i3);
            int i4 = bVar.f2216a;
            if (i4 == 8) {
                int i5 = bVar.f2217b;
                if (i5 == i2) {
                    i2 = bVar.f2219d;
                } else {
                    if (i5 < i2) {
                        i2--;
                    }
                    if (bVar.f2219d <= i2) {
                        i2++;
                    }
                }
            } else {
                int i6 = bVar.f2217b;
                if (i6 > i2) {
                    continue;
                } else if (i4 == 2) {
                    int i7 = bVar.f2219d;
                    if (i2 < i6 + i7) {
                        return -1;
                    }
                    i2 -= i7;
                } else if (i4 == 1) {
                    i2 += bVar.f2219d;
                }
            }
            i3++;
        }
        return i2;
    }

    boolean o(int i2) {
        return (i2 & this.f2215h) != 0;
    }

    boolean p() {
        return this.f2209b.size() > 0;
    }

    boolean q() {
        return (this.f2210c.isEmpty() || this.f2209b.isEmpty()) ? false : true;
    }

    boolean r(int i2, int i3, Object obj) {
        if (i3 < 1) {
            return false;
        }
        this.f2209b.add(b(4, i2, i3, obj));
        this.f2215h |= 4;
        return this.f2209b.size() == 1;
    }

    boolean s(int i2, int i3) {
        if (i3 < 1) {
            return false;
        }
        this.f2209b.add(b(1, i2, i3, null));
        this.f2215h |= 1;
        return this.f2209b.size() == 1;
    }

    boolean t(int i2, int i3, int i4) {
        if (i2 == i3) {
            return false;
        }
        if (i4 != 1) {
            throw new IllegalArgumentException("Moving more than 1 item is not supported yet");
        }
        this.f2209b.add(b(8, i2, i3, null));
        this.f2215h |= 8;
        return this.f2209b.size() == 1;
    }

    boolean u(int i2, int i3) {
        if (i3 < 1) {
            return false;
        }
        this.f2209b.add(b(2, i2, i3, null));
        this.f2215h |= 2;
        return this.f2209b.size() == 1;
    }

    void w() {
        this.f2214g.b(this.f2209b);
        int size = this.f2209b.size();
        for (int i2 = 0; i2 < size; i2++) {
            b bVar = this.f2209b.get(i2);
            int i3 = bVar.f2216a;
            if (i3 == 1) {
                c(bVar);
            } else if (i3 == 2) {
                f(bVar);
            } else if (i3 == 4) {
                g(bVar);
            } else if (i3 == 8) {
                d(bVar);
            }
            Runnable runnable = this.f2212e;
            if (runnable != null) {
                runnable.run();
            }
        }
        this.f2209b.clear();
    }

    void x(List<b> list) {
        int size = list.size();
        for (int i2 = 0; i2 < size; i2++) {
            a(list.get(i2));
        }
        list.clear();
    }

    void y() {
        x(this.f2209b);
        x(this.f2210c);
        this.f2215h = 0;
    }

    a(InterfaceC0039a interfaceC0039a, boolean z) {
        this.f2208a = new b.g.k.f(30);
        this.f2209b = new ArrayList<>();
        this.f2210c = new ArrayList<>();
        this.f2215h = 0;
        this.f2211d = interfaceC0039a;
        this.f2213f = z;
        this.f2214g = new m(this);
    }
}
