package i.b.d;

/* JADX INFO: compiled from: AesGcmContentEncryptionAlgorithm.java */
/* JADX INFO: loaded from: classes.dex */
public class b extends i.b.c.f implements g {

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private h f7611f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private p f7612g;

    /* JADX INFO: compiled from: AesGcmContentEncryptionAlgorithm.java */
    public static class a extends b {
        public a() {
            super("A128GCM", 128);
        }
    }

    /* JADX INFO: renamed from: i.b.d.b$b, reason: collision with other inner class name */
    /* JADX INFO: compiled from: AesGcmContentEncryptionAlgorithm.java */
    public static class C0192b extends b {
        public C0192b() {
            super("A192GCM", 192);
        }
    }

    /* JADX INFO: compiled from: AesGcmContentEncryptionAlgorithm.java */
    public static class c extends b {
        public c() {
            super("A256GCM", 256);
        }
    }

    public b(String str, int i2) {
        h(str);
        i("AES/GCM/NoPadding");
        j(i.b.i.g.SYMMETRIC);
        k("AES");
        this.f7611f = new h(i.b.j.b.c(i2), "AES");
        this.f7612g = new p(g(), 16);
    }

    @Override // i.b.c.a
    public boolean c() {
        return this.f7612g.c(this.f7603a, l().b(), 12, a());
    }

    public h l() {
        return this.f7611f;
    }
}
