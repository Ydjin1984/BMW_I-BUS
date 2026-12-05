package c.a.a.a.k;

import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;

/* JADX INFO: compiled from: DataRenderer.java */
/* JADX INFO: loaded from: classes.dex */
public abstract class d extends g {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    protected c.a.a.a.a.a f3830b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    protected Paint f3831c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    protected Paint f3832d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    protected Paint f3833e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    protected Paint f3834f;

    public d(c.a.a.a.a.a aVar, c.a.a.a.l.i iVar) {
        super(iVar);
        this.f3830b = aVar;
        Paint paint = new Paint(1);
        this.f3831c = paint;
        paint.setStyle(Paint.Style.FILL);
        this.f3833e = new Paint(4);
        Paint paint2 = new Paint(1);
        this.f3834f = paint2;
        paint2.setColor(Color.rgb(63, 63, 63));
        this.f3834f.setTextAlign(Paint.Align.CENTER);
        this.f3834f.setTextSize(c.a.a.a.l.h.e(9.0f));
        Paint paint3 = new Paint(1);
        this.f3832d = paint3;
        paint3.setStyle(Paint.Style.STROKE);
        this.f3832d.setStrokeWidth(2.0f);
        this.f3832d.setColor(Color.rgb(255, 187, 115));
    }

    protected void a(c.a.a.a.g.b.d dVar) {
        this.f3834f.setTypeface(dVar.e());
        this.f3834f.setTextSize(dVar.s());
    }

    public abstract void b(Canvas canvas);

    public abstract void c(Canvas canvas);

    public abstract void d(Canvas canvas, c.a.a.a.f.c[] cVarArr);

    public abstract void e(Canvas canvas);

    public abstract void f();

    protected boolean g(c.a.a.a.g.a.c cVar) {
        return ((float) cVar.getData().h()) < ((float) cVar.getMaxVisibleCount()) * this.f3845a.q();
    }
}
