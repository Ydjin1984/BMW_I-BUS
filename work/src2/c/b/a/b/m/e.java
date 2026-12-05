package c.b.a.b.m;

import android.graphics.drawable.Drawable;
import android.os.Build;
import android.util.Property;
import java.util.WeakHashMap;

/* JADX INFO: compiled from: DrawableAlphaProperty.java */
/* JADX INFO: loaded from: classes.dex */
public class e extends Property<Drawable, Integer> {
    public static final Property<Drawable, Integer> f4102a = new e();
    private final WeakHashMap<Drawable, Integer> f4103b;

    private e() {
        super(Integer.class, "drawableAlphaCompat");
        this.f4103b = new WeakHashMap<>();
    }

    @Override // android.util.Property
    public Integer get(Drawable drawable) {
        if (Build.VERSION.SDK_INT >= 19) {
            return Integer.valueOf(drawable.getAlpha());
        }
        if (this.f4103b.containsKey(drawable)) {
            return this.f4103b.get(drawable);
        }
        return 255;
    }

    @Override // android.util.Property
    public void set(Drawable drawable, Integer num) {
        if (Build.VERSION.SDK_INT < 19) {
            this.f4103b.put(drawable, num);
        }
        drawable.setAlpha(num.intValue());
    }
}
