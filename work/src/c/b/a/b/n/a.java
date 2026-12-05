package c.b.a.b.n;

import android.content.Context;
import android.content.res.ColorStateList;
import android.content.res.Resources;
import android.content.res.TypedArray;
import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.Paint;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.os.Parcel;
import android.os.Parcelable;
import android.util.AttributeSet;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import b.g.l.b0;
import c.b.a.b.c0.g;
import c.b.a.b.d;
import c.b.a.b.f;
import c.b.a.b.i;
import c.b.a.b.j;
import c.b.a.b.k;
import c.b.a.b.l;
import c.b.a.b.z.c;
import com.google.android.material.internal.n;
import com.google.android.material.internal.p;
import java.lang.ref.WeakReference;
import java.text.NumberFormat;

/* JADX INFO: compiled from: BadgeDrawable.java */
/* JADX INFO: loaded from: classes.dex */
public class a extends Drawable implements n.b {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final int f4118b = k.m;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final int f4119c = c.b.a.b.b.f3919c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private final WeakReference<Context> f4120d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private final g f4121e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private final n f4122f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private final Rect f4123g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private final float f4124h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private final float f4125i;
    private final float j;
    private final b k;
    private float l;
    private float m;
    private int n;
    private float o;
    private float p;
    private float q;
    private WeakReference<View> r;
    private WeakReference<FrameLayout> s;

    /* JADX INFO: renamed from: c.b.a.b.n.a$a, reason: collision with other inner class name */
    /* JADX INFO: compiled from: BadgeDrawable.java */
    class RunnableC0083a implements Runnable {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ View f4126b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        final /* synthetic */ FrameLayout f4127c;

        RunnableC0083a(View view, FrameLayout frameLayout) {
            this.f4126b = view;
            this.f4127c = frameLayout;
        }

        @Override // java.lang.Runnable
        public void run() {
            a.this.y(this.f4126b, this.f4127c);
        }
    }

    private a(Context context) {
        this.f4120d = new WeakReference<>(context);
        p.c(context);
        Resources resources = context.getResources();
        this.f4123g = new Rect();
        this.f4121e = new g();
        this.f4124h = resources.getDimensionPixelSize(d.D);
        this.j = resources.getDimensionPixelSize(d.C);
        this.f4125i = resources.getDimensionPixelSize(d.F);
        n nVar = new n(this);
        this.f4122f = nVar;
        nVar.e().setTextAlign(Paint.Align.CENTER);
        this.k = new b(context);
        u(k.f4079c);
    }

    private void A() {
        double dI = i();
        Double.isNaN(dI);
        this.n = ((int) Math.pow(10.0d, dI - 1.0d)) - 1;
    }

    private void b(Context context, Rect rect, View view) {
        int i2 = this.k.m + this.k.o;
        int i3 = this.k.j;
        if (i3 == 8388691 || i3 == 8388693) {
            this.m = rect.bottom - i2;
        } else {
            this.m = rect.top + i2;
        }
        if (j() <= 9) {
            float f2 = !k() ? this.f4124h : this.f4125i;
            this.o = f2;
            this.q = f2;
            this.p = f2;
        } else {
            float f3 = this.f4125i;
            this.o = f3;
            this.q = f3;
            this.p = (this.f4122f.f(f()) / 2.0f) + this.j;
        }
        int dimensionPixelSize = context.getResources().getDimensionPixelSize(k() ? d.E : d.B);
        int i4 = this.k.l + this.k.n;
        int i5 = this.k.j;
        if (i5 == 8388659 || i5 == 8388691) {
            this.l = b0.D(view) == 0 ? (rect.left - this.p) + dimensionPixelSize + i4 : ((rect.right + this.p) - dimensionPixelSize) - i4;
        } else {
            this.l = b0.D(view) == 0 ? ((rect.right + this.p) - dimensionPixelSize) - i4 : (rect.left - this.p) + dimensionPixelSize + i4;
        }
    }

