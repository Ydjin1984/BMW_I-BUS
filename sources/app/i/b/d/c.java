package i.b.d;

/* JADX INFO: compiled from: AesGcmKeyEncryptionAlgorithm.java */
/* JADX INFO: loaded from: classes.dex */
public class c extends i.b.c.f implements m {
    private p f7613f;
    private int f7614g;

    /* JADX INFO: compiled from: AesGcmKeyEncryptionAlgorithm.java */
    public static class a extends c {
        public a() {
            super("A128GCMKW", i.b.j.b.c(128));
        }
    }

    /* JADX INFO: compiled from: AesGcmKeyEncryptionAlgorithm.java */
    public static class b extends c {
        public b() {
            super("A192GCMKW", i.b.j.b.c(192));
        }
    }
    /* JADX INFO: compiled from: AesGcmKeyEncryptionAlgorithm.java */
    public static class C0193c extends c {
        public C0193c() {
            super("A256GCMKW", i.b.j.b.c(256));
        }
    }

    public c(String str, int i2) {
        h(str);
        i("AES/GCM/NoPadding");
        j(i.b.i.g.SYMMETRIC);
        k("oct");
        this.f7613f = new p(g(), 16);
        this.f7614g = i2;
    }

    @Override // i.b.c.a
    public boolean c() {
        return this.f7613f.c(this.f7603a, this.f7614g, 12, a());
    }
}
