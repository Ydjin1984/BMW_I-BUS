package androidx.appcompat.widget;

import android.content.Context;
import android.content.res.Resources;
import android.graphics.drawable.Drawable;
import java.lang.ref.WeakReference;

/* JADX INFO: compiled from: TintResources.java */
/* JADX INFO: loaded from: classes.dex */
class a1 extends s0 {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final WeakReference<Context> f574b;

    public a1(Context context, Resources resources) {
        super(resources);
        this.f574b = new WeakReference<>(context);
    }

    @Override // android.content.res.Resources
    public Drawable getDrawable(int i2) {
        Drawable drawableA = a(i2);
        Context context = this.f574b.get();
        if (drawableA != null && context != null) {
            r0.h().x(context, i2, drawableA);
        }
        return drawableA;
    }
}
