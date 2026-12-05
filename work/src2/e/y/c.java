package e.y;

import java.nio.charset.Charset;

/* JADX INFO: compiled from: Charsets.kt */
/* JADX INFO: loaded from: classes.dex */
public final class c {
    public static final c f7316a = new c();
    public static final Charset f7317b;
    public static final Charset f7318c;
    public static final Charset f7319d;
    public static final Charset f7320e;
    public static final Charset f7321f;
    public static final Charset f7322g;

    static {
        Charset charsetForName = Charset.forName("UTF-8");
        e.t.d.i.e(charsetForName, "forName(\"UTF-8\")");
        f7317b = charsetForName;
        Charset charsetForName2 = Charset.forName("UTF-16");
        e.t.d.i.e(charsetForName2, "forName(\"UTF-16\")");
        f7318c = charsetForName2;
        Charset charsetForName3 = Charset.forName("UTF-16BE");
        e.t.d.i.e(charsetForName3, "forName(\"UTF-16BE\")");
        f7319d = charsetForName3;
        Charset charsetForName4 = Charset.forName("UTF-16LE");
        e.t.d.i.e(charsetForName4, "forName(\"UTF-16LE\")");
        f7320e = charsetForName4;
        Charset charsetForName5 = Charset.forName("US-ASCII");
        e.t.d.i.e(charsetForName5, "forName(\"US-ASCII\")");
        f7321f = charsetForName5;
        Charset charsetForName6 = Charset.forName("ISO-8859-1");
        e.t.d.i.e(charsetForName6, "forName(\"ISO-8859-1\")");
        f7322g = charsetForName6;
    }

    private c() {
    }
}
