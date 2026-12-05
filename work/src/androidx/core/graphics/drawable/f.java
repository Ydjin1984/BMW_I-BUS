package androidx.core.graphics.drawable;

import android.content.res.ColorStateList;
import android.content.res.Resources;
import android.graphics.PorterDuff;
import android.graphics.drawable.Drawable;
import android.os.Build;

/* JADX INFO: compiled from: WrappedDrawableState.java */
/* JADX INFO: loaded from: classes.dex */
final class f extends Drawable.ConstantState {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    int f1227a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    Drawable.ConstantState f1228b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    ColorStateList f1229c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    PorterDuff.Mode f1230d;

    f(f fVar) {
        this.f1229c = null;
        this.f1230d = d.f1219b;
        if (fVar != null) {
            this.f1227a = fVar.f1227a;
            this.f1228b = fVar.f1228b;
            this.f1229c = fVar.f1229c;
            this.f1230d = fVar.f1230d;
        }
    }

    boolean a() {
        return this.f1228b != null;
    }

    @Override // android.graphics.drawable.Drawable.ConstantState
    public int getChangingConfigurations() {
        int i2 = this.f1227a;
        Drawable.ConstantState constantState = this.f1228b;
        return i2 | (constantState != null ? constantState.getChangingConfigurations() : 0);
    }

    @Override // android.graphics.drawable.Drawable.ConstantState
    public Drawable newDrawable() {
        return newDrawable(null);
    }

    @Override // android.graphics.drawable.Drawable.ConstantState
    public Drawable newDrawable(Resources resources) {
        return Build.VERSION.SDK_INT >= 21 ? new e(this, resources) : new d(this, resources);
    }
}
