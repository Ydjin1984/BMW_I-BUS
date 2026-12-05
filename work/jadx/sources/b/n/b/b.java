package b.n.b;

import android.content.Context;
import java.io.FileDescriptor;
import java.io.PrintWriter;

/* JADX INFO: compiled from: Loader.java */
/* JADX INFO: loaded from: classes.dex */
public class b<D> {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    int f3379a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    InterfaceC0068b<D> f3380b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    a<D> f3381c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    Context f3382d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    boolean f3383e = false;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    boolean f3384f = false;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    boolean f3385g = true;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    boolean f3386h = false;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    boolean f3387i = false;

    /* JADX INFO: compiled from: Loader.java */
    public interface a<D> {
        void a(b<D> bVar);
    }

    /* JADX INFO: renamed from: b.n.b.b$b, reason: collision with other inner class name */
    /* JADX INFO: compiled from: Loader.java */
    public interface InterfaceC0068b<D> {
        void a(b<D> bVar, D d2);
    }

    public b(Context context) {
        this.f3382d = context.getApplicationContext();
    }

    public void a() {
        this.f3384f = true;
        k();
    }

    public boolean b() {
        return l();
    }

    public void c() {
        this.f3387i = false;
    }

    public String d(D d2) {
        StringBuilder sb = new StringBuilder(64);
        b.g.k.b.a(d2, sb);
        sb.append("}");
        return sb.toString();
    }

    public void e() {
        a<D> aVar = this.f3381c;
        if (aVar != null) {
            aVar.a(this);
        }
    }

    public void f(D d2) {
        InterfaceC0068b<D> interfaceC0068b = this.f3380b;
        if (interfaceC0068b != null) {
            interfaceC0068b.a(this, d2);
        }
    }

    @Deprecated
    public void g(String str, FileDescriptor fileDescriptor, PrintWriter printWriter, String[] strArr) {
        printWriter.print(str);
        printWriter.print("mId=");
        printWriter.print(this.f3379a);
        printWriter.print(" mListener=");
        printWriter.println(this.f3380b);
        if (this.f3383e || this.f3386h || this.f3387i) {
            printWriter.print(str);
            printWriter.print("mStarted=");
            printWriter.print(this.f3383e);
            printWriter.print(" mContentChanged=");
            printWriter.print(this.f3386h);
            printWriter.print(" mProcessingChange=");
            printWriter.println(this.f3387i);
        }
        if (this.f3384f || this.f3385g) {
            printWriter.print(str);
            printWriter.print("mAbandoned=");
            printWriter.print(this.f3384f);
            printWriter.print(" mReset=");
            printWriter.println(this.f3385g);
        }
    }

    public void h() {
        n();
    }

    public Context i() {
        return this.f3382d;
    }

    public boolean j() {
        return this.f3384f;
    }

    protected void k() {
    }

    protected boolean l() {
        throw null;
    }

    public void m() {
        if (this.f3383e) {
            h();
        } else {
            this.f3386h = true;
        }
    }

    protected void n() {
    }

    protected void o() {
    }

    protected void p() {
        throw null;
    }

    protected void q() {
        throw null;
    }

    public void r(int i2, InterfaceC0068b<D> interfaceC0068b) {
        if (this.f3380b != null) {
            throw new IllegalStateException("There is already a listener registered");
        }
        this.f3380b = interfaceC0068b;
        this.f3379a = i2;
    }

    public void s() {
        o();
        this.f3385g = true;
        this.f3383e = false;
        this.f3384f = false;
        this.f3386h = false;
        this.f3387i = false;
    }

    public void t() {
        if (this.f3387i) {
            m();
        }
    }

    public String toString() {
        StringBuilder sb = new StringBuilder(64);
        b.g.k.b.a(this, sb);
        sb.append(" id=");
        sb.append(this.f3379a);
        sb.append("}");
        return sb.toString();
    }

    public final void u() {
        this.f3383e = true;
        this.f3385g = false;
        this.f3384f = false;
        p();
    }

    public void v() {
        this.f3383e = false;
        q();
    }

    public void w(InterfaceC0068b<D> interfaceC0068b) {
        InterfaceC0068b<D> interfaceC0068b2 = this.f3380b;
        if (interfaceC0068b2 == null) {
            throw new IllegalStateException("No listener register");
        }
        if (interfaceC0068b2 != interfaceC0068b) {
            throw new IllegalArgumentException("Attempting to unregister the wrong listener");
        }
        this.f3380b = null;
    }
}
