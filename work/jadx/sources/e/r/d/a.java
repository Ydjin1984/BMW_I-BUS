package e.r.d;

import e.t.d.i;

/* JADX INFO: compiled from: JDK7PlatformImplementations.kt */
/* JADX INFO: loaded from: classes.dex */
public class a extends e.r.a {

    /* JADX INFO: renamed from: e.r.d.a$a, reason: collision with other inner class name */
    /* JADX INFO: compiled from: JDK7PlatformImplementations.kt */
    private static final class C0187a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final C0187a f7269a = new C0187a();

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public static final Integer f7270b;

        static {
            Integer num;
            Integer num2 = null;
            try {
                Object obj = Class.forName("android.os.Build$VERSION").getField("SDK_INT").get(null);
                num = obj instanceof Integer ? (Integer) obj : null;
            } catch (Throwable unused) {
            }
            if (num != null) {
                if (num.intValue() > 0) {
                    num2 = num;
                }
            }
            f7270b = num2;
        }

        private C0187a() {
        }
    }

    private final boolean b(int i2) {
        Integer num = C0187a.f7270b;
        return num == null || num.intValue() >= i2;
    }

    @Override // e.r.a
    public void a(Throwable th, Throwable th2) {
        i.f(th, "cause");
        i.f(th2, "exception");
        if (b(19)) {
            th.addSuppressed(th2);
        } else {
            super.a(th, th2);
        }
    }
}
