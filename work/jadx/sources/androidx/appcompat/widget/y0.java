package androidx.appcompat.widget;

import android.content.Context;
import android.content.ContextWrapper;
import android.content.res.AssetManager;
import android.content.res.Resources;
import android.os.Build;
import java.lang.ref.WeakReference;
import java.util.ArrayList;

/* JADX INFO: compiled from: TintContextWrapper.java */
/* JADX INFO: loaded from: classes.dex */
public class y0 extends ContextWrapper {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final Object f850a = new Object();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static ArrayList<WeakReference<y0>> f851b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final Resources f852c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private final Resources.Theme f853d;

    private y0(Context context) {
        super(context);
        if (!g1.c()) {
            this.f852c = new a1(this, context.getResources());
            this.f853d = null;
            return;
        }
        g1 g1Var = new g1(this, context.getResources());
        this.f852c = g1Var;
        Resources.Theme themeNewTheme = g1Var.newTheme();
        this.f853d = themeNewTheme;
        themeNewTheme.setTo(context.getTheme());
    }

    private static boolean a(Context context) {
        if ((context instanceof y0) || (context.getResources() instanceof a1) || (context.getResources() instanceof g1)) {
            return false;
        }
        return Build.VERSION.SDK_INT < 21 || g1.c();
    }

    public static Context b(Context context) {
        if (!a(context)) {
            return context;
        }
        synchronized (f850a) {
            ArrayList<WeakReference<y0>> arrayList = f851b;
            if (arrayList == null) {
                f851b = new ArrayList<>();
            } else {
                for (int size = arrayList.size() - 1; size >= 0; size--) {
                    WeakReference<y0> weakReference = f851b.get(size);
                    if (weakReference == null || weakReference.get() == null) {
                        f851b.remove(size);
                    }
                }
                for (int size2 = f851b.size() - 1; size2 >= 0; size2--) {
                    WeakReference<y0> weakReference2 = f851b.get(size2);
                    y0 y0Var = weakReference2 != null ? weakReference2.get() : null;
                    if (y0Var != null && y0Var.getBaseContext() == context) {
                        return y0Var;
                    }
                }
            }
            y0 y0Var2 = new y0(context);
            f851b.add(new WeakReference<>(y0Var2));
            return y0Var2;
        }
    }

    @Override // android.content.ContextWrapper, android.content.Context
    public AssetManager getAssets() {
        return this.f852c.getAssets();
    }

    @Override // android.content.ContextWrapper, android.content.Context
    public Resources getResources() {
        return this.f852c;
    }

    @Override // android.content.ContextWrapper, android.content.Context
    public Resources.Theme getTheme() {
        Resources.Theme theme = this.f853d;
        return theme == null ? super.getTheme() : theme;
    }

    @Override // android.content.ContextWrapper, android.content.Context
    public void setTheme(int i2) {
        Resources.Theme theme = this.f853d;
        if (theme == null) {
            super.setTheme(i2);
        } else {
            theme.applyStyle(i2, true);
        }
    }
}
