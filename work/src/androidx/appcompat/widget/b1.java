package androidx.appcompat.widget;

import android.content.Context;
import android.content.res.ColorStateList;
import android.content.res.TypedArray;
import android.graphics.Typeface;
import android.graphics.drawable.Drawable;
import android.util.AttributeSet;
import android.util.TypedValue;

/* JADX INFO: compiled from: TintTypedArray.java */
/* JADX INFO: loaded from: classes.dex */
public class b1 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final Context f588a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final TypedArray f589b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private TypedValue f590c;

    private b1(Context context, TypedArray typedArray) {
        this.f588a = context;
        this.f589b = typedArray;
    }

    public static b1 t(Context context, int i2, int[] iArr) {
        return new b1(context, context.obtainStyledAttributes(i2, iArr));
    }

    public static b1 u(Context context, AttributeSet attributeSet, int[] iArr) {
        return new b1(context, context.obtainStyledAttributes(attributeSet, iArr));
    }

    public static b1 v(Context context, AttributeSet attributeSet, int[] iArr, int i2, int i3) {
        return new b1(context, context.obtainStyledAttributes(attributeSet, iArr, i2, i3));
    }

    public boolean a(int i2, boolean z) {
        return this.f589b.getBoolean(i2, z);
    }

    public int b(int i2, int i3) {
        return this.f589b.getColor(i2, i3);
    }

    public ColorStateList c(int i2) {
        int resourceId;
        ColorStateList colorStateListA;
        return (!this.f589b.hasValue(i2) || (resourceId = this.f589b.getResourceId(i2, 0)) == 0 || (colorStateListA = b.a.k.a.a.a(this.f588a, resourceId)) == null) ? this.f589b.getColorStateList(i2) : colorStateListA;
    }

    public float d(int i2, float f2) {
        return this.f589b.getDimension(i2, f2);
    }

    public int e(int i2, int i3) {
        return this.f589b.getDimensionPixelOffset(i2, i3);
    }

    public int f(int i2, int i3) {
        return this.f589b.getDimensionPixelSize(i2, i3);
    }

    public Drawable g(int i2) {
        int resourceId;
        return (!this.f589b.hasValue(i2) || (resourceId = this.f589b.getResourceId(i2, 0)) == 0) ? this.f589b.getDrawable(i2) : b.a.k.a.a.b(this.f588a, resourceId);
    }

    public Drawable h(int i2) {
        int resourceId;
        if (!this.f589b.hasValue(i2) || (resourceId = this.f589b.getResourceId(i2, 0)) == 0) {
            return null;
        }
        return k.b().d(this.f588a, resourceId, true);
    }

    public float i(int i2, float f2) {
        return this.f589b.getFloat(i2, f2);
    }

    public Typeface j(int i2, int i3, androidx.core.content.d.j.f fVar) {
        int resourceId = this.f589b.getResourceId(i2, 0);
        if (resourceId == 0) {
            return null;
        }
        if (this.f590c == null) {
            this.f590c = new TypedValue();
        }
        return androidx.core.content.d.j.h(this.f588a, resourceId, this.f590c, i3, fVar);
    }

    public int k(int i2, int i3) {
        return this.f589b.getInt(i2, i3);
    }

    public int l(int i2, int i3) {
        return this.f589b.getInteger(i2, i3);
    }

    public int m(int i2, int i3) {
        return this.f589b.getLayoutDimension(i2, i3);
    }

    public int n(int i2, int i3) {
        return this.f589b.getResourceId(i2, i3);
    }

    public String o(int i2) {
        return this.f589b.getString(i2);
    }

    public CharSequence p(int i2) {
        return this.f589b.getText(i2);
    }

    public CharSequence[] q(int i2) {
        return this.f589b.getTextArray(i2);
    }

    public TypedArray r() {
        return this.f589b;
    }

    public boolean s(int i2) {
        return this.f589b.hasValue(i2);
    }

    public void w() {
        this.f589b.recycle();
    }
}
