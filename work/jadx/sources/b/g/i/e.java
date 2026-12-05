package b.g.i;

import android.util.Base64;
import java.util.List;

/* JADX INFO: compiled from: FontRequest.java */
/* JADX INFO: loaded from: classes.dex */
public final class e {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final String f3052a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final String f3053b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final String f3054c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private final List<List<byte[]>> f3055d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private final int f3056e = 0;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private final String f3057f;

    public e(String str, String str2, String str3, List<List<byte[]>> list) {
        this.f3052a = (String) b.g.k.h.f(str);
        this.f3053b = (String) b.g.k.h.f(str2);
        this.f3054c = (String) b.g.k.h.f(str3);
        this.f3055d = (List) b.g.k.h.f(list);
        this.f3057f = a(str, str2, str3);
    }

    private String a(String str, String str2, String str3) {
        return str + "-" + str2 + "-" + str3;
    }

    public List<List<byte[]>> b() {
        return this.f3055d;
    }

    public int c() {
        return this.f3056e;
    }

    String d() {
        return this.f3057f;
    }

    public String e() {
        return this.f3052a;
    }

    public String f() {
        return this.f3053b;
    }

    public String g() {
        return this.f3054c;
    }

    public String toString() {
        StringBuilder sb = new StringBuilder();
        sb.append("FontRequest {mProviderAuthority: " + this.f3052a + ", mProviderPackage: " + this.f3053b + ", mQuery: " + this.f3054c + ", mCertificates:");
        for (int i2 = 0; i2 < this.f3055d.size(); i2++) {
            sb.append(" [");
            List<byte[]> list = this.f3055d.get(i2);
            for (int i3 = 0; i3 < list.size(); i3++) {
                sb.append(" \"");
                sb.append(Base64.encodeToString(list.get(i3), 0));
                sb.append("\"");
            }
            sb.append(" ]");
        }
        sb.append("}");
        sb.append("mCertificatesArray: " + this.f3056e);
        return sb.toString();
    }
}
