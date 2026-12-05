package i.b.d;

/* JADX INFO: compiled from: Pbes2HmacShaWithAesKeyWrapAlgorithm.java */
/* JADX INFO: loaded from: classes.dex */
public class n extends i.b.c.f implements m {

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private static final byte[] f7625f = {0};

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private d f7626g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private h f7627h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private i.b.d.r.a f7628i;
    private long j = 8192;
    private int k = 12;

    /* JADX INFO: compiled from: Pbes2HmacShaWithAesKeyWrapAlgorithm.java */
    public static class a extends n {
        public a() {
            super("PBES2-HS256+A128KW", "HmacSHA256", new d.a());
        }
    }

    /* JADX INFO: compiled from: Pbes2HmacShaWithAesKeyWrapAlgorithm.java */
    public static class b extends n {
        public b() {
            super("PBES2-HS384+A192KW", "HmacSHA384", new d.b());
        }
    }

    /* JADX INFO: compiled from: Pbes2HmacShaWithAesKeyWrapAlgorithm.java */
    public static class c extends n {
        public c() {
            super("PBES2-HS512+A256KW", "HmacSHA512", new d.c());
        }
    }

    public n(String str, String str2, d dVar) {
        h(str);
        i("n/a");
        this.f7628i = new i.b.d.r.a(str2);
        j(i.b.i.g.SYMMETRIC);
        k("PBKDF2");
        this.f7626g = dVar;
        this.f7627h = new h(dVar.p(), "AES");
    }

    @Override // i.b.c.a
    public boolean c() {
        return this.f7626g.c();
    }
}
