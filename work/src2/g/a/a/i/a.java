package g.a.a.i;

import g.a.a.e.m;
import java.util.ArrayList;

/* JADX INFO: compiled from: ZipEngine.java */
/* JADX INFO: loaded from: classes.dex */
class a extends Thread {
    final /* synthetic */ b f7517b;
    private final /* synthetic */ ArrayList f7518c;
    private final /* synthetic */ m f7519d;
    private final /* synthetic */ g.a.a.f.a f7520e;

    a(b bVar, String str, ArrayList arrayList, m mVar, g.a.a.f.a aVar) {
        super(str);
        this.f7517b = bVar;
        this.f7518c = arrayList;
        this.f7519d = mVar;
        this.f7520e = aVar;
    }

    @Override // java.lang.Thread, java.lang.Runnable
    public void run() throws Throwable {
        try {
            this.f7517b.f(this.f7518c, this.f7519d, this.f7520e);
        } catch (g.a.a.c.a unused) {
        }
    }
}