    public static a c(Context context) {
        return d(context, null, f4119c, f4118b);
    }

    private static a d(Context context, AttributeSet attributeSet, int i2, int i3) {
        a aVar = new a(context);
        aVar.l(context, attributeSet, i2, i3);
        return aVar;
    }

    private void e(Canvas canvas) {
        Rect rect = new Rect();
        String strF = f();
        this.f4122f.e().getTextBounds(strF, 0, strF.length(), rect);
        canvas.drawText(strF, this.l, this.m + (rect.height() / 2), this.f4122f.e());
    }

    private String f() {
        if (j() <= this.n) {
            return NumberFormat.getInstance().format(j());
        }
        Context context = this.f4120d.get();
        return context == null ? "" : context.getString(j.l, Integer.valueOf(this.n), "+");
    }

    private void l(Context context, AttributeSet attributeSet, int i2, int i3) {
        TypedArray typedArrayH = p.h(context, attributeSet, l.C, i2, i3, new int[0]);
        r(typedArrayH.getInt(l.H, 4));
        int i4 = l.I;
        if (typedArrayH.hasValue(i4)) {
            s(typedArrayH.getInt(i4, 0));
        }
        n(m(context, typedArrayH, l.D));
        int i5 = l.F;
        if (typedArrayH.hasValue(i5)) {
            p(m(context, typedArrayH, i5));
        }
        o(typedArrayH.getInt(l.E, 8388661));
        q(typedArrayH.getDimensionPixelOffset(l.G, 0));
        v(typedArrayH.getDimensionPixelOffset(l.J, 0));
        typedArrayH.recycle();
    }

    private static int m(Context context, TypedArray typedArray, int i2) {
        return c.a(context, typedArray, i2).getDefaultColor();
    }

    private void t(c.b.a.b.z.d dVar) {
        Context context;
        if (this.f4122f.d() == dVar || (context = this.f4120d.get()) == null) {
            return;
        }
        this.f4122f.h(dVar, context);
        z();
    }

    private void u(int i2) {
        Context context = this.f4120d.get();
        if (context == null) {
            return;
        }
        t(new c.b.a.b.z.d(context, i2));
    }

    private void w(View view) {
        ViewGroup viewGroup = (ViewGroup) view.getParent();
        if (viewGroup == null || viewGroup.getId() != f.t) {
            WeakReference<FrameLayout> weakReference = this.s;
            if (weakReference == null || weakReference.get() != viewGroup) {
                x(view);
                FrameLayout frameLayout = new FrameLayout(view.getContext());
                frameLayout.setId(f.t);
                frameLayout.setClipChildren(false);
                frameLayout.setClipToPadding(false);
                frameLayout.setLayoutParams(view.getLayoutParams());
                frameLayout.setMinimumWidth(view.getWidth());
                frameLayout.setMinimumHeight(view.getHeight());
                int iIndexOfChild = viewGroup.indexOfChild(view);
                viewGroup.removeViewAt(iIndexOfChild);
                view.setLayoutParams(new FrameLayout.LayoutParams(-1, -1));
                frameLayout.addView(view);
                viewGroup.addView(frameLayout, iIndexOfChild);
                this.s = new WeakReference<>(frameLayout);
                frameLayout.post(new RunnableC0083a(view, frameLayout));
            }
        }
    }

    private static void x(View view) {
        ViewGroup viewGroup = (ViewGroup) view.getParent();
        viewGroup.setClipChildren(false);
        viewGroup.setClipToPadding(false);
    }

