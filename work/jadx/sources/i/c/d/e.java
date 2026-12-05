package i.c.d;

import java.util.ArrayList;
import java.util.List;

/* JADX INFO: compiled from: SubstituteLoggerFactory.java */
/* JADX INFO: loaded from: classes.dex */
public class e implements i.c.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    final List f7685a = new ArrayList();

    @Override // i.c.a
    public i.c.b a(String str) {
        synchronized (this.f7685a) {
            this.f7685a.add(str);
        }
        return b.f7684b;
    }

    public List b() {
        ArrayList arrayList = new ArrayList();
        synchronized (this.f7685a) {
            arrayList.addAll(this.f7685a);
        }
        return arrayList;
    }
}
