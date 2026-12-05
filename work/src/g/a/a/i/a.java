package g.a.a.i;

import g.a.a.e.m;
import java.util.ArrayList;

/* JADX INFO: compiled from: ZipEngine.java */
/* JADX INFO: loaded from: classes.dex */
class a extends Thread {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    final /* synthetic */ b f7517b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final /* synthetic */ ArrayList f7518c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private final /* synthetic */ m f7519d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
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
