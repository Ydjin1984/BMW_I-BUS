package com.e39.ak.e39ibus.app.f3;

import android.os.Bundle;
import android.os.Handler;
import android.os.IBinder;
import android.os.Message;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;

/* JADX INFO: compiled from: CarManager.java */
/* JADX INFO: loaded from: classes.dex */
public class b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private com.e39.ak.e39ibus.app.f3.a f5112a = new a();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private d f5113b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private Handler f5114c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private String f5115d;

    /* JADX INFO: compiled from: CarManager.java */
    class a extends com.e39.ak.e39ibus.app.f3.a {
        a() {
        }

        @Override // com.e39.ak.e39ibus.app.f3.c
        public void t(String str, Bundle bundle) {
            if (b.this.f5115d.contains(str)) {
                try {
                    Message messageObtain = Message.obtain(b.this.f5114c, -1);
                    messageObtain.obj = str;
                    messageObtain.setData(bundle);
                    b.this.f5114c.sendMessage(messageObtain);
                } catch (Exception unused) {
                }
            }
        }
    }

    public b() {
        if (this.f5113b == null) {
            this.f5113b = d.a.w(e());
        }
    }

    private static IBinder e() {
        try {
            Class<?> cls = Class.forName("android.os.ServiceManager");
            Method method = cls.getMethod("getService", String.class);
            if (method != null) {
                return (IBinder) method.invoke(cls, "carservice");
            }
            return null;
        } catch (ClassNotFoundException | IllegalAccessException | NoSuchMethodException | InvocationTargetException e2) {
            e2.printStackTrace();
            return null;
        }
    }

    public void c(Handler handler, String str) {
        if (this.f5114c != null || handler == null || str == null) {
            return;
        }
        this.f5114c = handler;
        this.f5115d = str;
        try {
            this.f5113b.k(this.f5112a);
        } catch (Exception unused) {
        }
    }

    public boolean d(String str) {
        try {
            return this.f5113b.e(str);
        } catch (Exception unused) {
            return false;
        }
    }

    public String f(String str) {
        try {
            return this.f5113b.m(str);
        } catch (Exception unused) {
            return null;
        }
    }

    public String g(String str) {
        try {
            return this.f5113b.o(str);
        } catch (Exception unused) {
            return null;
        }
    }

    public void h(String str) {
        try {
            this.f5113b.g(str);
        } catch (Exception unused) {
        }
    }
}
