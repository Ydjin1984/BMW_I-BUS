package c.b.a.b.z;

import android.content.Context;
import android.content.res.ColorStateList;
import android.content.res.Resources;
import android.content.res.TypedArray;
import android.graphics.Typeface;
import android.os.Build;
import android.text.TextPaint;
import android.util.Log;
import androidx.core.content.d.j;
import c.b.a.b.l;

/* JADX INFO: compiled from: TextAppearance.java */
/* JADX INFO: loaded from: classes.dex */
public class d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final ColorStateList f4170a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final ColorStateList f4171b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final ColorStateList f4172c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final ColorStateList f4173d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final String f4174e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final int f4175f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final int f4176g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final boolean f4177h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final float f4178i;
    public final float j;
    public final float k;
    public final boolean l;
    public final float m;
    public float n;
    private final int o;
    private boolean p = false;
    private Typeface q;

    /* JADX INFO: compiled from: TextAppearance.java */
    class a extends j.f {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        final /* synthetic */ f f4179a;

        a(f fVar) {
            this.f4179a = fVar;
        }

        @Override // androidx.core.content.d.j.f
        /* JADX INFO: renamed from: h */
        public void d(int i2) {
            d.this.p = true;
            this.f4179a.a(i2);
        }

        @Override // androidx.core.content.d.j.f
        /* JADX INFO: renamed from: i */
        public void f(Typeface typeface) {
            d dVar = d.this;
            dVar.q = Typeface.create(typeface, dVar.f4175f);
            d.this.p = true;
            this.f4179a.b(d.this.q, false);
        }
    }

    /* JADX INFO: compiled from: TextAppearance.java */
    class b extends f {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        final /* synthetic */ TextPaint f4181a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ f f4182b;

        b(TextPaint textPaint, f fVar) {
            this.f4181a = textPaint;
            this.f4182b = fVar;
        }

        @Override // c.b.a.b.z.f
        public void a(int i2) {
            this.f4182b.a(i2);
        }

        @Override // c.b.a.b.z.f
        public void b(Typeface typeface, boolean z) {
            d.this.l(this.f4181a, typeface);
            this.f4182b.b(typeface, z);
        }
    }

    public d(Context context, int i2) {
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(i2, l.N5);
        this.n = typedArrayObtainStyledAttributes.getDimension(l.O5, 0.0f);
        this.f4170a = c.a(context, typedArrayObtainStyledAttributes, l.R5);
        this.f4171b = c.a(context, typedArrayObtainStyledAttributes, l.S5);
        this.f4172c = c.a(context, typedArrayObtainStyledAttributes, l.T5);
        this.f4175f = typedArrayObtainStyledAttributes.getInt(l.Q5, 0);
        this.f4176g = typedArrayObtainStyledAttributes.getInt(l.P5, 1);
        int iE = c.e(typedArrayObtainStyledAttributes, l.Z5, l.Y5);
        this.o = typedArrayObtainStyledAttributes.getResourceId(iE, 0);
        this.f4174e = typedArrayObtainStyledAttributes.getString(iE);
        this.f4177h = typedArrayObtainStyledAttributes.getBoolean(l.a6, false);
        this.f4173d = c.a(context, typedArrayObtainStyledAttributes, l.U5);
        this.f4178i = typedArrayObtainStyledAttributes.getFloat(l.V5, 0.0f);
        this.j = typedArrayObtainStyledAttributes.getFloat(l.W5, 0.0f);
        this.k = typedArrayObtainStyledAttributes.getFloat(l.X5, 0.0f);
        typedArrayObtainStyledAttributes.recycle();
        if (Build.VERSION.SDK_INT < 21) {
            this.l = false;
            this.m = 0.0f;
            return;
        }
        TypedArray typedArrayObtainStyledAttributes2 = context.obtainStyledAttributes(i2, l.y3);
        int i3 = l.z3;
        this.l = typedArrayObtainStyledAttributes2.hasValue(i3);
        this.m = typedArrayObtainStyledAttributes2.getFloat(i3, 0.0f);
        typedArrayObtainStyledAttributes2.recycle();
    }

    private void d() {
        String str;
        if (this.q == null && (str = this.f4174e) != null) {
            this.q = Typeface.create(str, this.f4175f);
        }
        if (this.q == null) {
            int i2 = this.f4176g;
            if (i2 == 1) {
                this.q = Typeface.SANS_SERIF;
            } else if (i2 == 2) {
                this.q = Typeface.SERIF;
            } else if (i2 != 3) {
                this.q = Typeface.DEFAULT;
            } else {
                this.q = Typeface.MONOSPACE;
            }
            this.q = Typeface.create(this.q, this.f4175f);
        }
    }

    private boolean i(Context context) {
        if (e.a()) {
            return true;
        }
        int i2 = this.o;
        return (i2 != 0 ? j.c(context, i2) : null) != null;
    }

    public Typeface e() {
        d();
        return this.q;
    }

    public Typeface f(Context context) {
        if (this.p) {
            return this.q;
        }
        if (!context.isRestricted()) {
            try {
                Typeface typefaceG = j.g(context, this.o);
                this.q = typefaceG;
                if (typefaceG != null) {
                    this.q = Typeface.create(typefaceG, this.f4175f);
                }
            } catch (Resources.NotFoundException | UnsupportedOperationException unused) {
            } catch (Exception e2) {
                Log.d("TextAppearance", "Error loading font " + this.f4174e, e2);
            }
        }
        d();
        this.p = true;
        return this.q;
    }

    public void g(Context context, TextPaint textPaint, f fVar) {
        l(textPaint, e());
        h(context, new b(textPaint, fVar));
    }

    public void h(Context context, f fVar) {
        if (i(context)) {
            f(context);
        } else {
            d();
        }
        int i2 = this.o;
        if (i2 == 0) {
            this.p = true;
        }
        if (this.p) {
            fVar.b(this.q, true);
            return;
        }
        try {
            j.i(context, i2, new a(fVar), null);
        } catch (Resources.NotFoundException unused) {
            this.p = true;
            fVar.a(1);
        } catch (Exception e2) {
            Log.d("TextAppearance", "Error loading font " + this.f4174e, e2);
            this.p = true;
            fVar.a(-3);
        }
    }

    public void j(Context context, TextPaint textPaint, f fVar) {
        k(context, textPaint, fVar);
        ColorStateList colorStateList = this.f4170a;
        textPaint.setColor(colorStateList != null ? colorStateList.getColorForState(textPaint.drawableState, colorStateList.getDefaultColor()) : -16777216);
        float f2 = this.k;
        float f3 = this.f4178i;
        float f4 = this.j;
        ColorStateList colorStateList2 = this.f4173d;
        textPaint.setShadowLayer(f2, f3, f4, colorStateList2 != null ? colorStateList2.getColorForState(textPaint.drawableState, colorStateList2.getDefaultColor()) : 0);
    }

    public void k(Context context, TextPaint textPaint, f fVar) {
        if (i(context)) {
            l(textPaint, f(context));
        } else {
            g(context, textPaint, fVar);
        }
    }

    public void l(TextPaint textPaint, Typeface typeface) {
        textPaint.setTypeface(typeface);
        int style = (typeface.getStyle() ^ (-1)) & this.f4175f;
        textPaint.setFakeBoldText((style & 1) != 0);
        textPaint.setTextSkewX((style & 2) != 0 ? -0.25f : 0.0f);
        textPaint.setTextSize(this.n);
        if (Build.VERSION.SDK_INT < 21 || !this.l) {
            return;
        }
        textPaint.setLetterSpacing(this.m);
    }
}
