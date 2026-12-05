package b.g.e;

import android.content.Context;
import android.content.res.Resources;
import android.graphics.Typeface;
import android.os.Build;
import android.os.CancellationSignal;
import android.os.Handler;

/* JADX INFO: compiled from: TypefaceCompat.java */
/* JADX INFO: loaded from: classes.dex */
public class e {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final k f3015a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final b.d.e<String, Typeface> f3016b;

    /* JADX INFO: compiled from: TypefaceCompat.java */
    public static class a extends b.g.i.g.c {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private androidx.core.content.d.j.f f3017a;

        public a(androidx.core.content.d.j.f fVar) {
            this.f3017a = fVar;
        }

        @Override // b.g.i.g.c
        public void a(int i2) {
            androidx.core.content.d.j.f fVar = this.f3017a;
            if (fVar != null) {
                fVar.e(i2);
            }
        }

        @Override // b.g.i.g.c
        public void b(Typeface typeface) {
            androidx.core.content.d.j.f fVar = this.f3017a;
            if (fVar != null) {
                fVar.g(typeface);
            }
        }
    }

    static {
        int i2 = Build.VERSION.SDK_INT;
        if (i2 >= 29) {
            f3015a = new j();
        } else if (i2 >= 28) {
            f3015a = new i();
        } else if (i2 >= 26) {
            f3015a = new h();
        } else if (i2 >= 24 && g.m()) {
            f3015a = new g();
        } else if (i2 >= 21) {
            f3015a = new f();
        } else {
            f3015a = new k();
        }
        f3016b = new b.d.e<>(16);
    }

    public static Typeface a(Context context, Typeface typeface, int i2) {
        Typeface typefaceG;
        if (context != null) {
            return (Build.VERSION.SDK_INT >= 21 || (typefaceG = g(context, typeface, i2)) == null) ? Typeface.create(typeface, i2) : typefaceG;
        }
        throw new IllegalArgumentException("Context cannot be null");
    }

    public static Typeface b(Context context, CancellationSignal cancellationSignal, b.g.i.g.b[] bVarArr, int i2) {
        return f3015a.c(context, cancellationSignal, bVarArr, i2);
    }

    public static Typeface c(Context context, androidx.core.content.d.g.b bVar, Resources resources, int i2, String str, int i3, int i4, androidx.core.content.d.j.f fVar, Handler handler, boolean z) {
        Typeface typefaceB;
        if (bVar instanceof androidx.core.content.d.g.e) {
            androidx.core.content.d.g.e eVar = (androidx.core.content.d.g.e) bVar;
            Typeface typefaceH = h(eVar.c());
            if (typefaceH != null) {
                if (fVar != null) {
                    fVar.b(typefaceH, handler);
                }
                return typefaceH;
            }
            typefaceB = b.g.i.g.c(context, eVar.b(), i4, !z ? fVar != null : eVar.a() != 0, z ? eVar.d() : -1, androidx.core.content.d.j.f.c(handler), new a(fVar));
        } else {
            typefaceB = f3015a.b(context, (androidx.core.content.d.g.c) bVar, resources, i4);
            if (fVar != null) {
                if (typefaceB != null) {
                    fVar.b(typefaceB, handler);
                } else {
                    fVar.a(-3, handler);
                }
            }
        }
        if (typefaceB != null) {
            f3016b.d(e(resources, i2, str, i3, i4), typefaceB);
        }
        return typefaceB;
    }

    public static Typeface d(Context context, Resources resources, int i2, String str, int i3, int i4) {
        Typeface typefaceE = f3015a.e(context, resources, i2, str, i4);
        if (typefaceE != null) {
            f3016b.d(e(resources, i2, str, i3, i4), typefaceE);
        }
        return typefaceE;
    }

    private static String e(Resources resources, int i2, String str, int i3, int i4) {
        return resources.getResourcePackageName(i2) + '-' + str + '-' + i3 + '-' + i2 + '-' + i4;
    }

    public static Typeface f(Resources resources, int i2, String str, int i3, int i4) {
        return f3016b.c(e(resources, i2, str, i3, i4));
    }

    private static Typeface g(Context context, Typeface typeface, int i2) {
        k kVar = f3015a;
        androidx.core.content.d.g.c cVarI = kVar.i(typeface);
        if (cVarI == null) {
            return null;
        }
        return kVar.b(context, cVarI, context.getResources(), i2);
    }

    private static Typeface h(String str) {
        if (str == null || str.isEmpty()) {
            return null;
        }
        Typeface typefaceCreate = Typeface.create(str, 0);
        Typeface typefaceCreate2 = Typeface.create(Typeface.DEFAULT, 0);
        if (typefaceCreate == null || typefaceCreate.equals(typefaceCreate2)) {
            return null;
        }
        return typefaceCreate;
    }
}
