package androidx.recyclerview.widget;

/* JADX INFO: compiled from: ViewInfoStore.java */
/* JADX INFO: loaded from: classes.dex */
class u {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    final b.d.g<RecyclerView.d0, a> f2358a = new b.d.g<>();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    final b.d.d<RecyclerView.d0> f2359b = new b.d.d<>();

    /* JADX INFO: compiled from: ViewInfoStore.java */
    static class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        static b.g.k.e<a> f2360a = new b.g.k.f(20);

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        int f2361b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        RecyclerView.l.c f2362c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        RecyclerView.l.c f2363d;

        private a() {
        }

        static void a() {
            while (f2360a.b() != null) {
            }
        }

        static a b() {
            a aVarB = f2360a.b();
            return aVarB == null ? new a() : aVarB;
        }

        static void c(a aVar) {
            aVar.f2361b = 0;
            aVar.f2362c = null;
            aVar.f2363d = null;
            f2360a.a(aVar);
        }
    }

    /* JADX INFO: compiled from: ViewInfoStore.java */
    interface b {
        void a(RecyclerView.d0 d0Var);

        void b(RecyclerView.d0 d0Var, RecyclerView.l.c cVar, RecyclerView.l.c cVar2);

        void c(RecyclerView.d0 d0Var, RecyclerView.l.c cVar, RecyclerView.l.c cVar2);

        void d(RecyclerView.d0 d0Var, RecyclerView.l.c cVar, RecyclerView.l.c cVar2);
    }

    u() {
    }

    private RecyclerView.l.c l(RecyclerView.d0 d0Var, int i2) {
        a aVarO;
        RecyclerView.l.c cVar;
        int iH = this.f2358a.h(d0Var);
        if (iH >= 0 && (aVarO = this.f2358a.o(iH)) != null) {
            int i3 = aVarO.f2361b;
            if ((i3 & i2) != 0) {
                int i4 = (i2 ^ (-1)) & i3;
                aVarO.f2361b = i4;
                if (i2 == 4) {
                    cVar = aVarO.f2362c;
                } else {
                    if (i2 != 8) {
                        throw new IllegalArgumentException("Must provide flag PRE or POST");
                    }
                    cVar = aVarO.f2363d;
                }
                if ((i4 & 12) == 0) {
                    this.f2358a.m(iH);
                    a.c(aVarO);
                }
                return cVar;
            }
        }
        return null;
    }

    void a(RecyclerView.d0 d0Var, RecyclerView.l.c cVar) {
        a aVarB = this.f2358a.get(d0Var);
        if (aVarB == null) {
            aVarB = a.b();
            this.f2358a.put(d0Var, aVarB);
        }
        aVarB.f2361b |= 2;
        aVarB.f2362c = cVar;
    }

    void b(RecyclerView.d0 d0Var) {
        a aVarB = this.f2358a.get(d0Var);
        if (aVarB == null) {
            aVarB = a.b();
            this.f2358a.put(d0Var, aVarB);
        }
        aVarB.f2361b |= 1;
    }

    void c(long j, RecyclerView.d0 d0Var) {
        this.f2359b.i(j, d0Var);
    }

    void d(RecyclerView.d0 d0Var, RecyclerView.l.c cVar) {
        a aVarB = this.f2358a.get(d0Var);
        if (aVarB == null) {
            aVarB = a.b();
            this.f2358a.put(d0Var, aVarB);
        }
        aVarB.f2363d = cVar;
        aVarB.f2361b |= 8;
    }

    void e(RecyclerView.d0 d0Var, RecyclerView.l.c cVar) {
        a aVarB = this.f2358a.get(d0Var);
        if (aVarB == null) {
            aVarB = a.b();
            this.f2358a.put(d0Var, aVarB);
        }
        aVarB.f2362c = cVar;
        aVarB.f2361b |= 4;
    }

    void f() {
        this.f2358a.clear();
        this.f2359b.b();
    }

    RecyclerView.d0 g(long j) {
        return this.f2359b.e(j);
    }

    boolean h(RecyclerView.d0 d0Var) {
        a aVar = this.f2358a.get(d0Var);
        return (aVar == null || (aVar.f2361b & 1) == 0) ? false : true;
    }

    boolean i(RecyclerView.d0 d0Var) {
        a aVar = this.f2358a.get(d0Var);
        return (aVar == null || (aVar.f2361b & 4) == 0) ? false : true;
    }

    void j() {
        a.a();
    }

    public void k(RecyclerView.d0 d0Var) {
        p(d0Var);
    }

    RecyclerView.l.c m(RecyclerView.d0 d0Var) {
        return l(d0Var, 8);
    }

    RecyclerView.l.c n(RecyclerView.d0 d0Var) {
        return l(d0Var, 4);
    }

    void o(b bVar) {
        for (int size = this.f2358a.size() - 1; size >= 0; size--) {
            RecyclerView.d0 d0VarK = this.f2358a.k(size);
            a aVarM = this.f2358a.m(size);
            int i2 = aVarM.f2361b;
            if ((i2 & 3) == 3) {
                bVar.a(d0VarK);
            } else if ((i2 & 1) != 0) {
                RecyclerView.l.c cVar = aVarM.f2362c;
                if (cVar == null) {
                    bVar.a(d0VarK);
                } else {
                    bVar.c(d0VarK, cVar, aVarM.f2363d);
                }
            } else if ((i2 & 14) == 14) {
                bVar.b(d0VarK, aVarM.f2362c, aVarM.f2363d);
            } else if ((i2 & 12) == 12) {
                bVar.d(d0VarK, aVarM.f2362c, aVarM.f2363d);
            } else if ((i2 & 4) != 0) {
                bVar.c(d0VarK, aVarM.f2362c, null);
            } else if ((i2 & 8) != 0) {
                bVar.b(d0VarK, aVarM.f2362c, aVarM.f2363d);
            }
            a.c(aVarM);
        }
    }

    void p(RecyclerView.d0 d0Var) {
        a aVar = this.f2358a.get(d0Var);
        if (aVar == null) {
            return;
        }
        aVar.f2361b &= -2;
    }

    void q(RecyclerView.d0 d0Var) {
        for (int iL = this.f2359b.l() - 1; iL >= 0; iL--) {
            if (d0Var == this.f2359b.m(iL)) {
                this.f2359b.k(iL);
                break;
            }
        }
        a aVarRemove = this.f2358a.remove(d0Var);
        if (aVarRemove != null) {
            a.c(aVarRemove);
        }
    }
}
