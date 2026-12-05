package c.b.a.b.y;

import android.R;
import android.content.Context;
import android.content.res.ColorStateList;
import android.content.res.TypedArray;
import android.util.AttributeSet;
import androidx.appcompat.widget.v;
import androidx.core.widget.d;
import c.b.a.b.b;
import c.b.a.b.k;
import c.b.a.b.l;
import c.b.a.b.z.c;
import com.google.android.material.internal.p;

/* JADX INFO: compiled from: MaterialRadioButton.java */
/* JADX INFO: loaded from: classes.dex */
public class a extends v {

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private static final int f4163f = k.t;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private static final int[][] f4164g = {new int[]{R.attr.state_enabled, R.attr.state_checked}, new int[]{R.attr.state_enabled, -16842912}, new int[]{-16842910, R.attr.state_checked}, new int[]{-16842910, -16842912}};

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private ColorStateList f4165h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private boolean f4166i;

    public a(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, b.z);
    }

    private ColorStateList getMaterialThemeColorsTintList() {
        if (this.f4165h == null) {
            int iC = c.b.a.b.s.a.c(this, b.f3924h);
            int iC2 = c.b.a.b.s.a.c(this, b.j);
            int iC3 = c.b.a.b.s.a.c(this, b.m);
            int[][] iArr = f4164g;
            int[] iArr2 = new int[iArr.length];
            iArr2[0] = c.b.a.b.s.a.f(iC3, iC, 1.0f);
            iArr2[1] = c.b.a.b.s.a.f(iC3, iC2, 0.54f);
            iArr2[2] = c.b.a.b.s.a.f(iC3, iC2, 0.38f);
            iArr2[3] = c.b.a.b.s.a.f(iC3, iC2, 0.38f);
            this.f4165h = new ColorStateList(iArr, iArr2);
        }
        return this.f4165h;
    }

    @Override // android.widget.TextView, android.view.View
    protected void onAttachedToWindow() {
        super.onAttachedToWindow();
        if (this.f4166i && d.b(this) == null) {
            setUseMaterialThemeColors(true);
        }
    }

    public void setUseMaterialThemeColors(boolean z) {
        this.f4166i = z;
        if (z) {
            d.c(this, getMaterialThemeColorsTintList());
        } else {
            d.c(this, null);
        }
    }

    /* JADX WARN: Illegal instructions before constructor call */
    public a(Context context, AttributeSet attributeSet, int i2) {
        int i3 = f4163f;
        super(com.google.android.material.theme.a.a.c(context, attributeSet, i2, i3), attributeSet, i2);
        Context context2 = getContext();
        TypedArray typedArrayH = p.h(context2, attributeSet, l.s3, i2, i3, new int[0]);
        int i4 = l.t3;
        if (typedArrayH.hasValue(i4)) {
            d.c(this, c.a(context2, typedArrayH, i4));
        }
        this.f4166i = typedArrayH.getBoolean(l.u3, false);
        typedArrayH.recycle();
    }
}
