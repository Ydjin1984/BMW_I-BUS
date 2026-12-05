package androidx.recyclerview.widget;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.Comparator;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: compiled from: DiffUtil.java */
/* JADX INFO: loaded from: classes.dex */
public class f {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final Comparator<C0041f> f2272a = new a();

    /* JADX INFO: compiled from: DiffUtil.java */
    static class a implements Comparator<C0041f> {
        a() {
        }

        @Override // java.util.Comparator
        /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
        public int compare(C0041f c0041f, C0041f c0041f2) {
            int i2 = c0041f.f2287a - c0041f2.f2287a;
            return i2 == 0 ? c0041f.f2288b - c0041f2.f2288b : i2;
        }
    }

    /* JADX INFO: compiled from: DiffUtil.java */
    public static abstract class b {
        public abstract boolean a(int i2, int i3);

        public abstract boolean b(int i2, int i3);

        public Object c(int i2, int i3) {
            return null;
        }

        public abstract int d();

        public abstract int e();
    }

    /* JADX INFO: compiled from: DiffUtil.java */
    public static class c {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private final List<C0041f> f2273a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private final int[] f2274b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private final int[] f2275c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        private final b f2276d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        private final int f2277e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        private final int f2278f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        private final boolean f2279g;

        c(b bVar, List<C0041f> list, int[] iArr, int[] iArr2, boolean z) {
            this.f2273a = list;
            this.f2274b = iArr;
            this.f2275c = iArr2;
            Arrays.fill(iArr, 0);
            Arrays.fill(iArr2, 0);
            this.f2276d = bVar;
            this.f2277e = bVar.e();
            this.f2278f = bVar.d();
            this.f2279g = z;
            a();
            h();
        }

        private void a() {
            C0041f c0041f = this.f2273a.isEmpty() ? null : this.f2273a.get(0);
            if (c0041f != null && c0041f.f2287a == 0 && c0041f.f2288b == 0) {
                return;
            }
            C0041f c0041f2 = new C0041f();
            c0041f2.f2287a = 0;
            c0041f2.f2288b = 0;
            c0041f2.f2290d = false;
            c0041f2.f2289c = 0;
            c0041f2.f2291e = false;
            this.f2273a.add(0, c0041f2);
        }

        private void b(List<d> list, l lVar, int i2, int i3, int i4) {
            if (!this.f2279g) {
                lVar.b(i2, i3);
                return;
            }
            for (int i5 = i3 - 1; i5 >= 0; i5--) {
                int[] iArr = this.f2275c;
                int i6 = i4 + i5;
                int i7 = iArr[i6] & 31;
                if (i7 == 0) {
                    lVar.b(i2, 1);
                    Iterator<d> it = list.iterator();
                    while (it.hasNext()) {
                        it.next().f2281b++;
                    }
                } else if (i7 == 4 || i7 == 8) {
                    int i8 = iArr[i6] >> 5;
                    lVar.c(j(list, i8, true).f2281b, i2);
                    if (i7 == 4) {
                        lVar.d(i2, 1, this.f2276d.c(i8, i6));
                    }
                } else {
                    if (i7 != 16) {
                        throw new IllegalStateException("unknown flag for pos " + i6 + " " + Long.toBinaryString(i7));
                    }
                    list.add(new d(i6, i2, false));
                }
            }
        }

        private void c(List<d> list, l lVar, int i2, int i3, int i4) {
            if (!this.f2279g) {
                lVar.a(i2, i3);
                return;
            }
            for (int i5 = i3 - 1; i5 >= 0; i5--) {
                int[] iArr = this.f2274b;
                int i6 = i4 + i5;
                int i7 = iArr[i6] & 31;
                if (i7 == 0) {
                    lVar.a(i2 + i5, 1);
                    Iterator<d> it = list.iterator();
                    while (it.hasNext()) {
                        it.next().f2281b--;
                    }
                } else if (i7 == 4 || i7 == 8) {
                    int i8 = iArr[i6] >> 5;
                    d dVarJ = j(list, i8, false);
                    lVar.c(i2 + i5, dVarJ.f2281b - 1);
                    if (i7 == 4) {
                        lVar.d(dVarJ.f2281b - 1, 1, this.f2276d.c(i6, i8));
                    }
                } else {
                    if (i7 != 16) {
                        throw new IllegalStateException("unknown flag for pos " + i6 + " " + Long.toBinaryString(i7));
                    }
                    list.add(new d(i6, i2 + i5, true));
                }
            }
        }