    private void z() {
        Context context = this.f4120d.get();
        WeakReference<View> weakReference = this.r;
        View view = weakReference != null ? weakReference.get() : null;
        if (context == null || view == null) {
            return;
        }
        Rect rect = new Rect();
        rect.set(this.f4123g);
        Rect rect2 = new Rect();
        view.getDrawingRect(rect2);
        WeakReference<FrameLayout> weakReference2 = this.s;
        FrameLayout frameLayout = weakReference2 != null ? weakReference2.get() : null;
        if (frameLayout != null || c.b.a.b.n.b.f4137a) {
            if (frameLayout == null) {
                frameLayout = (ViewGroup) view.getParent();
            }
            frameLayout.offsetDescendantRectToMyCoords(view, rect2);
        }
        b(context, rect2, view);
        c.b.a.b.n.b.d(this.f4123g, this.l, this.m, this.p, this.q);
        this.f4121e.U(this.o);
        if (rect.equals(this.f4123g)) {
            return;
        }
        this.f4121e.setBounds(this.f4123g);
    }

    @Override // com.google.android.material.internal.n.b
    public void a() {
        invalidateSelf();
    }

    @Override // android.graphics.drawable.Drawable
    public void draw(Canvas canvas) {
        if (getBounds().isEmpty() || getAlpha() == 0 || !isVisible()) {
            return;
        }
        this.f4121e.draw(canvas);
        if (k()) {
            e(canvas);
        }
    }

    public CharSequence g() {
        Context context;
        if (!isVisible()) {
            return null;
        }
        if (!k()) {
            return this.k.f4134g;
        }
        if (this.k.f4135h <= 0 || (context = this.f4120d.get()) == null) {
            return null;
        }
        return j() <= this.n ? context.getResources().getQuantityString(this.k.f4135h, j(), Integer.valueOf(j())) : context.getString(this.k.f4136i, Integer.valueOf(this.n));
    }

    @Override // android.graphics.drawable.Drawable
    public int getAlpha() {
        return this.k.f4131d;
    }

    @Override // android.graphics.drawable.Drawable
    public int getIntrinsicHeight() {
        return this.f4123g.height();
    }

    @Override // android.graphics.drawable.Drawable
    public int getIntrinsicWidth() {
        return this.f4123g.width();
    }

    @Override // android.graphics.drawable.Drawable
    public int getOpacity() {
        return -3;
    }

    public FrameLayout h() {
        WeakReference<FrameLayout> weakReference = this.s;
        if (weakReference != null) {
            return weakReference.get();
        }
        return null;
    }

    public int i() {
        return this.k.f4133f;
    }

    @Override // android.graphics.drawable.Drawable
    public boolean isStateful() {
        return false;
    }

    public int j() {
        if (k()) {
            return this.k.f4132e;
        }
        return 0;
    }

    public boolean k() {
        return this.k.f4132e != -1;
    }

    public void n(int i2) {
        this.k.f4129b = i2;
        ColorStateList colorStateListValueOf = ColorStateList.valueOf(i2);
        if (this.f4121e.x() != colorStateListValueOf) {
            this.f4121e.X(colorStateListValueOf);
            invalidateSelf();
        }
    }

    public void o(int i2) {
        if (this.k.j != i2) {
            this.k.j = i2;
            WeakReference<View> weakReference = this.r;
            if (weakReference == null || weakReference.get() == null) {
                return;
            }
            View view = this.r.get();
            WeakReference<FrameLayout> weakReference2 = this.s;
            y(view, weakReference2 != null ? weakReference2.get() : null);
        }
    }

    @Override // android.graphics.drawable.Drawable, com.google.android.material.internal.n.b
    public boolean onStateChange(int[] iArr) {
        return super.onStateChange(iArr);
    }

    public void p(int i2) {
        this.k.f4130c = i2;
        if (this.f4122f.e().getColor() != i2) {
            this.f4122f.e().setColor(i2);
            invalidateSelf();
        }
    }

    public void q(int i2) {
        this.k.l = i2;
        z();
    }

    public void r(int i2) {
        if (this.k.f4133f != i2) {
            this.k.f4133f = i2;
            A();
            this.f4122f.i(true);
            z();
            invalidateSelf();
        }
    }

