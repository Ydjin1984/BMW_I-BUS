package b.s;

import android.animation.TimeInterpolator;
import android.util.AndroidRuntimeException;
import android.view.View;
import android.view.ViewGroup;
import java.util.ArrayList;
import java.util.Iterator;

/* JADX INFO: compiled from: TransitionSet.java */
/* JADX INFO: loaded from: classes.dex */
public class q extends m {
    int N;
    private ArrayList<m> L = new ArrayList<>();
    private boolean M = true;
    boolean O = false;
    private int P = 0;

    /* JADX INFO: compiled from: TransitionSet.java */
    class a extends n {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        final /* synthetic */ m f3568a;

        a(m mVar) {
            this.f3568a = mVar;
        }

        @Override // b.s.m.f
        public void e(m mVar) {
            this.f3568a.T();
            mVar.P(this);
        }
    }

    /* JADX INFO: compiled from: TransitionSet.java */
    static class b extends n {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        q f3570a;

        b(q qVar) {
            this.f3570a = qVar;
        }

        @Override // b.s.n, b.s.m.f
        public void c(m mVar) {
            q qVar = this.f3570a;
            if (qVar.O) {
                return;
            }
            qVar.a0();
            this.f3570a.O = true;
        }

        @Override // b.s.m.f
        public void e(m mVar) {
            q qVar = this.f3570a;
            int i2 = qVar.N - 1;
            qVar.N = i2;
            if (i2 == 0) {
                qVar.O = false;
                qVar.p();
            }
            mVar.P(this);
        }
    }

    private void f0(m mVar) {
        this.L.add(mVar);
        mVar.v = this;
    }

    private void o0() {
        b bVar = new b(this);
        Iterator<m> it = this.L.iterator();
        while (it.hasNext()) {
            it.next().a(bVar);
        }
        this.N = this.L.size();
    }

    @Override // b.s.m
    public void N(View view) {
        super.N(view);
        int size = this.L.size();
        for (int i2 = 0; i2 < size; i2++) {
            this.L.get(i2).N(view);
        }
    }

    @Override // b.s.m
    public void R(View view) {
        super.R(view);
        int size = this.L.size();
        for (int i2 = 0; i2 < size; i2++) {
            this.L.get(i2).R(view);
        }
    }

    @Override // b.s.m
    protected void T() {
        if (this.L.isEmpty()) {
            a0();
            p();
            return;
        }
        o0();
        if (this.M) {
            Iterator<m> it = this.L.iterator();
            while (it.hasNext()) {
                it.next().T();
            }
            return;
        }
        for (int i2 = 1; i2 < this.L.size(); i2++) {
            this.L.get(i2 - 1).a(new a(this.L.get(i2)));
        }
        m mVar = this.L.get(0);
        if (mVar != null) {
            mVar.T();
        }
    }

    @Override // b.s.m
    public void V(m.e eVar) {
        super.V(eVar);
        this.P |= 8;
        int size = this.L.size();
        for (int i2 = 0; i2 < size; i2++) {
            this.L.get(i2).V(eVar);
        }
    }

    @Override // b.s.m
    public void X(g gVar) {
        super.X(gVar);
        this.P |= 4;
        if (this.L != null) {
            for (int i2 = 0; i2 < this.L.size(); i2++) {
                this.L.get(i2).X(gVar);
            }
        }
    }

    @Override // b.s.m
    public void Y(p pVar) {
        super.Y(pVar);
        this.P |= 2;
        int size = this.L.size();
        for (int i2 = 0; i2 < size; i2++) {
            this.L.get(i2).Y(pVar);
        }
    }

    @Override // b.s.m
    String b0(String str) {
        String strB0 = super.b0(str);
        for (int i2 = 0; i2 < this.L.size(); i2++) {
            StringBuilder sb = new StringBuilder();
            sb.append(strB0);
            sb.append("\n");
            sb.append(this.L.get(i2).b0(str + "  "));
            strB0 = sb.toString();
        }
        return strB0;
    }

    @Override // b.s.m
    /* JADX INFO: renamed from: c0, reason: merged with bridge method [inline-methods] */
    public q a(m.f fVar) {
        return (q) super.a(fVar);
    }

    @Override // b.s.m
    /* JADX INFO: renamed from: d0, reason: merged with bridge method [inline-methods] */
    public q b(View view) {
        for (int i2 = 0; i2 < this.L.size(); i2++) {
            this.L.get(i2).b(view);
        }
        return (q) super.b(view);
    }

