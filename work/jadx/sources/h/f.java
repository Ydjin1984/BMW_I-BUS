package h;

import e.o;
import e.t.d.i;

/* JADX INFO: compiled from: SegmentPool.kt */
/* JADX INFO: loaded from: classes.dex */
public final class f {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static e f7539a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static long f7540b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final f f7541c = new f();

    private f() {
    }

    public static final void a(e eVar) {
        i.g(eVar, "segment");
        if (!(eVar.f7537g == null && eVar.f7538h == null)) {
            throw new IllegalArgumentException("Failed requirement.".toString());
        }
        if (eVar.f7535e) {
            return;
        }
        synchronized (f7541c) {
            long j = f7540b;
            long j2 = 8192;
            if (j + j2 > 65536) {
                return;
            }
            f7540b = j + j2;
            eVar.f7537g = f7539a;
            eVar.f7534d = 0;
            eVar.f7533c = 0;
            f7539a = eVar;
            o oVar = o.f7256a;
        }
    }

    public static final e b() {
        synchronized (f7541c) {
            e eVar = f7539a;
            if (eVar == null) {
                return new e();
            }
            f7539a = eVar.f7537g;
            eVar.f7537g = null;
            f7540b -= (long) 8192;
            return eVar;
        }
    }
}
