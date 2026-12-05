package i.c;

import i.c.d.e;
import i.c.d.f;
import java.io.IOException;
import java.net.URL;
import java.util.Arrays;
import java.util.Enumeration;
import java.util.Iterator;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Set;
import org.slf4j.impl.StaticLoggerBinder;

/* JADX INFO: compiled from: LoggerFactory.java */
/* JADX INFO: loaded from: classes.dex */
public final class c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    static int f7679a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    static e f7680b = new e();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    static i.c.d.c f7681c = new i.c.d.c();

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final String[] f7682d = {"1.6", "1.7"};

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private static String f7683e = "org/slf4j/impl/StaticLoggerBinder.class";

    private c() {
    }

    private static final void a() {
        try {
            Set setD = d();
            l(setD);
            StaticLoggerBinder.getSingleton();
            f7679a = 3;
            k(setD);
            b();
        } catch (Exception e2) {
            c(e2);
            throw new IllegalStateException("Unexpected initialization failure", e2);
        } catch (NoClassDefFoundError e3) {
            if (!i(e3.getMessage())) {
                c(e3);
                throw e3;
            }
            f7679a = 4;
            f.a("Failed to load class \"org.slf4j.impl.StaticLoggerBinder\".");
            f.a("Defaulting to no-operation (NOP) logger implementation");
            f.a("See http://www.slf4j.org/codes.html#StaticLoggerBinder for further details.");
        } catch (NoSuchMethodError e4) {
            String message = e4.getMessage();
            if (message != null && message.indexOf("org.slf4j.impl.StaticLoggerBinder.getSingleton()") != -1) {
                f7679a = 2;
                f.a("slf4j-api 1.6.x (or later) is incompatible with this binding.");
                f.a("Your binding is version 1.5.5 or earlier.");
                f.a("Upgrade your binding to version 1.6.x.");
            }
            throw e4;
        }
    }

    private static final void b() {
        List listB = f7680b.b();
        if (listB.size() == 0) {
            return;
        }
        f.a("The following loggers will not work because they were created");
        f.a("during the default configuration phase of the underlying logging system.");
        f.a("See also http://www.slf4j.org/codes.html#substituteLogger");
        for (int i2 = 0; i2 < listB.size(); i2++) {
            f.a((String) listB.get(i2));
        }
    }

    static void c(Throwable th) {
        f7679a = 2;
        f.b("Failed to instantiate SLF4J LoggerFactory", th);
    }

    private static Set d() {
        LinkedHashSet linkedHashSet = new LinkedHashSet();
        try {
            ClassLoader classLoader = c.class.getClassLoader();
            Enumeration<URL> systemResources = classLoader == null ? ClassLoader.getSystemResources(f7683e) : classLoader.getResources(f7683e);
            while (systemResources.hasMoreElements()) {
                linkedHashSet.add(systemResources.nextElement());
            }
        } catch (IOException e2) {
            f.b("Error getting resources from path", e2);
        }
        return linkedHashSet;
    }

    public static a e() {
        if (f7679a == 0) {
            f7679a = 1;
            j();
        }
        int i2 = f7679a;
        if (i2 == 1) {
            return f7680b;
        }
        if (i2 == 2) {
            throw new IllegalStateException("org.slf4j.LoggerFactory could not be successfully initialized. See also http://www.slf4j.org/codes.html#unsuccessfulInit");
        }
        if (i2 == 3) {
            return StaticLoggerBinder.getSingleton().getLoggerFactory();
        }
        if (i2 == 4) {
            return f7681c;
        }
        throw new IllegalStateException("Unreachable code");
    }

    public static b f(Class cls) {
        return g(cls.getName());
    }

    public static b g(String str) {
        return e().a(str);
    }

    private static boolean h(Set set) {
        return set.size() > 1;
    }

    private static boolean i(String str) {
        if (str == null) {
            return false;
        }
        return (str.indexOf("org/slf4j/impl/StaticLoggerBinder") == -1 && str.indexOf("org.slf4j.impl.StaticLoggerBinder") == -1) ? false : true;
    }

    private static final void j() {
        a();
        if (f7679a == 3) {
            m();
        }
    }

    private static void k(Set set) {
        if (h(set)) {
            f.a("Actual binding is of type [" + StaticLoggerBinder.getSingleton().getLoggerFactoryClassStr() + "]");
        }
    }

    private static void l(Set set) {
        if (h(set)) {
            f.a("Class path contains multiple SLF4J bindings.");
            Iterator it = set.iterator();
            while (it.hasNext()) {
                f.a("Found binding in [" + ((URL) it.next()) + "]");
            }
            f.a("See http://www.slf4j.org/codes.html#multiple_bindings for an explanation.");
        }
    }

    private static final void m() {
        String[] strArr;
        try {
            String str = StaticLoggerBinder.REQUESTED_API_VERSION;
            int i2 = 0;
            boolean z = false;
            while (true) {
                strArr = f7682d;
                if (i2 >= strArr.length) {
                    break;
                }
                if (str.startsWith(strArr[i2])) {
                    z = true;
                }
                i2++;
            }
            if (z) {
                return;
            }
            f.a("The requested version " + str + " by your slf4j binding is not compatible with " + Arrays.asList(strArr).toString());
            f.a("See http://www.slf4j.org/codes.html#version_mismatch for further details.");
        } catch (NoSuchFieldError unused) {
        } catch (Throwable th) {
            f.b("Unexpected problem occured during version sanity check", th);
        }
    }
}