        private void f(int i2, int i3, int i4) {
            if (this.f2274b[i2 - 1] != 0) {
                return;
            }
            g(i2, i3, i4, false);
        }

        private boolean g(int i2, int i3, int i4, boolean z) {
            int i5;
            int i6;
            int i7;
            if (z) {
                i3--;
                i6 = i2;
                i5 = i3;
            } else {
                i5 = i2 - 1;
                i6 = i5;
            }
            while (i4 >= 0) {
                C0041f c0041f = this.f2273a.get(i4);
                int i8 = c0041f.f2287a;
                int i9 = c0041f.f2289c;
                int i10 = i8 + i9;
                int i11 = c0041f.f2288b + i9;
                if (z) {
                    for (int i12 = i6 - 1; i12 >= i10; i12--) {
                        if (this.f2276d.b(i12, i5)) {
                            i7 = this.f2276d.a(i12, i5) ? 8 : 4;
                            this.f2275c[i5] = (i12 << 5) | 16;
                            this.f2274b[i12] = (i5 << 5) | i7;
                            return true;
                        }
                    }
                } else {
                    for (int i13 = i3 - 1; i13 >= i11; i13--) {
                        if (this.f2276d.b(i5, i13)) {
                            i7 = this.f2276d.a(i5, i13) ? 8 : 4;
                            int i14 = i2 - 1;
                            this.f2274b[i14] = (i13 << 5) | 16;
                            this.f2275c[i13] = (i14 << 5) | i7;
                            return true;
                        }
                    }
                }
                i6 = c0041f.f2287a;
                i3 = c0041f.f2288b;
                i4--;
            }
            return false;
        }

        private void h() {
            int i2 = this.f2277e;
            int i3 = this.f2278f;
            for (int size = this.f2273a.size() - 1; size >= 0; size--) {
                C0041f c0041f = this.f2273a.get(size);
                int i4 = c0041f.f2287a;
                int i5 = c0041f.f2289c;
                int i6 = i4 + i5;
                int i7 = c0041f.f2288b + i5;
                if (this.f2279g) {
                    while (i2 > i6) {
                        f(i2, i3, size);
                        i2--;
                    }
                    while (i3 > i7) {
                        i(i2, i3, size);
                        i3--;
                    }
                }
                for (int i8 = 0; i8 < c0041f.f2289c; i8++) {
                    int i9 = c0041f.f2287a + i8;
                    int i10 = c0041f.f2288b + i8;
                    int i11 = this.f2276d.a(i9, i10) ? 1 : 2;
                    this.f2274b[i9] = (i10 << 5) | i11;
                    this.f2275c[i10] = (i9 << 5) | i11;
                }
                i2 = c0041f.f2287a;
                i3 = c0041f.f2288b;
            }
        }

        private void i(int i2, int i3, int i4) {
            if (this.f2275c[i3 - 1] != 0) {
                return;
            }
            g(i2, i3, i4, true);
        }

        private static d j(List<d> list, int i2, boolean z) {
            int size = list.size() - 1;
            while (size >= 0) {
                d dVar = list.get(size);
                if (dVar.f2280a == i2 && dVar.f2282c == z) {
                    list.remove(size);
                    while (size < list.size()) {
                        list.get(size).f2281b += z ? 1 : -1;
                        size++;
                    }
                    return dVar;
                }
                size--;
            }
            return null;
        }

