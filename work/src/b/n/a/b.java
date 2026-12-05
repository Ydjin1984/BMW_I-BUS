package b.n.a;

import android.os.Bundle;
import android.os.Looper;
import android.util.Log;
import androidx.lifecycle.k;
import androidx.lifecycle.p;
import androidx.lifecycle.q;
import androidx.lifecycle.u;
import androidx.lifecycle.v;
import androidx.lifecycle.w;
import b.d.h;
import java.io.FileDescriptor;
import java.io.PrintWriter;
import java.lang.reflect.Modifier;

/* JADX INFO: compiled from: LoaderManagerImpl.java */
/* JADX INFO: loaded from: classes.dex */
class b extends b.n.a.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    static boolean f3370a = false;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final k f3371b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final c f3372c;

    /* JADX INFO: compiled from: LoaderManagerImpl.java */
    public static class a<D> extends p<D> implements b.n.b.b.InterfaceC0068b<D> {
        private final int l;
        private final Bundle m;
        private final b.n.b.b<D> n;
        private k o;
        private C0066b<D> p;
        private b.n.b.b<D> q;

        a(int i2, Bundle bundle, b.n.b.b<D> bVar, b.n.b.b<D> bVar2) {
            this.l = i2;
            this.m = bundle;
            this.n = bVar;
            this.q = bVar2;
            bVar.r(i2, this);
        }

        @Override // b.n.b.b.InterfaceC0068b
        public void a(b.n.b.b<D> bVar, D d2) {
            if (b.f3370a) {
                Log.v("LoaderManager", "onLoadComplete: " + this);
            }
            if (Looper.myLooper() == Looper.getMainLooper()) {
                n(d2);
                return;
            }
            if (b.f3370a) {
                Log.w("LoaderManager", "onLoadComplete was incorrectly called on a background thread");
            }
            l(d2);
        }

        @Override // androidx.lifecycle.LiveData
        protected void j() {
            if (b.f3370a) {
                Log.v("LoaderManager", "  Starting: " + this);
            }
            this.n.u();
        }

        @Override // androidx.lifecycle.LiveData
        protected void k() {
            if (b.f3370a) {
                Log.v("LoaderManager", "  Stopping: " + this);
            }
            this.n.v();
        }

        /* JADX WARN: Multi-variable type inference failed */
        @Override // androidx.lifecycle.LiveData
        public void m(q<? super D> qVar) {
            super.m(qVar);
            this.o = null;
            this.p = null;
        }

        @Override // androidx.lifecycle.p, androidx.lifecycle.LiveData
        public void n(D d2) {
            super.n(d2);
            b.n.b.b<D> bVar = this.q;
            if (bVar != null) {
                bVar.s();
                this.q = null;
            }
        }

        b.n.b.b<D> o(boolean z) {
            if (b.f3370a) {
                Log.v("LoaderManager", "  Destroying: " + this);
            }
            this.n.b();
            this.n.a();
            C0066b<D> c0066b = this.p;
            if (c0066b != null) {
                m(c0066b);
                if (z) {
                    c0066b.d();
                }
            }
            this.n.w(this);
            if ((c0066b == null || c0066b.c()) && !z) {
                return this.n;
            }
            this.n.s();
            return this.q;
        }

        public void p(String str, FileDescriptor fileDescriptor, PrintWriter printWriter, String[] strArr) {
            printWriter.print(str);
            printWriter.print("mId=");
            printWriter.print(this.l);
            printWriter.print(" mArgs=");
            printWriter.println(this.m);
            printWriter.print(str);
            printWriter.print("mLoader=");
            printWriter.println(this.n);
            this.n.g(str + "  ", fileDescriptor, printWriter, strArr);
            if (this.p != null) {
                printWriter.print(str);
                printWriter.print("mCallbacks=");
                printWriter.println(this.p);
                this.p.b(str + "  ", printWriter);
            }
            printWriter.print(str);
            printWriter.print("mData=");
            printWriter.println(q().d(f()));
            printWriter.print(str);
            printWriter.print("mStarted=");
            printWriter.println(g());
        }

        b.n.b.b<D> q() {
            return this.n;
        }

        void r() {
            k kVar = this.o;
            C0066b<D> c0066b = this.p;
            if (kVar == null || c0066b == null) {
                return;
            }
            super.m(c0066b);
            h(kVar, c0066b);
        }

        b.n.b.b<D> s(k kVar, b.n.a.a.InterfaceC0065a<D> interfaceC0065a) {
            C0066b<D> c0066b = new C0066b<>(this.n, interfaceC0065a);
            h(kVar, c0066b);
            C0066b<D> c0066b2 = this.p;
            if (c0066b2 != null) {
                m(c0066b2);
            }
            this.o = kVar;
            this.p = c0066b;
            return this.n;
        }

        public String toString() {
            StringBuilder sb = new StringBuilder(64);
            sb.append("LoaderInfo{");
            sb.append(Integer.toHexString(System.identityHashCode(this)));
            sb.append(" #");
            sb.append(this.l);
            sb.append(" : ");
            b.g.k.b.a(this.n, sb);
            sb.append("}}");
            return sb.toString();
        }
    }

    /* JADX INFO: renamed from: b.n.a.b$b, reason: collision with other inner class name */
    /* JADX INFO: compiled from: LoaderManagerImpl.java */
    static class C0066b<D> implements q<D> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private final b.n.b.b<D> f3373a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private final b.n.a.a.InterfaceC0065a<D> f3374b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private boolean f3375c = false;

        C0066b(b.n.b.b<D> bVar, b.n.a.a.InterfaceC0065a<D> interfaceC0065a) {
            this.f3373a = bVar;
            this.f3374b = interfaceC0065a;
        }

        @Override // androidx.lifecycle.q
        public void a(D d2) {
            if (b.f3370a) {
                Log.v("LoaderManager", "  onLoadFinished in " + this.f3373a + ": " + this.f3373a.d(d2));
            }
            this.f3374b.e(this.f3373a, d2);
            this.f3375c = true;
        }

        public void b(String str, PrintWriter printWriter) {
            printWriter.print(str);
            printWriter.print("mDeliveredData=");
            printWriter.println(this.f3375c);
        }

        boolean c() {
            return this.f3375c;
        }

        void d() {
            if (this.f3375c) {
                if (b.f3370a) {
                    Log.v("LoaderManager", "  Resetting: " + this.f3373a);
                }
                this.f3374b.q(this.f3373a);
            }
        }

        public String toString() {
            return this.f3374b.toString();
        }
    }

    /* JADX INFO: compiled from: LoaderManagerImpl.java */
    static class c extends u {

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private static final v.a f3376c = new a();

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        private h<a> f3377d = new h<>();

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        private boolean f3378e = false;

        /* JADX INFO: compiled from: LoaderManagerImpl.java */
        static class a implements v.a {
            a() {
            }

            @Override // androidx.lifecycle.v.a
            public <T extends u> T a(Class<T> cls) {
                return new c();
            }
        }

        c() {
        }

        static c g(w wVar) {
            return (c) new v(wVar, f3376c).a(c.class);
        }

        @Override // androidx.lifecycle.u
        protected void d() {
            super.d();
            int iL = this.f3377d.l();
            for (int i2 = 0; i2 < iL; i2++) {
                this.f3377d.m(i2).o(true);
            }
            this.f3377d.b();
        }

        public void e(String str, FileDescriptor fileDescriptor, PrintWriter printWriter, String[] strArr) {
            if (this.f3377d.l() > 0) {
                printWriter.print(str);
                printWriter.println("Loaders:");
                String str2 = str + "    ";
                for (int i2 = 0; i2 < this.f3377d.l(); i2++) {
                    a aVarM = this.f3377d.m(i2);
                    printWriter.print(str);
                    printWriter.print("  #");
                    printWriter.print(this.f3377d.h(i2));
                    printWriter.print(": ");
                    printWriter.println(aVarM.toString());
                    aVarM.p(str2, fileDescriptor, printWriter, strArr);
                }
            }
        }

        void f() {
            this.f3378e = false;
        }

        <D> a<D> h(int i2) {
            return this.f3377d.e(i2);
        }

        boolean i() {
            return this.f3378e;
        }

        void j() {
            int iL = this.f3377d.l();
            for (int i2 = 0; i2 < iL; i2++) {
                this.f3377d.m(i2).r();
            }
        }

        void k(int i2, a aVar) {
            this.f3377d.i(i2, aVar);
        }

        void l(int i2) {
            this.f3377d.j(i2);
        }

        void m() {
            this.f3378e = true;
        }
    }

    b(k kVar, w wVar) {
        this.f3371b = kVar;
        this.f3372c = c.g(wVar);
    }

    private <D> b.n.b.b<D> f(int i2, Bundle bundle, b.n.a.a.InterfaceC0065a<D> interfaceC0065a, b.n.b.b<D> bVar) {
        try {
            this.f3372c.m();
            b.n.b.b<D> bVarJ = interfaceC0065a.j(i2, bundle);
            if (bVarJ == null) {
                throw new IllegalArgumentException("Object returned from onCreateLoader must not be null");
            }
            if (bVarJ.getClass().isMemberClass() && !Modifier.isStatic(bVarJ.getClass().getModifiers())) {
                throw new IllegalArgumentException("Object returned from onCreateLoader must not be a non-static inner member class: " + bVarJ);
            }
            a aVar = new a(i2, bundle, bVarJ, bVar);
            if (f3370a) {
                Log.v("LoaderManager", "  Created new loader " + aVar);
            }
            this.f3372c.k(i2, aVar);
            this.f3372c.f();
            return aVar.s(this.f3371b, interfaceC0065a);
        } catch (Throwable th) {
            this.f3372c.f();
            throw th;
        }
    }

    @Override // b.n.a.a
    public void a(int i2) {
        if (this.f3372c.i()) {
            throw new IllegalStateException("Called while creating a loader");
        }
        if (Looper.getMainLooper() != Looper.myLooper()) {
            throw new IllegalStateException("destroyLoader must be called on the main thread");
        }
        if (f3370a) {
            Log.v("LoaderManager", "destroyLoader in " + this + " of " + i2);
        }
        a aVarH = this.f3372c.h(i2);
        if (aVarH != null) {
            aVarH.o(true);
            this.f3372c.l(i2);
        }
    }

    @Override // b.n.a.a
    @Deprecated
    public void b(String str, FileDescriptor fileDescriptor, PrintWriter printWriter, String[] strArr) {
        this.f3372c.e(str, fileDescriptor, printWriter, strArr);
    }

    @Override // b.n.a.a
    public <D> b.n.b.b<D> d(int i2, Bundle bundle, b.n.a.a.InterfaceC0065a<D> interfaceC0065a) {
        if (this.f3372c.i()) {
            throw new IllegalStateException("Called while creating a loader");
        }
        if (Looper.getMainLooper() != Looper.myLooper()) {
            throw new IllegalStateException("initLoader must be called on the main thread");
        }
        a<D> aVarH = this.f3372c.h(i2);
        if (f3370a) {
            Log.v("LoaderManager", "initLoader in " + this + ": args=" + bundle);
        }
        if (aVarH == null) {
            return f(i2, bundle, interfaceC0065a, null);
        }
        if (f3370a) {
            Log.v("LoaderManager", "  Re-using existing loader " + aVarH);
        }
        return aVarH.s(this.f3371b, interfaceC0065a);
    }

    @Override // b.n.a.a
    public void e() {
        this.f3372c.j();
    }

    public String toString() {
        StringBuilder sb = new StringBuilder(128);
        sb.append("LoaderManager{");
        sb.append(Integer.toHexString(System.identityHashCode(this)));
        sb.append(" in ");
        b.g.k.b.a(this.f3371b, sb);
        sb.append("}}");
        return sb.toString();
    }
}
