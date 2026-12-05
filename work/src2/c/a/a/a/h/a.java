package c.a.a.a.h;

import android.view.View;
import c.a.a.a.l.e;
import c.a.a.a.l.f;
import c.a.a.a.l.i;

/* JADX INFO: compiled from: MoveViewJob.java */
/* JADX INFO: loaded from: classes.dex */
public class a extends b {
    private static e<a> j;

    static {
        e<a> eVarA = e.a(2, new a(null, 0.0f, 0.0f, null, null));
        j = eVarA;
        eVarA.g(0.5f);
    }

    public a(i iVar, float f2, float f3, f fVar, View view) {
        super(iVar, f2, f3, fVar, view);
    }

    public static a b(i iVar, float f2, float f3, f fVar, View view) {
        a aVar = (a) j.b();
        aVar.f3797e = iVar;
        aVar.f3798f = f2;
        aVar.f3799g = f3;
        aVar.f3800h = fVar;
        aVar.f3801i = view;
        return aVar;
    }

    public static void c(a aVar) {
        j.c(aVar);
    }

    @Override // c.a.a.a.l.e.a
    protected e.a a() {
        return new a(this.f3797e, this.f3798f, this.f3799g, this.f3800h, this.f3801i);
    }

    @Override // java.lang.Runnable
    public void run() {
        float[] fArr = this.f3796d;
        fArr[0] = this.f3798f;
        fArr[1] = this.f3799g;
        this.f3800h.e(fArr);
        this.f3797e.e(this.f3796d, this.f3801i);
        c(this);
    }
}
