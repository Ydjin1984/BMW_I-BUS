package i.b.d;

import java.security.spec.MGF1ParameterSpec;
import javax.crypto.spec.OAEPParameterSpec;
import javax.crypto.spec.PSource;

/* JADX INFO: compiled from: RsaKeyManagementAlgorithm.java */
/* JADX INFO: loaded from: classes.dex */
public class o extends q implements m {

    /* JADX INFO: compiled from: RsaKeyManagementAlgorithm.java */
    public static class a extends o implements m {
        public a() {
            super("RSA/ECB/PKCS1Padding", "RSA1_5");
        }
    }

    /* JADX INFO: compiled from: RsaKeyManagementAlgorithm.java */
    public static class b extends o implements m {
        public b() {
            super("RSA/ECB/OAEPWithSHA-256AndMGF1Padding", "RSA-OAEP-256");
            o(new OAEPParameterSpec("SHA-256", "MGF1", MGF1ParameterSpec.SHA256, PSource.PSpecified.DEFAULT));
        }

        @Override // i.b.d.o, i.b.c.a
        public boolean c() {
            try {
                return n(i.b.e.b.a.a("{\"kty\":\"RSA\",\"n\":\"sXchDaQebHnPiGvyDOAT4saGEUetSyo9MKLOoWFsueri23bOdgWp4Dy1WlUzewbgBHod5pcM9H95GQRV3JDXboIRROSBigeC5yjU1hGzHHyXss8UDprecbAYxknTcQkhslANGRUZmdTOQ5qTRsLAt6BTYuyvVRdhS8exSZEy_c4gs_7svlJJQ4H9_NxsiIoLwAEk7-Q3UXERGYw_75IDrGA84-lA_-Ct4eTlXHBIY2EaV7t7LjJaynVJCpkv4LKjTTAumiGUIuQhrNhZLuF_RJLqHpM2kgWFLU7-VTdL1VbC2tejvcI2BlMkEpk1BzBZI0KQB0GaDWFLN-aEAw3vRw\",\"e\":\"AQAB\"}").c(), new h(16, "AES"), null, null) != null;
            } catch (i.b.j.h e2) {
                this.f7633f.d(a() + " is not available due to " + i.b.j.d.a(e2));
                return false;
            }
        }
    }

    /* JADX INFO: compiled from: RsaKeyManagementAlgorithm.java */
    public static class c extends o implements m {
        public c() {
            super("RSA/ECB/OAEPWithSHA-1AndMGF1Padding", "RSA-OAEP");
        }
    }

    public o(String str, String str2) {
        super(str, str2);
        k("RSA");
        j(i.b.i.g.ASYMMETRIC);
    }

    @Override // i.b.c.a
    public boolean c() {
        try {
            return f.a(g()) != null;
        } catch (i.b.j.h unused) {
            return false;
        }
    }
}
