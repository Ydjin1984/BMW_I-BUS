package org.acra.i;

import java.lang.reflect.InvocationHandler;
import java.lang.reflect.Method;
import java.lang.reflect.Proxy;
import org.acra.ErrorReporter;

/* JADX INFO: compiled from: StubCreator.kt */
/* JADX INFO: loaded from: classes.dex */
public final class j {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final j f7902a = new j();

    private j() {
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Object b(Object obj, Method method, Object[] objArr) {
        String str = org.acra.a.g() ? "in SenderService process" : "before ACRA#init (if you did call #init, check if your configuration is valid)";
        org.acra.a.f7689d.f(org.acra.a.f7688c, "ErrorReporter#" + method.getName() + " called " + str + ". THIS CALL WILL BE IGNORED!");
        return null;
    }

    public static final <T> T c(Class<T> cls, InvocationHandler invocationHandler) {
        e.t.d.i.f(cls, "interfaceClass");
        e.t.d.i.f(invocationHandler, "handler");
        return (T) Proxy.newProxyInstance(j.class.getClassLoader(), new Class[]{cls}, invocationHandler);
    }

    public final ErrorReporter a() {
        return (ErrorReporter) c(ErrorReporter.class, new InvocationHandler() { // from class: org.acra.i.b
            @Override // java.lang.reflect.InvocationHandler
            public final Object invoke(Object obj, Method method, Object[] objArr) {
                return j.b(obj, method, objArr);
            }
        });
    }
}
