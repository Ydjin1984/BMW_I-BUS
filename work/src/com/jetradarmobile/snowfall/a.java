package com.jetradarmobile.snowfall;

import android.annotation.SuppressLint;
import android.annotation.TargetApi;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.VectorDrawable;
import e.t.d.i;

/* JADX INFO: compiled from: Drawables.kt */
/* JADX INFO: loaded from: classes.dex */
public final class a {
    @SuppressLint({"NewApi"})
    public static final Bitmap a(Drawable drawable) {
        i.g(drawable, "$receiver");
        if (drawable instanceof BitmapDrawable) {
            Bitmap bitmap = ((BitmapDrawable) drawable).getBitmap();
            i.b(bitmap, "bitmap");
            return bitmap;
        }
        if (drawable instanceof VectorDrawable) {
            return b((VectorDrawable) drawable);
        }
        throw new IllegalArgumentException("Unsupported drawable type");
    }

    @TargetApi(21)
    public static final Bitmap b(VectorDrawable vectorDrawable) {
        i.g(vectorDrawable, "$receiver");
        Bitmap bitmapCreateBitmap = Bitmap.createBitmap(vectorDrawable.getIntrinsicWidth(), vectorDrawable.getIntrinsicHeight(), Bitmap.Config.ARGB_8888);
        Canvas canvas = new Canvas(bitmapCreateBitmap);
        vectorDrawable.setBounds(0, 0, canvas.getWidth(), canvas.getHeight());
        vectorDrawable.draw(canvas);
        i.b(bitmapCreateBitmap, "bitmap");
        return bitmapCreateBitmap;
    }
}
