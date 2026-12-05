package androidx.constraintlayout.widget;

import android.content.Context;
import android.content.res.TypedArray;
import android.os.Build;
import android.util.AttributeSet;

/* JADX INFO: loaded from: classes.dex */
public class Barrier extends b {
    private int k;
    private int l;
    private b.e.a.m.a m;

    public Barrier(Context context) {
        super(context);
        super.setVisibility(8);
    }

    private void t(b.e.a.m.e eVar, int i2, boolean z) {
        this.l = i2;
        if (Build.VERSION.SDK_INT < 17) {
            int i3 = this.k;
            if (i3 == 5) {
                this.l = 0;
            } else if (i3 == 6) {
                this.l = 1;
            }
        } else if (z) {
            int i4 = this.k;
            if (i4 == 5) {
                this.l = 1;
            } else if (i4 == 6) {
                this.l = 0;
            }
        } else {
            int i5 = this.k;
            if (i5 == 5) {
                this.l = 0;
            } else if (i5 == 6) {
                this.l = 1;
            }
        }
        if (eVar instanceof b.e.a.m.a) {
            ((b.e.a.m.a) eVar).r1(this.l);
        }
    }

    public boolean getAllowsGoneWidget() {
        return this.m.l1();
    }

    public int getMargin() {
        return this.m.n1();
    }

    public int getType() {
        return this.k;
    }

    @Override // androidx.constraintlayout.widget.b
    protected void m(AttributeSet attributeSet) {
        super.m(attributeSet);
        this.m = new b.e.a.m.a();
        if (attributeSet != null) {
            TypedArray typedArrayObtainStyledAttributes = getContext().obtainStyledAttributes(attributeSet, i.m1);
            int indexCount = typedArrayObtainStyledAttributes.getIndexCount();
            for (int i2 = 0; i2 < indexCount; i2++) {
                int index = typedArrayObtainStyledAttributes.getIndex(i2);
                if (index == i.v1) {
                    setType(typedArrayObtainStyledAttributes.getInt(index, 0));
                } else if (index == i.u1) {
                    this.m.q1(typedArrayObtainStyledAttributes.getBoolean(index, true));
                } else if (index == i.w1) {
                    this.m.s1(typedArrayObtainStyledAttributes.getDimensionPixelSize(index, 0));
                }
            }
            typedArrayObtainStyledAttributes.recycle();
        }
        this.f942e = this.m;
        s();
    }

    @Override // androidx.constraintlayout.widget.b
    public void n(b.e.a.m.e eVar, boolean z) {
        t(eVar, this.k, z);
    }

    public void setAllowsGoneWidget(boolean z) {
        this.m.q1(z);
    }

    public void setDpMargin(int i2) {
        this.m.s1((int) ((i2 * getResources().getDisplayMetrics().density) + 0.5f));
    }

    public void setMargin(int i2) {
        this.m.s1(i2);
    }

    public void setType(int i2) {
        this.k = i2;
    }

    public Barrier(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        super.setVisibility(8);
    }
}
