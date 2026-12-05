package androidx.constraintlayout.widget;

import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Rect;
import android.graphics.Typeface;
import android.view.View;

/* JADX INFO: compiled from: Placeholder.java */
/* JADX INFO: loaded from: classes.dex */
public class g extends View {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private int f1022b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private View f1023c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private int f1024d;

    public void a(ConstraintLayout constraintLayout) {
        if (this.f1023c == null) {
            return;
        }
        ConstraintLayout.b bVar = (ConstraintLayout.b) getLayoutParams();
        ConstraintLayout.b bVar2 = (ConstraintLayout.b) this.f1023c.getLayoutParams();
        bVar2.u0.a1(0);
        b.e.a.m.e.b bVarY = bVar.u0.y();
        b.e.a.m.e.b bVar3 = b.e.a.m.e.b.FIXED;
        if (bVarY != bVar3) {
            bVar.u0.b1(bVar2.u0.R());
        }
        if (bVar.u0.O() != bVar3) {
            bVar.u0.C0(bVar2.u0.v());
        }
        bVar2.u0.a1(8);
    }

    public void b(ConstraintLayout constraintLayout) {
        if (this.f1022b == -1 && !isInEditMode()) {
            setVisibility(this.f1024d);
        }
        View viewFindViewById = constraintLayout.findViewById(this.f1022b);
        this.f1023c = viewFindViewById;
        if (viewFindViewById != null) {
            ((ConstraintLayout.b) viewFindViewById.getLayoutParams()).i0 = true;
            this.f1023c.setVisibility(0);
            setVisibility(0);
        }
    }

    public View getContent() {
        return this.f1023c;
    }

    public int getEmptyVisibility() {
        return this.f1024d;
    }

    @Override // android.view.View
    public void onDraw(Canvas canvas) {
        if (isInEditMode()) {
            canvas.drawRGB(223, 223, 223);
            Paint paint = new Paint();
            paint.setARGB(255, 210, 210, 210);
            paint.setTextAlign(Paint.Align.CENTER);
            paint.setTypeface(Typeface.create(Typeface.DEFAULT, 0));
            Rect rect = new Rect();
            canvas.getClipBounds(rect);
            paint.setTextSize(rect.height());
            int iHeight = rect.height();
            int iWidth = rect.width();
            paint.setTextAlign(Paint.Align.LEFT);
            paint.getTextBounds("?", 0, 1, rect);
            canvas.drawText("?", ((iWidth / 2.0f) - (rect.width() / 2.0f)) - rect.left, ((iHeight / 2.0f) + (rect.height() / 2.0f)) - rect.bottom, paint);
        }
    }

    public void setContentId(int i2) {
        View viewFindViewById;
        if (this.f1022b == i2) {
            return;
        }
        View view = this.f1023c;
        if (view != null) {
            view.setVisibility(0);
            ((ConstraintLayout.b) this.f1023c.getLayoutParams()).i0 = false;
            this.f1023c = null;
        }
        this.f1022b = i2;
        if (i2 == -1 || (viewFindViewById = ((View) getParent()).findViewById(i2)) == null) {
            return;
        }
        viewFindViewById.setVisibility(8);
    }

    public void setEmptyVisibility(int i2) {
        this.f1024d = i2;
    }
}
