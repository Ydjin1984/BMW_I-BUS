package androidx.core.content.d;

import android.annotation.SuppressLint;
import android.content.Context;
import android.content.res.ColorStateList;
import android.content.res.Configuration;
import android.content.res.Resources;
import android.graphics.Typeface;
import android.graphics.drawable.Drawable;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.util.Log;
import android.util.SparseArray;
import android.util.TypedValue;
import java.io.IOException;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.util.WeakHashMap;
import org.xmlpull.v1.XmlPullParserException;

/* JADX INFO: compiled from: ResourcesCompat.java */
/* JADX INFO: loaded from: classes.dex */
public final class j {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final ThreadLocal<TypedValue> f1186a = new ThreadLocal<>();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final WeakHashMap<e, SparseArray<d>> f1187b = new WeakHashMap<>(0);

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final Object f1188c = new Object();

    /* JADX INFO: compiled from: ResourcesCompat.java */
    static class a {
        static Drawable a(Resources resources, int i2, int i3) {
            return resources.getDrawableForDensity(i2, i3);
        }
    }

    /* JADX INFO: compiled from: ResourcesCompat.java */
    static class b {
        static Drawable a(Resources resources, int i2, Resources.Theme theme) {
            return resources.getDrawable(i2, theme);
        }

        static Drawable b(Resources resources, int i2, int i3, Resources.Theme theme) {
            return resources.getDrawableForDensity(i2, i3, theme);
        }
    }

    /* JADX INFO: compiled from: ResourcesCompat.java */
    static class c {
        static int a(Resources resources, int i2, Resources.Theme theme) {
            return resources.getColor(i2, theme);
        }

        static ColorStateList b(Resources resources, int i2, Resources.Theme theme) {
            return resources.getColorStateList(i2, theme);
        }
    }

    /* JADX INFO: compiled from: ResourcesCompat.java */
    private static class d {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        final ColorStateList f1189a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final Configuration f1190b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        final int f1191c;

        d(ColorStateList colorStateList, Configuration configuration, Resources.Theme theme) {
            this.f1189a = colorStateList;
            this.f1190b = configuration;
            this.f1191c = theme == null ? 0 : theme.hashCode();
        }
    }

    /* JADX INFO: compiled from: ResourcesCompat.java */
    private static final class e {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        final Resources f1192a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final Resources.Theme f1193b;

        e(Resources resources, Resources.Theme theme) {
            this.f1192a = resources;
            this.f1193b = theme;
        }

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (obj == null || e.class != obj.getClass()) {
                return false;
            }
            e eVar = (e) obj;
            return this.f1192a.equals(eVar.f1192a) && b.g.k.c.a(this.f1193b, eVar.f1193b);
        }

