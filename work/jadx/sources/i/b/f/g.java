package i.b.f;

import java.security.PrivateKey;
import java.security.PublicKey;
import java.security.interfaces.RSAPrivateKey;
import java.security.interfaces.RSAPublicKey;
import java.security.spec.MGF1ParameterSpec;
import java.security.spec.PSSParameterSpec;

/* JADX INFO: compiled from: RsaUsingShaAlgorithm.java */
/* JADX INFO: loaded from: classes.dex */
public class g extends i.b.f.a implements i.b.f.e {

    /* JADX INFO: compiled from: RsaUsingShaAlgorithm.java */
    public static class a extends g {
        public a() {
            super("PS256", "SHA256withRSAandMGF1");
            MGF1ParameterSpec mGF1ParameterSpec = MGF1ParameterSpec.SHA256;
            q(new PSSParameterSpec(mGF1ParameterSpec.getDigestAlgorithm(), "MGF1", mGF1ParameterSpec, 32, 1));
        }
    }

    /* JADX INFO: compiled from: RsaUsingShaAlgorithm.java */
    public static class b extends g {
        public b() {
            super("PS384", "SHA384withRSAandMGF1");
            MGF1ParameterSpec mGF1ParameterSpec = MGF1ParameterSpec.SHA384;
            q(new PSSParameterSpec(mGF1ParameterSpec.getDigestAlgorithm(), "MGF1", mGF1ParameterSpec, 48, 1));
        }
    }

    /* JADX INFO: compiled from: RsaUsingShaAlgorithm.java */
    public static class c extends g {
        public c() {
            super("PS512", "SHA512withRSAandMGF1");
            MGF1ParameterSpec mGF1ParameterSpec = MGF1ParameterSpec.SHA512;
            q(new PSSParameterSpec(mGF1ParameterSpec.getDigestAlgorithm(), "MGF1", mGF1ParameterSpec, 64, 1));
        }
    }

    /* JADX INFO: compiled from: RsaUsingShaAlgorithm.java */
    public static class d extends g {
        public d() {
            super("RS256", "SHA256withRSA");
        }
    }

    /* JADX INFO: compiled from: RsaUsingShaAlgorithm.java */
    public static class e extends g {
        public e() {
            super("RS384", "SHA384withRSA");
        }
    }

    /* JADX INFO: compiled from: RsaUsingShaAlgorithm.java */
    public static class f extends g {
        public f() {
            super("RS512", "SHA512withRSA");
        }
    }

    public g(String str, String str2) {
        super(str, str2, "RSA");
    }

    @Override // i.b.f.a
    public void r(PrivateKey privateKey) throws i.b.j.g {
        i.b.h.d.a((RSAPrivateKey) privateKey);
    }

    @Override // i.b.f.a
    public void s(PublicKey publicKey) throws i.b.j.g {
        i.b.h.d.a((RSAPublicKey) publicKey);
    }
}