        public void d(l lVar) {
            androidx.recyclerview.widget.c cVar = lVar instanceof androidx.recyclerview.widget.c ? (androidx.recyclerview.widget.c) lVar : new androidx.recyclerview.widget.c(lVar);
            List<d> arrayList = new ArrayList<>();
            int i2 = this.f2277e;
            int i3 = this.f2278f;
            for (int size = this.f2273a.size() - 1; size >= 0; size--) {
                C0041f c0041f = this.f2273a.get(size);
                int i4 = c0041f.f2289c;
                int i5 = c0041f.f2287a + i4;
                int i6 = c0041f.f2288b + i4;
                if (i5 < i2) {
                    c(arrayList, cVar, i5, i2 - i5, i5);
                }
                if (i6 < i3) {
                    b(arrayList, cVar, i5, i3 - i6, i6);
                }
                for (int i7 = i4 - 1; i7 >= 0; i7--) {
                    int[] iArr = this.f2274b;
                    int i8 = c0041f.f2287a;
                    if ((iArr[i8 + i7] & 31) == 2) {
                        cVar.d(i8 + i7, 1, this.f2276d.c(i8 + i7, c0041f.f2288b + i7));
                    }
                }
                i2 = c0041f.f2287a;
                i3 = c0041f.f2288b;
            }
            cVar.e();
        }

        public void e(RecyclerView.g gVar) {
            d(new androidx.recyclerview.widget.b(gVar));
        }
    }

    /* JADX INFO: compiled from: DiffUtil.java */
    private static class d {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        int f2280a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        int f2281b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        boolean f2282c;

        public d(int i2, int i3, boolean z) {
            this.f2280a = i2;
            this.f2281b = i3;
            this.f2282c = z;
        }
    }

    /* JADX INFO: compiled from: DiffUtil.java */
    static class e {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        int f2283a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        int f2284b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        int f2285c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        int f2286d;

        public e() {
        }

        public e(int i2, int i3, int i4, int i5) {
            this.f2283a = i2;
            this.f2284b = i3;
            this.f2285c = i4;
            this.f2286d = i5;
        }
    }

    /* JADX INFO: renamed from: androidx.recyclerview.widget.f$f, reason: collision with other inner class name */
    /* JADX INFO: compiled from: DiffUtil.java */
    static class C0041f {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        int f2287a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        int f2288b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        int f2289c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        boolean f2290d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        boolean f2291e;

        C0041f() {
        }
    }

    public static c a(b bVar) {
        return b(bVar, true);
    }

    public static c b(b bVar, boolean z) {
        int iE = bVar.e();
        int iD = bVar.d();
        ArrayList arrayList = new ArrayList();
        ArrayList arrayList2 = new ArrayList();
        arrayList2.add(new e(0, iE, 0, iD));
        int iAbs = iE + iD + Math.abs(iE - iD);
        int i2 = iAbs * 2;
        int[] iArr = new int[i2];
        int[] iArr2 = new int[i2];
        ArrayList arrayList3 = new ArrayList();
        while (!arrayList2.isEmpty()) {
            e eVar = (e) arrayList2.remove(arrayList2.size() - 1);
            C0041f c0041fC = c(bVar, eVar.f2283a, eVar.f2284b, eVar.f2285c, eVar.f2286d, iArr, iArr2, iAbs);
            if (c0041fC != null) {
                if (c0041fC.f2289c > 0) {
                    arrayList.add(c0041fC);
                }
                c0041fC.f2287a += eVar.f2283a;
                c0041fC.f2288b += eVar.f2285c;
                e eVar2 = arrayList3.isEmpty() ? new e() : (e) arrayList3.remove(arrayList3.size() - 1);
                eVar2.f2283a = eVar.f2283a;
                eVar2.f2285c = eVar.f2285c;
                if (c0041fC.f2291e) {
                    eVar2.f2284b = c0041fC.f2287a;
                    eVar2.f2286d = c0041fC.f2288b;
                } else if (c0041fC.f2290d) {
                    eVar2.f2284b = c0041fC.f2287a - 1;
                    eVar2.f2286d = c0041fC.f2288b;
                } else {
                    eVar2.f2284b = c0041fC.f2287a;
                    eVar2.f2286d = c0041fC.f2288b - 1;
                }
                arrayList2.add(eVar2);
                if (!c0041fC.f2291e) {
                    int i3 = c0041fC.f2287a;
                    int i4 = c0041fC.f2289c;
                    eVar.f2283a = i3 + i4;
                    eVar.f2285c = c0041fC.f2288b + i4;
                } else if (c0041fC.f2290d) {
                    int i5 = c0041fC.f2287a;
                    int i6 = c0041fC.f2289c;
                    eVar.f2283a = i5 + i6 + 1;
                    eVar.f2285c = c0041fC.f2288b + i6;
                } else {
                    int i7 = c0041fC.f2287a;
                    int i8 = c0041fC.f2289c;
                    eVar.f2283a = i7 + i8;
                    eVar.f2285c = c0041fC.f2288b + i8 + 1;
                }
                arrayList2.add(eVar);
            } else {
                arrayList3.add(eVar);
            }
        }
        Collections.sort(arrayList, f2272a);
        return new c(bVar, arrayList, iArr, iArr2, z);
    }

