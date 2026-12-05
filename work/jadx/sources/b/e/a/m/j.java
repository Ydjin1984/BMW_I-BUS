package b.e.a.m;

/* JADX INFO: compiled from: Optimizer.java */
/* JADX INFO: loaded from: classes.dex */
public class j {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    static boolean[] f2836a = new boolean[3];

    static void a(f fVar, b.e.a.d dVar, e eVar) {
        eVar.t = -1;
        eVar.u = -1;
        e.b bVar = fVar.Z[0];
        e.b bVar2 = e.b.WRAP_CONTENT;
        if (bVar != bVar2 && eVar.Z[0] == e.b.MATCH_PARENT) {
            int i2 = eVar.O.f2807g;
            int iR = fVar.R() - eVar.Q.f2807g;
            d dVar2 = eVar.O;
            dVar2.f2809i = dVar.q(dVar2);
            d dVar3 = eVar.Q;
            dVar3.f2809i = dVar.q(dVar3);
            dVar.f(eVar.O.f2809i, i2);
            dVar.f(eVar.Q.f2809i, iR);
            eVar.t = 2;
            eVar.F0(i2, iR);
        }
        if (fVar.Z[1] == bVar2 || eVar.Z[1] != e.b.MATCH_PARENT) {
            return;
        }
        int i3 = eVar.P.f2807g;
        int iV = fVar.v() - eVar.R.f2807g;
        d dVar4 = eVar.P;
        dVar4.f2809i = dVar.q(dVar4);
        d dVar5 = eVar.R;
        dVar5.f2809i = dVar.q(dVar5);
        dVar.f(eVar.P.f2809i, i3);
        dVar.f(eVar.R.f2809i, iV);
        if (eVar.l0 > 0 || eVar.Q() == 8) {
            d dVar6 = eVar.S;
            dVar6.f2809i = dVar.q(dVar6);
            dVar.f(eVar.S.f2809i, eVar.l0 + i3);
        }
        eVar.u = 2;
        eVar.W0(i3, iV);
    }

    public static final boolean b(int i2, int i3) {
        return (i2 & i3) == i3;
    }
}
