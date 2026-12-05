package b.g.i;

import android.annotation.SuppressLint;
import android.content.Context;
import android.content.pm.PackageManager;
import android.graphics.Typeface;
import java.util.ArrayList;
import java.util.concurrent.Callable;
import java.util.concurrent.Executor;
import java.util.concurrent.ExecutorService;

/* JADX INFO: compiled from: FontRequestWorker.java */
/* JADX INFO: loaded from: classes.dex */
class f {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    static final b.d.e<String, Typeface> f3058a = new b.d.e<>(16);

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final ExecutorService f3059b = h.a("fonts-androidx", 10, 10000);

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    static final Object f3060c = new Object();

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    static final b.d.g<String, ArrayList<b.g.k.a<e>>> f3061d = new b.d.g<>();

    /* JADX INFO: compiled from: FontRequestWorker.java */
    class a implements Callable<e> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        final /* synthetic */ String f3062a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ Context f3063b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        final /* synthetic */ b.g.i.e f3064c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        final /* synthetic */ int f3065d;

        a(String str, Context context, b.g.i.e eVar, int i2) {
            this.f3062a = str;
            this.f3063b = context;
            this.f3064c = eVar;
            this.f3065d = i2;
        }

        @Override // java.util.concurrent.Callable
        /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
        public e call() {
            return f.c(this.f3062a, this.f3063b, this.f3064c, this.f3065d);
        }
    }

    /* JADX INFO: compiled from: FontRequestWorker.java */
    class b implements b.g.k.a<e> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        final /* synthetic */ b.g.i.b f3066a;

        b(b.g.i.b bVar) {
            this.f3066a = bVar;
        }

        @Override // b.g.k.a
        /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
        public void accept(e eVar) {
            if (eVar == null) {
                eVar = new e(-3);
            }
            this.f3066a.b(eVar);
        }
    }

    /* JADX INFO: compiled from: FontRequestWorker.java */
    class c implements Callable<e> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        final /* synthetic */ String f3067a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ Context f3068b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        final /* synthetic */ b.g.i.e f3069c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        final /* synthetic */ int f3070d;

        c(String str, Context context, b.g.i.e eVar, int i2) {
            this.f3067a = str;
            this.f3068b = context;
            this.f3069c = eVar;
            this.f3070d = i2;
        }

        @Override // java.util.concurrent.Callable
        /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
        public e call() {
            try {
                return f.c(this.f3067a, this.f3068b, this.f3069c, this.f3070d);
            } catch (Throwable unused) {
                return new e(-3);
            }
        }
    }

    /* JADX INFO: compiled from: FontRequestWorker.java */
    class d implements b.g.k.a<e> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        final /* synthetic */ String f3071a;

        d(String str) {
            this.f3071a = str;
        }

        @Override // b.g.k.a
        /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
        public void accept(e eVar) {
            synchronized (f.f3060c) {
                b.d.g<String, ArrayList<b.g.k.a<e>>> gVar = f.f3061d;
                ArrayList<b.g.k.a<e>> arrayList = gVar.get(this.f3071a);
                if (arrayList == null) {
                    return;
                }
                gVar.remove(this.f3071a);
                for (int i2 = 0; i2 < arrayList.size(); i2++) {
                    arrayList.get(i2).accept(eVar);
                }
            }
        }
    }

    private static String a(b.g.i.e eVar, int i2) {
        return eVar.d() + "-" + i2;
    }

    @SuppressLint({"WrongConstant"})
    private static int b(g.a aVar) {
        int i2 = 1;
        if (aVar.c() != 0) {
            return aVar.c() != 1 ? -3 : -2;
        }
        g.b[] bVarArrB = aVar.b();
        if (bVarArrB != null && bVarArrB.length != 0) {
            i2 = 0;
            for (g.b bVar : bVarArrB) {
                int iB = bVar.b();
                if (iB != 0) {
                    if (iB < 0) {
                        return -3;
                    }
                    return iB;
                }
            }
        }
        return i2;
    }

    static e c(String str, Context context, b.g.i.e eVar, int i2) {
        b.d.e<String, Typeface> eVar2 = f3058a;
        Typeface typefaceC = eVar2.c(str);
        if (typefaceC != null) {
            return new e(typefaceC);
        }
        try {
            g.a aVarD = b.g.i.d.d(context, eVar, null);
            int iB = b(aVarD);
            if (iB != 0) {
                return new e(iB);
            }
            Typeface typefaceB = b.g.e.e.b(context, null, aVarD.b(), i2);
            if (typefaceB == null) {
                return new e(-3);
            }
            eVar2.d(str, typefaceB);
            return new e(typefaceB);
        } catch (PackageManager.NameNotFoundException unused) {
            return new e(-1);
        }
    }

    static Typeface d(Context context, b.g.i.e eVar, int i2, Executor executor, b.g.i.b bVar) {
        String strA = a(eVar, i2);
        Typeface typefaceC = f3058a.c(strA);
        if (typefaceC != null) {
            bVar.b(new e(typefaceC));
            return typefaceC;
        }
        b bVar2 = new b(bVar);
        synchronized (f3060c) {
            b.d.g<String, ArrayList<b.g.k.a<e>>> gVar = f3061d;
            ArrayList<b.g.k.a<e>> arrayList = gVar.get(strA);
            if (arrayList != null) {
                arrayList.add(bVar2);
                return null;
            }
            ArrayList<b.g.k.a<e>> arrayList2 = new ArrayList<>();
            arrayList2.add(bVar2);
            gVar.put(strA, arrayList2);
            c cVar = new c(strA, context, eVar, i2);
            if (executor == null) {
                executor = f3059b;
            }
            h.b(executor, cVar, new d(strA));
            return null;
        }
    }

    static Typeface e(Context context, b.g.i.e eVar, b.g.i.b bVar, int i2, int i3) {
        String strA = a(eVar, i2);
        Typeface typefaceC = f3058a.c(strA);
        if (typefaceC != null) {
            bVar.b(new e(typefaceC));
            return typefaceC;
        }
        if (i3 == -1) {
            e eVarC = c(strA, context, eVar, i2);
            bVar.b(eVarC);
            return eVarC.f3072a;
        }
        try {
            e eVar2 = (e) h.c(f3059b, new a(strA, context, eVar, i2), i3);
            bVar.b(eVar2);
            return eVar2.f3072a;
        } catch (InterruptedException unused) {
            bVar.b(new e(-3));
            return null;
        }
    }

    /* JADX INFO: compiled from: FontRequestWorker.java */
    static final class e {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        final Typeface f3072a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final int f3073b;

        e(int i2) {
            this.f3072a = null;
            this.f3073b = i2;
        }

        @SuppressLint({"WrongConstant"})
        boolean a() {
            return this.f3073b == 0;
        }

        @SuppressLint({"WrongConstant"})
        e(Typeface typeface) {
            this.f3072a = typeface;
            this.f3073b = 0;
        }
    }
}
