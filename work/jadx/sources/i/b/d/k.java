package i.b.d;

/* JADX INFO: compiled from: EcdhKeyAgreementAlgorithm.java */
/* JADX INFO: loaded from: classes.dex */
public class k extends i.b.c.f implements m {

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    String f7621f;

    public k() {
        this.f7621f = "enc";
        h("ECDH-ES");
        i("ECDH");
        k("EC");
        j(i.b.i.g.ASYMMETRIC);
    }

    @Override // i.b.c.a
    public boolean c() {
        return new i.b.i.c().c() && i.b.c.b.a("KeyAgreement", g());
    }

    public k(String str) {
        this();
        this.f7621f = str;
    }
}
