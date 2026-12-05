package org.acra.i;

import android.util.Base64;
import e.o;
import java.io.ByteArrayInputStream;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.IOException;
import java.io.ObjectInputStream;
import java.io.ObjectOutputStream;
import java.io.Serializable;

/* JADX INFO: compiled from: IOUtils.kt */
/* JADX INFO: loaded from: classes.dex */
public final class d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final d f7890a = new d();

    private d() {
    }

    public static final void a(File file) {
        e.t.d.i.f(file, "file");
        if (file.delete()) {
            return;
        }
        org.acra.a.f7689d.f(org.acra.a.f7688c, "Could not delete file: " + file);
    }

    public final <T extends Serializable> T b(Class<T> cls, String str) {
        e.t.d.i.f(cls, "clazz");
        if (str != null) {
            try {
                ObjectInputStream objectInputStream = new ObjectInputStream(new ByteArrayInputStream(Base64.decode(str, 0)));
                try {
                    Object object = objectInputStream.readObject();
                    if (cls.isInstance(object)) {
                        T tCast = cls.cast(object);
                        e.s.b.a(objectInputStream, null);
                        return tCast;
                    }
                    o oVar = o.f7256a;
                    e.s.b.a(objectInputStream, null);
                } catch (Throwable th) {
                    try {
                        throw th;
                    } catch (Throwable th2) {
                        e.s.b.a(objectInputStream, th);
                        throw th2;
                    }
                }
            } catch (IOException e2) {
                e2.printStackTrace();
            } catch (ClassNotFoundException e3) {
                e3.printStackTrace();
            }
        }
        return null;
    }

    public final String c(Serializable serializable) {
        e.t.d.i.f(serializable, "serializable");
        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
        try {
            ObjectOutputStream objectOutputStream = new ObjectOutputStream(byteArrayOutputStream);
            try {
                objectOutputStream.writeObject(serializable);
                String strEncodeToString = Base64.encodeToString(byteArrayOutputStream.toByteArray(), 0);
                e.s.b.a(objectOutputStream, null);
                return strEncodeToString;
            } catch (Throwable th) {
                try {
                    throw th;
                } catch (Throwable th2) {
                    e.s.b.a(objectOutputStream, th);
                    throw th2;
                }
            }
        } catch (IOException e2) {
            e2.printStackTrace();
            return null;
        }
    }
}
