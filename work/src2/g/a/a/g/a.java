package g.a.a.g;

import g.a.a.e.f;
import g.a.a.e.h;

/* JADX INFO: compiled from: Unzip.java */
/* JADX INFO: loaded from: classes.dex */
class a extends Thread {
    final /* synthetic */ b f7502b;
    private final /* synthetic */ f f7503c;
    private final /* synthetic */ String f7504d;
    private final /* synthetic */ h f7505e;
    private final /* synthetic */ String f7506f;
    private final /* synthetic */ g.a.a.f.a f7507g;

    a(b bVar, String str, f fVar, String str2, h hVar, String str3, g.a.a.f.a aVar) {
        super(str);
        this.f7502b = bVar;
        this.f7503c = fVar;
        this.f7504d = str2;
        this.f7506f = str3;
        this.f7507g = aVar;
    }

    @Override // java.lang.Thread, java.lang.Runnable
    public void run() {
        try {
            this.f7502b.d(this.f7503c, this.f7504d, this.f7505e, this.f7506f, this.f7507g);
            this.f7507g.b();
        } catch (g.a.a.c.a unused) {
        }
    }
}
