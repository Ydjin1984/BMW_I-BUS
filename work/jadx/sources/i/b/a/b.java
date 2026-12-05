package i.b.a;

import i.b.j.j;

/* JADX INFO: compiled from: Base64Url.java */
/* JADX INFO: loaded from: classes.dex */
public class b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private i.b.a.c.a.a.a.a.a f7547a = new i.b.a.c.a.a.a.a.a(-1, null, true);

    public byte[] a(String str) {
        return this.f7547a.d(str);
    }

    public String b(String str, String str2) {
        return j.e(a(str), str2);
    }

    public String c(String str) {
        return b(str, "UTF-8");
    }

    public String d(String str, String str2) {
        return e(j.b(str, str2));
    }

    public String e(byte[] bArr) {
        return this.f7547a.h(bArr);
    }

    public String f(String str) {
        return d(str, "UTF-8");
    }
}