        public int hashCode() {
            return b.g.k.c.b(this.f1192a, this.f1193b);
        }
    }

    /* JADX INFO: compiled from: ResourcesCompat.java */
    public static abstract class f {
        public static Handler c(Handler handler) {
            return handler == null ? new Handler(Looper.getMainLooper()) : handler;
        }

        public final void a(final int i2, Handler handler) {
            c(handler).post(new Runnable() { // from class: androidx.core.content.d.a
                @Override // java.lang.Runnable
                public final void run() {
                    this.f1152b.e(i2);
                }
            });
        }

        public final void b(final Typeface typeface, Handler handler) {
            c(handler).post(new Runnable() { // from class: androidx.core.content.d.b
                @Override // java.lang.Runnable
                public final void run() {
                    this.f1154b.g(typeface);
                }
            });
        }

        /* JADX INFO: renamed from: h, reason: merged with bridge method [inline-methods] */
        public abstract void e(int i2);

        /* JADX INFO: renamed from: i, reason: merged with bridge method [inline-methods] */
        public abstract void g(Typeface typeface);
    }

    /* JADX INFO: compiled from: ResourcesCompat.java */
    public static final class g {

        /* JADX INFO: compiled from: ResourcesCompat.java */
        static class a {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            private static final Object f1194a = new Object();

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            private static Method f1195b;

            /* JADX INFO: renamed from: c, reason: collision with root package name */
            private static boolean f1196c;

            /* JADX WARN: Code duplicated, block: B:30:0x0027 A[EXC_TOP_SPLITTER, SYNTHETIC] */
            @SuppressLint({"BanUncheckedReflection"})
            static void a(Resources.Theme theme) {
                Method method;
                synchronized (f1194a) {
                    if (f1196c) {
                        method = f1195b;
                        if (method != null) {
                            method.invoke(theme, new Object[0]);
                        }
                    } else {
                        try {
                            Method declaredMethod = Resources.Theme.class.getDeclaredMethod("rebase", new Class[0]);
                            f1195b = declaredMethod;
                            declaredMethod.setAccessible(true);
                        } catch (NoSuchMethodException e2) {
                            Log.i("ResourcesCompat", "Failed to retrieve rebase() method", e2);
                        }
                        f1196c = true;
                        method = f1195b;
                        if (method != null) {
                            try {
                                method.invoke(theme, new Object[0]);
                            } catch (IllegalAccessException | InvocationTargetException e3) {
                                Log.i("ResourcesCompat", "Failed to invoke rebase() method via reflection", e3);
                                f1195b = null;
                            }
                        }
                    }
                    throw th;
                }
            }
        }

        /* JADX INFO: compiled from: ResourcesCompat.java */
        static class b {
            static void a(Resources.Theme theme) {
                theme.rebase();
            }
        }

        public static void a(Resources.Theme theme) {
            int i2 = Build.VERSION.SDK_INT;
            if (i2 >= 29) {
                b.a(theme);
            } else if (i2 >= 23) {
                a.a(theme);
            }
        }
    }

    private static void a(e eVar, int i2, ColorStateList colorStateList, Resources.Theme theme) {
        synchronized (f1188c) {
            WeakHashMap<e, SparseArray<d>> weakHashMap = f1187b;
            SparseArray<d> sparseArray = weakHashMap.get(eVar);
            if (sparseArray == null) {
                sparseArray = new SparseArray<>();
                weakHashMap.put(eVar, sparseArray);
            }
            sparseArray.append(i2, new d(colorStateList, eVar.f1192a.getConfiguration(), theme));
        }
    }

    private static ColorStateList b(e eVar, int i2) {
        d dVar;
        Resources.Theme theme;
        synchronized (f1188c) {
            SparseArray<d> sparseArray = f1187b.get(eVar);
            if (sparseArray != null && sparseArray.size() > 0 && (dVar = sparseArray.get(i2)) != null) {
                if (dVar.f1190b.equals(eVar.f1192a.getConfiguration()) && (((theme = eVar.f1193b) == null && dVar.f1191c == 0) || (theme != null && dVar.f1191c == theme.hashCode()))) {
                    return dVar.f1189a;
                }
                sparseArray.remove(i2);
            }
            return null;
        }
    }

    public static Typeface c(Context context, int i2) {
        if (context.isRestricted()) {
            return null;
        }
        return m(context, i2, new TypedValue(), 0, null, null, false, true);
    }

    public static ColorStateList d(Resources resources, int i2, Resources.Theme theme) {
        e eVar = new e(resources, theme);
        ColorStateList colorStateListB = b(eVar, i2);
        if (colorStateListB != null) {
            return colorStateListB;
        }
        ColorStateList colorStateListK = k(resources, i2, theme);
        if (colorStateListK == null) {
            return Build.VERSION.SDK_INT >= 23 ? c.b(resources, i2, theme) : resources.getColorStateList(i2);
        }
        a(eVar, i2, colorStateListK, theme);
        return colorStateListK;
    }

    public static Drawable e(Resources resources, int i2, Resources.Theme theme) {
        return Build.VERSION.SDK_INT >= 21 ? b.a(resources, i2, theme) : resources.getDrawable(i2);
    }

    public static Drawable f(Resources resources, int i2, int i3, Resources.Theme theme) {
        int i4 = Build.VERSION.SDK_INT;
        if (i4 >= 21) {
            return b.b(resources, i2, i3, theme);
        }
        return i4 >= 15 ? a.a(resources, i2, i3) : resources.getDrawable(i2);
    }

    public static Typeface g(Context context, int i2) {
        if (context.isRestricted()) {
            return null;
        }
        return m(context, i2, new TypedValue(), 0, null, null, false, false);
    }

    public static Typeface h(Context context, int i2, TypedValue typedValue, int i3, f fVar) {
        if (context.isRestricted()) {
            return null;
        }
        return m(context, i2, typedValue, i3, fVar, null, true, false);
    }

    public static void i(Context context, int i2, f fVar, Handler handler) {
        b.g.k.h.f(fVar);
        if (context.isRestricted()) {
            fVar.a(-4, handler);
        } else {
            m(context, i2, new TypedValue(), 0, fVar, handler, false, false);
        }
    }

    private static TypedValue j() {
        ThreadLocal<TypedValue> threadLocal = f1186a;
        TypedValue typedValue = threadLocal.get();
        if (typedValue != null) {
            return typedValue;
        }
        TypedValue typedValue2 = new TypedValue();
        threadLocal.set(typedValue2);
        return typedValue2;
    }

    private static ColorStateList k(Resources resources, int i2, Resources.Theme theme) {
        if (l(resources, i2)) {
            return null;
        }
        try {
            return androidx.core.content.d.e.a(resources, resources.getXml(i2), theme);
        } catch (Exception e2) {
            Log.w("ResourcesCompat", "Failed to inflate ColorStateList, leaving it to the framework", e2);
            return null;
        }
    }

    private static boolean l(Resources resources, int i2) {
        TypedValue typedValueJ = j();
        resources.getValue(i2, typedValueJ, true);
        int i3 = typedValueJ.type;
        return i3 >= 28 && i3 <= 31;
    }

    private static Typeface m(Context context, int i2, TypedValue typedValue, int i3, f fVar, Handler handler, boolean z, boolean z2) {
        Resources resources = context.getResources();
        resources.getValue(i2, typedValue, true);
        Typeface typefaceN = n(context, resources, typedValue, i2, i3, fVar, handler, z, z2);
        if (typefaceN != null || fVar != null || z2) {
            return typefaceN;
        }
        throw new Resources.NotFoundException("Font resource ID #0x" + Integer.toHexString(i2) + " could not be retrieved.");
    }

    /* JADX WARN: Code duplicated, block: B:37:0x00b7  */
    private static Typeface n(Context context, Resources resources, TypedValue typedValue, int i2, int i3, f fVar, Handler handler, boolean z, boolean z2) {
        CharSequence charSequence = typedValue.string;
        if (charSequence == null) {
            throw new Resources.NotFoundException("Resource \"" + resources.getResourceName(i2) + "\" (" + Integer.toHexString(i2) + ") is not a Font: " + typedValue);
        }
        String string = charSequence.toString();
        if (!string.startsWith("res/")) {
            if (fVar != null) {
                fVar.a(-3, handler);
            }
            return null;
        }
        Typeface typefaceF = b.g.e.e.f(resources, i2, string, typedValue.assetCookie, i3);
        if (typefaceF != null) {
            if (fVar != null) {
                fVar.b(typefaceF, handler);
            }
            return typefaceF;
        }
        if (z2) {
            return null;
        }
        try {
            if (!string.toLowerCase().endsWith(".xml")) {
                Typeface typefaceD = b.g.e.e.d(context, resources, i2, string, typedValue.assetCookie, i3);
                if (fVar != null) {
                    if (typefaceD != null) {
                        fVar.b(typefaceD, handler);
                    } else {
                        fVar.a(-3, handler);
                    }
                }
                return typefaceD;
            }
            androidx.core.content.d.g.b bVarB = androidx.core.content.d.g.b(resources.getXml(i2), resources);
            if (bVarB != null) {
                return b.g.e.e.c(context, bVarB, resources, i2, string, typedValue.assetCookie, i3, fVar, handler, z);
            }
            Log.e("ResourcesCompat", "Failed to find font-family tag");
            if (fVar != null) {
                fVar.a(-3, handler);
            }
            return null;
        } catch (IOException e2) {
            Log.e("ResourcesCompat", "Failed to read xml resource " + string, e2);
            if (fVar != null) {
                fVar.a(-3, handler);
            }
            return null;
        } catch (XmlPullParserException e3) {
            Log.e("ResourcesCompat", "Failed to parse xml resource " + string, e3);
            if (fVar != null) {
                fVar.a(-3, handler);
            }
            return null;
        }
    }
}