    /* JADX WARN: Code duplicated, block: B:20:0x004d  */
    /*  JADX ERROR: JadxRuntimeException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxRuntimeException: Not found exit edge by exit block: B:52:0x00cd
        	at jadx.core.dex.visitors.regions.maker.LoopRegionMaker.checkLoopExits(LoopRegionMaker.java:272)
        	at jadx.core.dex.visitors.regions.maker.LoopRegionMaker.makeLoopRegion(LoopRegionMaker.java:237)
        	at jadx.core.dex.visitors.regions.maker.LoopRegionMaker.process(LoopRegionMaker.java:80)
        	at jadx.core.dex.visitors.regions.maker.RegionMaker.traverse(RegionMaker.java:92)
        	at jadx.core.dex.visitors.regions.maker.RegionMaker.makeRegion(RegionMaker.java:69)
        	at jadx.core.dex.visitors.regions.maker.IfRegionMaker.process(IfRegionMaker.java:111)
        	at jadx.core.dex.visitors.regions.maker.RegionMaker.traverse(RegionMaker.java:109)
        	at jadx.core.dex.visitors.regions.maker.RegionMaker.makeRegion(RegionMaker.java:69)
        	at jadx.core.dex.visitors.regions.maker.LoopRegionMaker.process(LoopRegionMaker.java:162)
        	at jadx.core.dex.visitors.regions.maker.RegionMaker.traverse(RegionMaker.java:92)
        	at jadx.core.dex.visitors.regions.maker.RegionMaker.makeRegion(RegionMaker.java:69)
        	at jadx.core.dex.visitors.regions.maker.LoopRegionMaker.process(LoopRegionMaker.java:162)
        	at jadx.core.dex.visitors.regions.maker.RegionMaker.traverse(RegionMaker.java:92)
        	at jadx.core.dex.visitors.regions.maker.RegionMaker.makeRegion(RegionMaker.java:69)
        	at jadx.core.dex.visitors.regions.maker.IfRegionMaker.process(IfRegionMaker.java:117)
        	at jadx.core.dex.visitors.regions.maker.RegionMaker.traverse(RegionMaker.java:109)
        	at jadx.core.dex.visitors.regions.maker.RegionMaker.makeRegion(RegionMaker.java:69)
        	at jadx.core.dex.visitors.regions.maker.RegionMaker.makeMthRegion(RegionMaker.java:49)
        	at jadx.core.dex.visitors.regions.RegionMakerVisitor.visit(RegionMakerVisitor.java:25)
        */
    private static androidx.recyclerview.widget.f.C0041f c(androidx.recyclerview.widget.f.b r19, int r20, int r21, int r22, int r23, int[] r24, int[] r25, int r26) {
        /*
            Method dump skipped, instruction units count: 305
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: androidx.recyclerview.widget.f.c(androidx.recyclerview.widget.f$b, int, int, int, int, int[], int[], int):androidx.recyclerview.widget.f$f");
    }
}
