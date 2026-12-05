package e.y;

import java.io.Serializable;
import java.util.regex.Pattern;

/* JADX INFO: compiled from: Regex.kt */
/* JADX INFO: loaded from: classes.dex */
public final class e implements Serializable {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final a f7333b = new a(null);

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final Pattern f7334c;

    /* JADX INFO: compiled from: Regex.kt */
    public static final class a {
        private a() {
        }

        public /* synthetic */ a(e.t.d.g gVar) {
            this();
        }
    }

    public e(Pattern pattern) {
        e.t.d.i.f(pattern, "nativePattern");
        this.f7334c = pattern;
    }

    public final boolean a(CharSequence charSequence) {
        e.t.d.i.f(charSequence, "input");
        return this.f7334c.matcher(charSequence).matches();
    }

    public final String c(CharSequence charSequence, String str) {
        e.t.d.i.f(charSequence, "input");
        e.t.d.i.f(str, "replacement");
        String strReplaceAll = this.f7334c.matcher(charSequence).replaceAll(str);
        e.t.d.i.e(strReplaceAll, "nativePattern.matcher(in…).replaceAll(replacement)");
        return strReplaceAll;
    }

    public String toString() {
        String string = this.f7334c.toString();
        e.t.d.i.e(string, "nativePattern.toString()");
        return string;
    }

    /* JADX WARN: Illegal instructions before constructor call */
    public e(String str) {
        e.t.d.i.f(str, "pattern");
        Pattern patternCompile = Pattern.compile(str);
        e.t.d.i.e(patternCompile, "compile(pattern)");
        this(patternCompile);
    }
}
