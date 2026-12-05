package c.b.a.b.q;

import android.R;
import android.content.Context;
import android.content.res.ColorStateList;
import android.content.res.TypedArray;
import android.util.AttributeSet;
import androidx.appcompat.widget.AppCompatCheckBox;
import androidx.core.widget.d;
import c.b.a.b.b;
import c.b.a.b.k;
import c.b.a.b.l;
import c.b.a.b.z.c;
import com.google.android.material.internal.p;

/* JADX INFO: compiled from: MaterialCheckBox.java */
/* JADX INFO: loaded from: classes.dex */
public class a extends AppCompatCheckBox {

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private static final int f4138f = k.s;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private static final int[][] f4139g = {new int[]{R.attr.state_enabled, R.attr.state_checked}, new int[]{R.attr.state_enabled, -16842912}, new int[]{-16842910, R.attr.state_checked}, new int[]{-16842910, -16842912}};

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private ColorStateList f4140h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private boolean f4141i;

    public a(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, b.f3921e);
    }

    private ColorStateList getMaterialThemeColorsTintList() {
        if (this.f4140h == null) {
            int[][] iArr = f4139g;
            int[] iArr2 = new int[iArr.length];
            int iC = c.b.a.b.s.a.c(this, b.f3924h);
            int iC2 = c.b.a.b.s.a.c(this, b.m);
            int iC3 = c.b.a.b.s.a.c(this, b.j);
            iArr2[0] = c.b.a.b.s.a.f(iC2, iC, 1.0f);
            iArr2[1] = c.b.a.b.s.a.f(iC2, iC3, 0.54f);
            iArr2[2] = c.b.a.b.s.a.f(iC2, iC3, 0.38f);
            iArr2[3] = c.b.a.b.s.a.f(iC2, iC3, 0.38f);
            this.f4140h = new ColorStateList(iArr, iArr2);
        }
        return this.f4140h;
    }

    @Override // android.widget.TextView, android.view.View
    protected void onAttachedToWindow() {
        super.onAttachedToWindow();
        if (this.f4141i && d.b(this) == null) {
            setUseMaterialThemeColors(true);
        }
    }

    public void setUseMaterialThemeColors(boolean z) {
        this.f4141i = z;
        if (z) {
            d.c(this, getMaterialThemeColorsTintList());
        } else {
            d.c(this, null);
        }
    }

    /* JADX WARN: Illegal instructions before constructor call */
    public a(Context context, AttributeSet attributeSet, int i2) {
        int i3 = f4138f;
        super(com.google.android.material.theme.a.a.c(context, attributeSet, i2, i3), attributeSet, i2);
        Context context2 = getContext();
        TypedArray typedArrayH = p.h(context2, attributeSet, l.p3, i2, i3, new int[0]);
        int i4 = l.q3;
        if (typedArrayH.hasValue(i4)) {
            d.c(this, c.a(context2, typedArrayH, i4));
        }
        this.f4141i = typedArrayH.getBoolean(l.r3, false);
        typedArrayH.recycle();
    }
}
