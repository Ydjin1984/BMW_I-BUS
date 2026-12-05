package e.r;

import e.t.d.i;
import java.lang.reflect.Method;

/* JADX INFO: compiled from: PlatformImplementations.kt */
/* JADX INFO: loaded from: classes.dex */
public class a {

    /* JADX INFO: renamed from: e.r.a$a, reason: collision with other inner class name */
    /* JADX INFO: compiled from: PlatformImplementations.kt */
    private static final class C0186a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final C0186a f7265a = new C0186a();

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public static final Method f7266b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public static final Method f7267c;

        /* JADX WARN: Code duplicated, block: B:10:0x003b  */
        static {
            Method method;
            Method method2;
            boolean z;
            Method[] methods = Throwable.class.getMethods();
            i.e(methods, "throwableMethods");
            int length = methods.length;
            int i2 = 0;
            while (true) {
                method = null;
                if (i2 >= length) {
                    method2 = null;
                    break;
                }
                method2 = methods[i2];
                if (i.a(method2.getName(), "addSuppressed")) {
                    Class<?>[] parameterTypes = method2.getParameterTypes();
                    i.e(parameterTypes, "it.parameterTypes");
                    if (i.a(e.p.b.f(parameterTypes), Throwable.class)) {
                        z = true;
                    } else {
                        z = false;
                    }
                } else {
                    z = false;
                }
                if (z) {
                    break;
                } else {
                    i2++;
                }
            }
            f7266b = method2;
            for (Method method3 : methods) {
                if (i.a(method3.getName(), "getSuppressed")) {
                    method = method3;
                    break;
                }
            }
            f7267c = method;
        }

        private C0186a() {
        }
    }

    public void a(Throwable th, Throwable th2) {
        i.f(th, "cause");
        i.f(th2, "exception");
        Method method = C0186a.f7266b;
        if (method != null) {
            method.invoke(th, th2);
        }
    }
}
