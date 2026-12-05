package com.onegravity.colorpreference;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Rect;
import android.util.AttributeSet;
import android.view.ViewGroup;
import androidx.appcompat.widget.r;
import com.onegravity.colorpicker.m;

/* JADX INFO: loaded from: classes.dex */
public class ColorPreferenceView extends r {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private int f7235e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private int f7236f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private Paint f7237g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private Paint f7238h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private final Rect f7239i;
    private c.d.a.a j;

    public ColorPreferenceView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.f7239i = new Rect();
        c(context);
    }

    private void c(Context context) {
        setTag("#IMAGE_VIEW_TAG#");
        setBackgroundColor(0);
        int iD = (int) (m.d(context) * 31.0f);
        this.f7235e = iD;
        this.f7236f = iD;
        g(context, iD);
        setLayoutParams(new ViewGroup.LayoutParams(-2, -2));
    }

    private static int d(int i2, int i3) {
        return ((-16777216) & i2) + e(i2, 16711680, i3) + e(i2, 65280, i3) + e(i2, 255, i3);
    }

    private static int e(int i2, int i3, int i4) {
        return ((i2 & i3) >>> i4) & i3;
    }

    private void f(int i2, int i3) {
        int iMin = Math.min(Math.min(this.f7235e, i2), i3);
        if (iMin != this.f7236f) {
            this.f7236f = iMin;
            g(getContext(), this.f7236f);
        }
    }

    private void g(Context context, int i2) {
        c.d.a.a aVar = new c.d.a.a(context);
        this.j = aVar;
        int i3 = i2 - 2;
        aVar.a(i3, i3);
        this.f7239i.set(new Rect(0, 0, i2, i2));
    }

    public void h(int i2, int i3) {
        Paint paint = new Paint();
        this.f7237g = paint;
        paint.setColor(i2);
        Paint paint2 = new Paint();
        this.f7238h = paint2;
        paint2.setColor(i3);
        this.f7238h.setStrokeWidth(2.0f);
        invalidate();
    }

    public void i(int i2, boolean z) {
        setTag("#IMAGE_VIEW_TAG#");
        int iD = -1;
        if (!z) {
            i2 = d(i2, 1);
            iD = d(-1, 1);
        }
        h(i2, iD);
    }

    @Override // android.widget.ImageView, android.view.View
    protected void onDraw(Canvas canvas) {
        super.onDraw(canvas);
        c.d.a.a aVar = this.j;
        if (aVar != null) {
            aVar.setBounds(this.f7239i);
            this.j.draw(canvas);
        }
        float f2 = 0;
        int i2 = this.f7236f;
        canvas.drawRect(f2, f2, i2, i2, this.f7237g);
        canvas.drawLine(f2, f2, this.f7236f + 0, f2, this.f7238h);
        canvas.drawLine(f2, f2, f2, this.f7236f + 0, this.f7238h);
        int i3 = this.f7236f;
        canvas.drawLine(0 + i3, f2, 0 + i3, i3 + 0, this.f7238h);
        int i4 = this.f7236f;
        canvas.drawLine(f2, 0 + i4, 0 + i4, 0 + i4, this.f7238h);
    }

    @Override // android.view.View
    protected void onLayout(boolean z, int i2, int i3, int i4, int i5) {
        super.onLayout(z, i2, i3, i4, i5);
        if (z) {
            f(getWidth(), getHeight());
        }
    }

    @Override // android.view.View
    protected void onSizeChanged(int i2, int i3, int i4, int i5) {
        super.onSizeChanged(i2, i3, i4, i5);
        if (i2 == i4 && i3 == i5) {
            return;
        }
        f(getWidth(), getHeight());
    }
}
