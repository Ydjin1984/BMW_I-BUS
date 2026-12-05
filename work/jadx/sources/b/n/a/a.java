package b.n.a;

import android.os.Bundle;
import androidx.lifecycle.k;
import androidx.lifecycle.x;
import java.io.FileDescriptor;
import java.io.PrintWriter;

/* JADX INFO: compiled from: LoaderManager.java */
/* JADX INFO: loaded from: classes.dex */
public abstract class a {

    /* JADX INFO: renamed from: b.n.a.a$a, reason: collision with other inner class name */
    /* JADX INFO: compiled from: LoaderManager.java */
    public interface InterfaceC0065a<D> {
        void e(b.n.b.b<D> bVar, D d2);

        b.n.b.b<D> j(int i2, Bundle bundle);

        void q(b.n.b.b<D> bVar);
    }

    public static <T extends k & x> a c(T t) {
        return new b(t, t.m());
    }

    public abstract void a(int i2);

    @Deprecated
    public abstract void b(String str, FileDescriptor fileDescriptor, PrintWriter printWriter, String[] strArr);

    public abstract <D> b.n.b.b<D> d(int i2, Bundle bundle, InterfaceC0065a<D> interfaceC0065a);

    public abstract void e();
}