    public void s(int i2) {
        int iMax = Math.max(0, i2);
        if (this.k.f4132e != iMax) {
            this.k.f4132e = iMax;
            this.f4122f.i(true);
            z();
            invalidateSelf();
        }
    }

    @Override // android.graphics.drawable.Drawable
    public void setAlpha(int i2) {
        this.k.f4131d = i2;
        this.f4122f.e().setAlpha(i2);
        invalidateSelf();
    }

    @Override // android.graphics.drawable.Drawable
    public void setColorFilter(ColorFilter colorFilter) {
    }

    public void v(int i2) {
        this.k.m = i2;
        z();
    }

    public void y(View view, FrameLayout frameLayout) {
        this.r = new WeakReference<>(view);
        boolean z = c.b.a.b.n.b.f4137a;
        if (z && frameLayout == null) {
            w(view);
        } else {
            this.s = new WeakReference<>(frameLayout);
        }
        if (!z) {
            x(view);
        }
        z();
        invalidateSelf();
    }

    /* JADX INFO: compiled from: BadgeDrawable.java */
    public static final class b implements Parcelable {
        public static final Parcelable.Creator<b> CREATOR = new C0084a();

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private int f4129b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private int f4130c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        private int f4131d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        private int f4132e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        private int f4133f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        private CharSequence f4134g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        private int f4135h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        private int f4136i;
        private int j;
        private boolean k;
        private int l;
        private int m;
        private int n;
        private int o;

        /* JADX INFO: renamed from: c.b.a.b.n.a$b$a, reason: collision with other inner class name */
        /* JADX INFO: compiled from: BadgeDrawable.java */
        static class C0084a implements Parcelable.Creator<b> {
            C0084a() {
            }

            @Override // android.os.Parcelable.Creator
            /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
            public b createFromParcel(Parcel parcel) {
                return new b(parcel);
            }

            @Override // android.os.Parcelable.Creator
            /* JADX INFO: renamed from: b, reason: merged with bridge method [inline-methods] */
            public b[] newArray(int i2) {
                return new b[i2];
            }
        }

        public b(Context context) {
            this.f4131d = 255;
            this.f4132e = -1;
            this.f4130c = new c.b.a.b.z.d(context, k.f4079c).f4170a.getDefaultColor();
            this.f4134g = context.getString(j.f4076i);
            this.f4135h = i.f4067a;
            this.f4136i = j.k;
            this.k = true;
        }

        @Override // android.os.Parcelable
        public int describeContents() {
            return 0;
        }

        @Override // android.os.Parcelable
        public void writeToParcel(Parcel parcel, int i2) {
            parcel.writeInt(this.f4129b);
            parcel.writeInt(this.f4130c);
            parcel.writeInt(this.f4131d);
            parcel.writeInt(this.f4132e);
            parcel.writeInt(this.f4133f);
            parcel.writeString(this.f4134g.toString());
            parcel.writeInt(this.f4135h);
            parcel.writeInt(this.j);
            parcel.writeInt(this.l);
            parcel.writeInt(this.m);
            parcel.writeInt(this.n);
            parcel.writeInt(this.o);
            parcel.writeInt(this.k ? 1 : 0);
        }

        protected b(Parcel parcel) {
            this.f4131d = 255;
            this.f4132e = -1;
            this.f4129b = parcel.readInt();
            this.f4130c = parcel.readInt();
            this.f4131d = parcel.readInt();
            this.f4132e = parcel.readInt();
            this.f4133f = parcel.readInt();
            this.f4134g = parcel.readString();
            this.f4135h = parcel.readInt();
            this.j = parcel.readInt();
            this.l = parcel.readInt();
            this.m = parcel.readInt();
            this.n = parcel.readInt();
            this.o = parcel.readInt();
            this.k = parcel.readInt() != 0;
        }
    }
}
