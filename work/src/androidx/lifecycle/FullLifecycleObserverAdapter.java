package androidx.lifecycle;

/* JADX INFO: loaded from: classes.dex */
class FullLifecycleObserverAdapter implements i {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final e f1706a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final i f1707b;

    static /* synthetic */ class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        static final /* synthetic */ int[] f1708a;

        static {
            int[] iArr = new int[g.b.values().length];
            f1708a = iArr;
            try {
                iArr[g.b.ON_CREATE.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                f1708a[g.b.ON_START.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                f1708a[g.b.ON_RESUME.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                f1708a[g.b.ON_PAUSE.ordinal()] = 4;
            } catch (NoSuchFieldError unused4) {
            }
            try {
                f1708a[g.b.ON_STOP.ordinal()] = 5;
            } catch (NoSuchFieldError unused5) {
            }
            try {
                f1708a[g.b.ON_DESTROY.ordinal()] = 6;
            } catch (NoSuchFieldError unused6) {
            }
            try {
                f1708a[g.b.ON_ANY.ordinal()] = 7;
            } catch (NoSuchFieldError unused7) {
            }
        }
    }

    FullLifecycleObserverAdapter(e eVar, i iVar) {
        this.f1706a = eVar;
        this.f1707b = iVar;
    }

    @Override // androidx.lifecycle.i
    public void d(k kVar, g.b bVar) {
        switch (a.f1708a[bVar.ordinal()]) {
            case 1:
                this.f1706a.c(kVar);
                break;
            case 2:
                this.f1706a.g(kVar);
                break;
            case 3:
                this.f1706a.a(kVar);
                break;
            case 4:
                this.f1706a.e(kVar);
                break;
            case 5:
                this.f1706a.f(kVar);
                break;
            case 6:
                this.f1706a.b(kVar);
                break;
            case 7:
                throw new IllegalArgumentException("ON_ANY must not been send by anybody");
        }
        i iVar = this.f1707b;
        if (iVar != null) {
            iVar.d(kVar, bVar);
        }
    }
}
