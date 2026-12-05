package b.e.b.b;

import android.content.res.TypedArray;
import android.graphics.Canvas;
import android.util.AttributeSet;
import android.view.View;
import android.view.ViewGroup;
import androidx.constraintlayout.widget.ConstraintLayout;

/* JADX INFO: compiled from: MotionHelper.java */
/* JADX INFO: loaded from: classes.dex */
public class h extends androidx.constraintlayout.widget.b implements j.e {
    private boolean k;
    private boolean l;
    private float m;
    protected View[] n;

    @Override // b.e.b.b.j.e
    public void a(j jVar, int i2, int i3) {
    }

    @Override // b.e.b.b.j.e
    public void b(j jVar, int i2, int i3, float f2) {
    }

    @Override // b.e.b.b.j.e
    public void c(j jVar, int i2) {
    }

    public float getProgress() {
        return this.m;
    }

    @Override // androidx.constraintlayout.widget.b
    protected void m(AttributeSet attributeSet) {
        super.m(attributeSet);
        if (attributeSet != null) {
            TypedArray typedArrayObtainStyledAttributes = getContext().obtainStyledAttributes(attributeSet, androidx.constraintlayout.widget.i.y6);
            int indexCount = typedArrayObtainStyledAttributes.getIndexCount();
            for (int i2 = 0; i2 < indexCount; i2++) {
                int index = typedArrayObtainStyledAttributes.getIndex(i2);
                if (index == androidx.constraintlayout.widget.i.A6) {
                    this.k = typedArrayObtainStyledAttributes.getBoolean(index, this.k);
                } else if (index == androidx.constraintlayout.widget.i.z6) {
                    this.l = typedArrayObtainStyledAttributes.getBoolean(index, this.l);
                }
            }
            typedArrayObtainStyledAttributes.recycle();
        }
    }

    public void setProgress(float f2) {
        this.m = f2;
        int i2 = 0;
        if (this.f940c > 0) {
            this.n = l((ConstraintLayout) getParent());
            while (i2 < this.f940c) {
                y(this.n[i2], f2);
                i2++;
            }
            return;
        }
        ViewGroup viewGroup = (ViewGroup) getParent();
        int childCount = viewGroup.getChildCount();
        while (i2 < childCount) {
            View childAt = viewGroup.getChildAt(i2);
            if (!(childAt instanceof h)) {
                y(childAt, f2);
            }
            i2++;
        }
    }

    public boolean t() {
        return false;
    }

    public boolean u() {
        return this.l;
    }

    public boolean v() {
        return this.k;
    }

    public void w(Canvas canvas) {
    }

    public void x(Canvas canvas) {
    }

    public void y(View view, float f2) {
    }
}
