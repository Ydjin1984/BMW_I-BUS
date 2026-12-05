package androidx.emoji2.text;

import android.annotation.SuppressLint;
import android.graphics.Paint;
import android.text.style.ReplacementSpan;

/* JADX INFO: compiled from: EmojiSpan.java */
/* JADX INFO: loaded from: classes.dex */
public abstract class i extends ReplacementSpan {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final g f1360c;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final Paint.FontMetricsInt f1359b = new Paint.FontMetricsInt();

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private short f1361d = -1;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private short f1362e = -1;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private float f1363f = 1.0f;

    i(g gVar) {
        b.g.k.h.g(gVar, "metadata cannot be null");
        this.f1360c = gVar;
    }

    public final g a() {
        return this.f1360c;
    }

    final int b() {
        return this.f1361d;
    }

    @Override // android.text.style.ReplacementSpan
    public int getSize(Paint paint, @SuppressLint({"UnknownNullness"}) CharSequence charSequence, int i2, int i3, Paint.FontMetricsInt fontMetricsInt) {
        paint.getFontMetricsInt(this.f1359b);
        Paint.FontMetricsInt fontMetricsInt2 = this.f1359b;
        this.f1363f = (Math.abs(fontMetricsInt2.descent - fontMetricsInt2.ascent) * 1.0f) / this.f1360c.e();
        this.f1362e = (short) (this.f1360c.e() * this.f1363f);
        short sI = (short) (this.f1360c.i() * this.f1363f);
        this.f1361d = sI;
        if (fontMetricsInt != null) {
            Paint.FontMetricsInt fontMetricsInt3 = this.f1359b;
            fontMetricsInt.ascent = fontMetricsInt3.ascent;
            fontMetricsInt.descent = fontMetricsInt3.descent;
            fontMetricsInt.top = fontMetricsInt3.top;
            fontMetricsInt.bottom = fontMetricsInt3.bottom;
        }
        return sI;
    }
}