    public q e0(m mVar) {
        f0(mVar);
        long j = this.f3550g;
        if (j >= 0) {
            mVar.U(j);
        }
        if ((this.P & 1) != 0) {
            mVar.W(s());
        }
        if ((this.P & 2) != 0) {
            mVar.Y(w());
        }
        if ((this.P & 4) != 0) {
            mVar.X(v());
        }
        if ((this.P & 8) != 0) {
            mVar.V(r());
        }
        return this;
    }

    @Override // b.s.m
    protected void f() {
        super.f();
        int size = this.L.size();
        for (int i2 = 0; i2 < size; i2++) {
            this.L.get(i2).f();
        }
    }

    @Override // b.s.m
    public void g(s sVar) {
        if (G(sVar.f3575b)) {
            for (m mVar : this.L) {
                if (mVar.G(sVar.f3575b)) {
                    mVar.g(sVar);
                    sVar.f3576c.add(mVar);
                }
            }
        }
    }

    public m g0(int i2) {
        if (i2 < 0 || i2 >= this.L.size()) {
            return null;
        }
        return this.L.get(i2);
    }

    public int h0() {
        return this.L.size();
    }

    @Override // b.s.m
    void i(s sVar) {
        super.i(sVar);
        int size = this.L.size();
        for (int i2 = 0; i2 < size; i2++) {
            this.L.get(i2).i(sVar);
        }
    }

    @Override // b.s.m
    /* JADX INFO: renamed from: i0, reason: merged with bridge method [inline-methods] */
    public q P(m.f fVar) {
        return (q) super.P(fVar);
    }

    @Override // b.s.m
    public void j(s sVar) {
        if (G(sVar.f3575b)) {
            for (m mVar : this.L) {
                if (mVar.G(sVar.f3575b)) {
                    mVar.j(sVar);
                    sVar.f3576c.add(mVar);
                }
            }
        }
    }

    @Override // b.s.m
    /* JADX INFO: renamed from: j0, reason: merged with bridge method [inline-methods] */
    public q Q(View view) {
        for (int i2 = 0; i2 < this.L.size(); i2++) {
            this.L.get(i2).Q(view);
        }
        return (q) super.Q(view);
    }

    @Override // b.s.m
    /* JADX INFO: renamed from: k0, reason: merged with bridge method [inline-methods] */
    public q U(long j) {
        ArrayList<m> arrayList;
        super.U(j);
        if (this.f3550g >= 0 && (arrayList = this.L) != null) {
            int size = arrayList.size();
            for (int i2 = 0; i2 < size; i2++) {
                this.L.get(i2).U(j);
            }
        }
        return this;
    }

    @Override // b.s.m
    /* JADX INFO: renamed from: l0, reason: merged with bridge method [inline-methods] */
    public q W(TimeInterpolator timeInterpolator) {
        this.P |= 1;
        ArrayList<m> arrayList = this.L;
        if (arrayList != null) {
            int size = arrayList.size();
            for (int i2 = 0; i2 < size; i2++) {
                this.L.get(i2).W(timeInterpolator);
            }
        }
        return (q) super.W(timeInterpolator);
    }

    @Override // b.s.m
    /* JADX INFO: renamed from: m */
    public m clone() {
        q qVar = (q) super.clone();
        qVar.L = new ArrayList<>();
        int size = this.L.size();
        for (int i2 = 0; i2 < size; i2++) {
            qVar.f0(this.L.get(i2).clone());
        }
        return qVar;
    }

    public q m0(int i2) {
        if (i2 == 0) {
            this.M = true;
        } else {
            if (i2 != 1) {
                throw new AndroidRuntimeException("Invalid parameter for TransitionSet ordering: " + i2);
            }
            this.M = false;
        }
        return this;
    }

    @Override // b.s.m
    /* JADX INFO: renamed from: n0, reason: merged with bridge method [inline-methods] */
    public q Z(long j) {
        return (q) super.Z(j);
    }

    @Override // b.s.m
    protected void o(ViewGroup viewGroup, t tVar, t tVar2, ArrayList<s> arrayList, ArrayList<s> arrayList2) {
        long jY = y();
        int size = this.L.size();
        for (int i2 = 0; i2 < size; i2++) {
            m mVar = this.L.get(i2);
            if (jY > 0 && (this.M || i2 == 0)) {
                long jY2 = mVar.y();
                if (jY2 > 0) {
                    mVar.Z(jY2 + jY);
                } else {
                    mVar.Z(jY);
                }
            }
            mVar.o(viewGroup, tVar, tVar2, arrayList, arrayList2);
        }
    }
}
