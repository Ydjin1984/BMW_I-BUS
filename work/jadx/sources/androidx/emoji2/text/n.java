package androidx.emoji2.text;

import android.annotation.SuppressLint;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.text.TextPaint;

/* JADX INFO: compiled from: TypefaceEmojiSpan.java */
/* JADX INFO: loaded from: classes.dex */
public final class n extends i {

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private static Paint f1386g;

    public n(g gVar) {
        super(gVar);
    }

    private static Paint c() {
        if (f1386g == null) {
            TextPaint textPaint = new TextPaint();
            f1386g = textPaint;
            textPaint.setColor(f.b().c());
            f1386g.setStyle(Paint.Style.FILL);
        }
        return f1386g;
    }

    @Override // android.text.style.ReplacementSpan
    public void draw(Canvas canvas, @SuppressLint({"UnknownNullness"}) CharSequence charSequence, int i2, int i3, float f2, int i4, int i5, int i6, Paint paint) {
        if (f.b().i()) {
            canvas.drawRect(f2, i4, f2 + b(), i6, c());
        }
        a().a(canvas, f2, i5, paint);
    }
}
