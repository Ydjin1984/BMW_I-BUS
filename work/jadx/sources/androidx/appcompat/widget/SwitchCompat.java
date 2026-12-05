package androidx.appcompat.widget;

import android.R;
import android.animation.ObjectAnimator;
import android.content.Context;
import android.content.res.ColorStateList;
import android.graphics.Canvas;
import android.graphics.PorterDuff;
import android.graphics.Rect;
import android.graphics.Region;
import android.graphics.Typeface;
import android.graphics.drawable.Drawable;
import android.os.Build;
import android.text.InputFilter;
import android.text.Layout;
import android.text.StaticLayout;
import android.text.TextPaint;
import android.text.TextUtils;
import android.text.method.TransformationMethod;
import android.util.AttributeSet;
import android.util.Property;
import android.view.ActionMode;
import android.view.MotionEvent;
import android.view.VelocityTracker;
import android.view.ViewConfiguration;
import android.view.accessibility.AccessibilityEvent;
import android.view.accessibility.AccessibilityNodeInfo;
import android.widget.CompoundButton;
import java.lang.ref.Reference;
import java.lang.ref.WeakReference;

/* JADX INFO: loaded from: classes.dex */
public class SwitchCompat extends CompoundButton {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final Property<SwitchCompat, Float> f521b = new a(Float.class, "thumbPos");

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final int[] f522c = {R.attr.state_checked};
    private VelocityTracker A;
    private int B;
    float C;
    private int D;
    private int E;
    private int F;
    private int G;
    private int H;
    private int I;
    private int J;
    private final TextPaint K;
    private ColorStateList L;
    private Layout M;
    private Layout N;
    private TransformationMethod O;
    ObjectAnimator P;
    private final c0 Q;
    private n R;
    private b S;
    private final Rect T;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private Drawable f523d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private ColorStateList f524e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private PorterDuff.Mode f525f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private boolean f526g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private boolean f527h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private Drawable f528i;
    private ColorStateList j;
    private PorterDuff.Mode k;
    private boolean l;
    private boolean m;
    private int n;
    private int o;
    private int p;
    private boolean q;
    private CharSequence r;
    private CharSequence s;
    private CharSequence t;
    private CharSequence u;
    private boolean v;
    private int w;
    private int x;
    private float y;
    private float z;

    class a extends Property<SwitchCompat, Float> {
        a(Class cls, String str) {
            super(cls, str);
        }

        @Override // android.util.Property
        /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
        public Float get(SwitchCompat switchCompat) {
            return Float.valueOf(switchCompat.C);
        }

        @Override // android.util.Property
        /* JADX INFO: renamed from: b, reason: merged with bridge method [inline-methods] */
        public void set(SwitchCompat switchCompat, Float f2) {
            switchCompat.setThumbPosition(f2.floatValue());
        }
    }

    static class b extends androidx.emoji2.text.f.e {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private final Reference<SwitchCompat> f529a;

        b(SwitchCompat switchCompat) {
            this.f529a = new WeakReference(switchCompat);
        }

        @Override // androidx.emoji2.text.f.e
        public void a(Throwable th) {
            SwitchCompat switchCompat = this.f529a.get();
            if (switchCompat != null) {
                switchCompat.j();
            }
        }

        @Override // androidx.emoji2.text.f.e
        public void b() {
            SwitchCompat switchCompat = this.f529a.get();
            if (switchCompat != null) {
                switchCompat.j();
            }
        }
    }

    public SwitchCompat(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, b.a.a.P);
    }

    private void a(boolean z) {
        ObjectAnimator objectAnimatorOfFloat = ObjectAnimator.ofFloat(this, f521b, z ? 1.0f : 0.0f);
        this.P = objectAnimatorOfFloat;
        objectAnimatorOfFloat.setDuration(250L);
        if (Build.VERSION.SDK_INT >= 18) {
            this.P.setAutoCancel(true);
        }
        this.P.start();
    }

    private void b() {
        Drawable drawable = this.f523d;
        if (drawable != null) {
            if (this.f526g || this.f527h) {
                Drawable drawableMutate = androidx.core.graphics.drawable.a.r(drawable).mutate();
                this.f523d = drawableMutate;
                if (this.f526g) {
                    androidx.core.graphics.drawable.a.o(drawableMutate, this.f524e);
                }
                if (this.f527h) {
                    androidx.core.graphics.drawable.a.p(this.f523d, this.f525f);
                }
                if (this.f523d.isStateful()) {
                    this.f523d.setState(getDrawableState());
                }
            }
        }
    }

    private void c() {
        Drawable drawable = this.f528i;
        if (drawable != null) {
            if (this.l || this.m) {
                Drawable drawableMutate = androidx.core.graphics.drawable.a.r(drawable).mutate();
                this.f528i = drawableMutate;
                if (this.l) {
                    androidx.core.graphics.drawable.a.o(drawableMutate, this.j);
                }
                if (this.m) {
                    androidx.core.graphics.drawable.a.p(this.f528i, this.k);
                }
                if (this.f528i.isStateful()) {
                    this.f528i.setState(getDrawableState());
                }
            }
        }
    }

    private void d() {
        ObjectAnimator objectAnimator = this.P;
        if (objectAnimator != null) {
            objectAnimator.cancel();
        }
    }

    private void e(MotionEvent motionEvent) {
        MotionEvent motionEventObtain = MotionEvent.obtain(motionEvent);
        motionEventObtain.setAction(3);
        super.onTouchEvent(motionEventObtain);
        motionEventObtain.recycle();
    }

    private static float f(float f2, float f3, float f4) {
        if (f2 < f3) {
            return f3;
        }
        return f2 > f4 ? f4 : f2;
    }

    private CharSequence g(CharSequence charSequence) {
        TransformationMethod transformationMethodF = getEmojiTextViewHelper().f(this.O);
        return transformationMethodF != null ? transformationMethodF.getTransformation(charSequence, this) : charSequence;
    }

    private n getEmojiTextViewHelper() {
        if (this.R == null) {
            this.R = new n(this);
        }
        return this.R;
    }

    private boolean getTargetCheckedState() {
        return this.C > 0.5f;
    }

    private int getThumbOffset() {
        return (int) (((h1.b(this) ? 1.0f - this.C : this.C) * getThumbScrollRange()) + 0.5f);
    }

    private int getThumbScrollRange() {
        Drawable drawable = this.f528i;
        if (drawable == null) {
            return 0;
        }
        Rect rect = this.T;
        drawable.getPadding(rect);
        Drawable drawable2 = this.f523d;
        Rect rectD = drawable2 != null ? i0.d(drawable2) : i0.f692c;
        return ((((this.D - this.F) - rect.left) - rect.right) - rectD.left) - rectD.right;
    }

    private boolean h(float f2, float f3) {
        if (this.f523d == null) {
            return false;
        }
        int thumbOffset = getThumbOffset();
        this.f523d.getPadding(this.T);
        int i2 = this.H;
        int i3 = this.x;
        int i4 = i2 - i3;
        int i5 = (this.G + thumbOffset) - i3;
        int i6 = this.F + i5;
        Rect rect = this.T;
        return f2 > ((float) i5) && f2 < ((float) (((i6 + rect.left) + rect.right) + i3)) && f3 > ((float) i4) && f3 < ((float) (this.J + i3));
    }

    private Layout i(CharSequence charSequence) {
        TextPaint textPaint = this.K;
        return new StaticLayout(charSequence, textPaint, charSequence != null ? (int) Math.ceil(Layout.getDesiredWidth(charSequence, textPaint)) : 0, Layout.Alignment.ALIGN_NORMAL, 1.0f, 0.0f, true);
    }

    private void k() {
        if (Build.VERSION.SDK_INT >= 30) {
            CharSequence string = this.t;
            if (string == null) {
                string = getResources().getString(b.a.h.f2486b);
            }
            b.g.l.b0.H0(this, string);
        }
    }

    private void l() {
        if (Build.VERSION.SDK_INT >= 30) {
            CharSequence string = this.r;
            if (string == null) {
                string = getResources().getString(b.a.h.f2487c);
            }
            b.g.l.b0.H0(this, string);
        }
    }

    private void o(int i2, int i3) {
        Typeface typeface;
        if (i2 == 1) {
            typeface = Typeface.SANS_SERIF;
        } else if (i2 != 2) {
            typeface = i2 != 3 ? null : Typeface.MONOSPACE;
        } else {
            typeface = Typeface.SERIF;
        }
        n(typeface, i3);
    }

    private void p() {
        if (this.S == null && this.R.b() && androidx.emoji2.text.f.h()) {
            androidx.emoji2.text.f fVarB = androidx.emoji2.text.f.b();
            int iD = fVarB.d();
            if (iD == 3 || iD == 0) {
                b bVar = new b(this);
                this.S = bVar;
                fVarB.s(bVar);
            }
        }
    }

    private void q(MotionEvent motionEvent) {
        this.w = 0;
        boolean targetCheckedState = true;
        boolean z = motionEvent.getAction() == 1 && isEnabled();
        boolean zIsChecked = isChecked();
        if (z) {
            this.A.computeCurrentVelocity(1000);
            float xVelocity = this.A.getXVelocity();
            if (Math.abs(xVelocity) <= this.B) {
                targetCheckedState = getTargetCheckedState();
            } else if (!h1.b(this) ? xVelocity <= 0.0f : xVelocity >= 0.0f) {
                targetCheckedState = false;
            }
        } else {
            targetCheckedState = zIsChecked;
        }
        if (targetCheckedState != zIsChecked) {
            playSoundEffect(0);
        }
        setChecked(targetCheckedState);
        e(motionEvent);
    }

    private void setTextOffInternal(CharSequence charSequence) {
        this.t = charSequence;
        this.u = g(charSequence);
        this.N = null;
        if (this.v) {
            p();
        }
    }

    private void setTextOnInternal(CharSequence charSequence) {
        this.r = charSequence;
        this.s = g(charSequence);
        this.M = null;
        if (this.v) {
            p();
        }
    }

    @Override // android.view.View
    public void draw(Canvas canvas) {
        int i2;
        int i3;
        Rect rect = this.T;
        int i4 = this.G;
        int i5 = this.H;
        int i6 = this.I;
        int i7 = this.J;
        int thumbOffset = getThumbOffset() + i4;
        Drawable drawable = this.f523d;
        Rect rectD = drawable != null ? i0.d(drawable) : i0.f692c;
        Drawable drawable2 = this.f528i;
        if (drawable2 != null) {
            drawable2.getPadding(rect);
            int i8 = rect.left;
            thumbOffset += i8;
            if (rectD != null) {
                int i9 = rectD.left;
                if (i9 > i8) {
                    i4 += i9 - i8;
                }
                int i10 = rectD.top;
                int i11 = rect.top;
                i2 = i10 > i11 ? (i10 - i11) + i5 : i5;
                int i12 = rectD.right;
                int i13 = rect.right;
                if (i12 > i13) {
                    i6 -= i12 - i13;
                }
                int i14 = rectD.bottom;
                int i15 = rect.bottom;
                if (i14 > i15) {
                    i3 = i7 - (i14 - i15);
                }
                this.f528i.setBounds(i4, i2, i6, i3);
            } else {
                i2 = i5;
            }
            i3 = i7;
            this.f528i.setBounds(i4, i2, i6, i3);
        }
        Drawable drawable3 = this.f523d;
        if (drawable3 != null) {
            drawable3.getPadding(rect);
            int i16 = thumbOffset - rect.left;
            int i17 = thumbOffset + this.F + rect.right;
            this.f523d.setBounds(i16, i5, i17, i7);
            Drawable background = getBackground();
            if (background != null) {
                androidx.core.graphics.drawable.a.l(background, i16, i5, i17, i7);
            }
        }
        super.draw(canvas);
    }

    @Override // android.widget.CompoundButton, android.widget.TextView, android.view.View
    public void drawableHotspotChanged(float f2, float f3) {
        if (Build.VERSION.SDK_INT >= 21) {
            super.drawableHotspotChanged(f2, f3);
        }
        Drawable drawable = this.f523d;
        if (drawable != null) {
            androidx.core.graphics.drawable.a.k(drawable, f2, f3);
        }
        Drawable drawable2 = this.f528i;
        if (drawable2 != null) {
            androidx.core.graphics.drawable.a.k(drawable2, f2, f3);
        }
    }

    @Override // android.widget.CompoundButton, android.widget.TextView, android.view.View
    protected void drawableStateChanged() {
        super.drawableStateChanged();
        int[] drawableState = getDrawableState();
        Drawable drawable = this.f523d;
        boolean state = false;
        if (drawable != null && drawable.isStateful()) {
            state = false | drawable.setState(drawableState);
        }
        Drawable drawable2 = this.f528i;
        if (drawable2 != null && drawable2.isStateful()) {
            state |= drawable2.setState(drawableState);
        }
        if (state) {
            invalidate();
        }
    }

    @Override // android.widget.CompoundButton, android.widget.TextView
    public int getCompoundPaddingLeft() {
        if (!h1.b(this)) {
            return super.getCompoundPaddingLeft();
        }
        int compoundPaddingLeft = super.getCompoundPaddingLeft() + this.D;
        return !TextUtils.isEmpty(getText()) ? compoundPaddingLeft + this.p : compoundPaddingLeft;
    }

    @Override // android.widget.CompoundButton, android.widget.TextView
    public int getCompoundPaddingRight() {
        if (h1.b(this)) {
            return super.getCompoundPaddingRight();
        }
        int compoundPaddingRight = super.getCompoundPaddingRight() + this.D;
        return !TextUtils.isEmpty(getText()) ? compoundPaddingRight + this.p : compoundPaddingRight;
    }

    @Override // android.widget.TextView
    public ActionMode.Callback getCustomSelectionActionModeCallback() {
        return androidx.core.widget.j.s(super.getCustomSelectionActionModeCallback());
    }

    public boolean getShowText() {
        return this.v;
    }

    public boolean getSplitTrack() {
        return this.q;
    }

    public int getSwitchMinWidth() {
        return this.o;
    }

    public int getSwitchPadding() {
        return this.p;
    }

    public CharSequence getTextOff() {
        return this.t;
    }

    public CharSequence getTextOn() {
        return this.r;
    }

    public Drawable getThumbDrawable() {
        return this.f523d;
    }

    public int getThumbTextPadding() {
        return this.n;
    }

    public ColorStateList getThumbTintList() {
        return this.f524e;
    }

    public PorterDuff.Mode getThumbTintMode() {
        return this.f525f;
    }

    public Drawable getTrackDrawable() {
        return this.f528i;
    }

    public ColorStateList getTrackTintList() {
        return this.j;
    }

    public PorterDuff.Mode getTrackTintMode() {
        return this.k;
    }

    void j() {
        setTextOnInternal(this.r);
        setTextOffInternal(this.t);
        requestLayout();
    }

    @Override // android.widget.CompoundButton, android.widget.TextView, android.view.View
    public void jumpDrawablesToCurrentState() {
        super.jumpDrawablesToCurrentState();
        Drawable drawable = this.f523d;
        if (drawable != null) {
            drawable.jumpToCurrentState();
        }
        Drawable drawable2 = this.f528i;
        if (drawable2 != null) {
            drawable2.jumpToCurrentState();
        }
        ObjectAnimator objectAnimator = this.P;
        if (objectAnimator == null || !objectAnimator.isStarted()) {
            return;
        }
        this.P.end();
        this.P = null;
    }

    public void m(Context context, int i2) {
        b1 b1VarT = b1.t(context, i2, b.a.j.a3);
        ColorStateList colorStateListC = b1VarT.c(b.a.j.e3);
        if (colorStateListC != null) {
            this.L = colorStateListC;
        } else {
            this.L = getTextColors();
        }
        int iF = b1VarT.f(b.a.j.b3, 0);
        if (iF != 0) {
            float f2 = iF;
            if (f2 != this.K.getTextSize()) {
                this.K.setTextSize(f2);
                requestLayout();
            }
        }
        o(b1VarT.k(b.a.j.c3, -1), b1VarT.k(b.a.j.d3, -1));
        if (b1VarT.a(b.a.j.l3, false)) {
            this.O = new b.a.n.a(getContext());
        } else {
            this.O = null;
        }
        setTextOnInternal(this.r);
        setTextOffInternal(this.t);
        b1VarT.w();
    }

    public void n(Typeface typeface, int i2) {
        if (i2 <= 0) {
            this.K.setFakeBoldText(false);
            this.K.setTextSkewX(0.0f);
            setSwitchTypeface(typeface);
        } else {
            Typeface typefaceDefaultFromStyle = typeface == null ? Typeface.defaultFromStyle(i2) : Typeface.create(typeface, i2);
            setSwitchTypeface(typefaceDefaultFromStyle);
            int style = ((typefaceDefaultFromStyle != null ? typefaceDefaultFromStyle.getStyle() : 0) ^ (-1)) & i2;
            this.K.setFakeBoldText((style & 1) != 0);
            this.K.setTextSkewX((style & 2) != 0 ? -0.25f : 0.0f);
        }
    }

    @Override // android.widget.CompoundButton, android.widget.TextView, android.view.View
    protected int[] onCreateDrawableState(int i2) {
        int[] iArrOnCreateDrawableState = super.onCreateDrawableState(i2 + 1);
        if (isChecked()) {
            CompoundButton.mergeDrawableStates(iArrOnCreateDrawableState, f522c);
        }
        return iArrOnCreateDrawableState;
    }

    @Override // android.widget.CompoundButton, android.widget.TextView, android.view.View
    protected void onDraw(Canvas canvas) {
        int width;
        super.onDraw(canvas);
        Rect rect = this.T;
        Drawable drawable = this.f528i;
        if (drawable != null) {
            drawable.getPadding(rect);
        } else {
            rect.setEmpty();
        }
        int i2 = this.H;
        int i3 = this.J;
        int i4 = i2 + rect.top;
        int i5 = i3 - rect.bottom;
        Drawable drawable2 = this.f523d;
        if (drawable != null) {
            if (!this.q || drawable2 == null) {
                drawable.draw(canvas);
            } else {
                Rect rectD = i0.d(drawable2);
                drawable2.copyBounds(rect);
                rect.left += rectD.left;
                rect.right -= rectD.right;
                int iSave = canvas.save();
                canvas.clipRect(rect, Region.Op.DIFFERENCE);
                drawable.draw(canvas);
                canvas.restoreToCount(iSave);
            }
        }
        int iSave2 = canvas.save();
        if (drawable2 != null) {
            drawable2.draw(canvas);
        }
        Layout layout = getTargetCheckedState() ? this.M : this.N;
        if (layout != null) {
            int[] drawableState = getDrawableState();
            ColorStateList colorStateList = this.L;
            if (colorStateList != null) {
                this.K.setColor(colorStateList.getColorForState(drawableState, 0));
            }
            this.K.drawableState = drawableState;
            if (drawable2 != null) {
                Rect bounds = drawable2.getBounds();
                width = bounds.left + bounds.right;
            } else {
                width = getWidth();
            }
            canvas.translate((width / 2) - (layout.getWidth() / 2), ((i4 + i5) / 2) - (layout.getHeight() / 2));
            layout.draw(canvas);
        }
        canvas.restoreToCount(iSave2);
    }

    @Override // android.view.View
    public void onInitializeAccessibilityEvent(AccessibilityEvent accessibilityEvent) {
        super.onInitializeAccessibilityEvent(accessibilityEvent);
        accessibilityEvent.setClassName("android.widget.Switch");
    }

    @Override // android.view.View
    public void onInitializeAccessibilityNodeInfo(AccessibilityNodeInfo accessibilityNodeInfo) {
        super.onInitializeAccessibilityNodeInfo(accessibilityNodeInfo);
        accessibilityNodeInfo.setClassName("android.widget.Switch");
        if (Build.VERSION.SDK_INT < 30) {
            CharSequence charSequence = isChecked() ? this.r : this.t;
            if (TextUtils.isEmpty(charSequence)) {
                return;
            }
            CharSequence text = accessibilityNodeInfo.getText();
            if (TextUtils.isEmpty(text)) {
                accessibilityNodeInfo.setText(charSequence);
                return;
            }
            StringBuilder sb = new StringBuilder();
            sb.append(text);
            sb.append(' ');
            sb.append(charSequence);
            accessibilityNodeInfo.setText(sb);
        }
    }

    @Override // android.widget.TextView, android.view.View
    protected void onLayout(boolean z, int i2, int i3, int i4, int i5) {
        int iMax;
        int width;
        int paddingLeft;
        int i6;
        int paddingTop;
        int height;
        super.onLayout(z, i2, i3, i4, i5);
        int iMax2 = 0;
        if (this.f523d != null) {
            Rect rect = this.T;
            Drawable drawable = this.f528i;
            if (drawable != null) {
                drawable.getPadding(rect);
            } else {
                rect.setEmpty();
            }
            Rect rectD = i0.d(this.f523d);
            iMax = Math.max(0, rectD.left - rect.left);
            iMax2 = Math.max(0, rectD.right - rect.right);
        } else {
            iMax = 0;
        }
        if (h1.b(this)) {
            paddingLeft = getPaddingLeft() + iMax;
            width = ((this.D + paddingLeft) - iMax) - iMax2;
        } else {
            width = (getWidth() - getPaddingRight()) - iMax2;
            paddingLeft = (width - this.D) + iMax + iMax2;
        }
        int gravity = getGravity() & 112;
        if (gravity != 16) {
            if (gravity != 80) {
                paddingTop = getPaddingTop();
                i6 = this.E;
            } else {
                height = getHeight() - getPaddingBottom();
                paddingTop = height - this.E;
            }
            this.G = paddingLeft;
            this.H = paddingTop;
            this.J = height;
            this.I = width;
        }
        int paddingTop2 = ((getPaddingTop() + getHeight()) - getPaddingBottom()) / 2;
        i6 = this.E;
        paddingTop = paddingTop2 - (i6 / 2);
        height = i6 + paddingTop;
        this.G = paddingLeft;
        this.H = paddingTop;
        this.J = height;
        this.I = width;
    }

    @Override // android.widget.TextView, android.view.View
    public void onMeasure(int i2, int i3) {
        int intrinsicWidth;
        int intrinsicHeight;
        if (this.v) {
            if (this.M == null) {
                this.M = i(this.s);
            }
            if (this.N == null) {
                this.N = i(this.u);
            }
        }
        Rect rect = this.T;
        Drawable drawable = this.f523d;
        int intrinsicHeight2 = 0;
        if (drawable != null) {
            drawable.getPadding(rect);
            intrinsicWidth = (this.f523d.getIntrinsicWidth() - rect.left) - rect.right;
            intrinsicHeight = this.f523d.getIntrinsicHeight();
        } else {
            intrinsicWidth = 0;
            intrinsicHeight = 0;
        }
        this.F = Math.max(this.v ? Math.max(this.M.getWidth(), this.N.getWidth()) + (this.n * 2) : 0, intrinsicWidth);
        Drawable drawable2 = this.f528i;
        if (drawable2 != null) {
            drawable2.getPadding(rect);
            intrinsicHeight2 = this.f528i.getIntrinsicHeight();
        } else {
            rect.setEmpty();
        }
        int iMax = rect.left;
        int iMax2 = rect.right;
        Drawable drawable3 = this.f523d;
        if (drawable3 != null) {
            Rect rectD = i0.d(drawable3);
            iMax = Math.max(iMax, rectD.left);
            iMax2 = Math.max(iMax2, rectD.right);
        }
        int iMax3 = Math.max(this.o, (this.F * 2) + iMax + iMax2);
        int iMax4 = Math.max(intrinsicHeight2, intrinsicHeight);
        this.D = iMax3;
        this.E = iMax4;
        super.onMeasure(i2, i3);
        if (getMeasuredHeight() < iMax4) {
            setMeasuredDimension(getMeasuredWidthAndState(), iMax4);
        }
    }

    @Override // android.view.View
    public void onPopulateAccessibilityEvent(AccessibilityEvent accessibilityEvent) {
        super.onPopulateAccessibilityEvent(accessibilityEvent);
        CharSequence charSequence = isChecked() ? this.r : this.t;
        if (charSequence != null) {
            accessibilityEvent.getText().add(charSequence);
        }
    }

    /* JADX WARN: Code duplicated, block: B:34:0x008b  */
    /* JADX WARN: Code duplicated, block: B:36:0x008f  */
    /* JADX WARN: Code duplicated, block: B:38:0x0096  */
    @Override // android.widget.TextView, android.view.View
    public boolean onTouchEvent(MotionEvent motionEvent) {
        float f2;
        this.A.addMovement(motionEvent);
        int actionMasked = motionEvent.getActionMasked();
        if (actionMasked == 0) {
            float x = motionEvent.getX();
            float y = motionEvent.getY();
            if (isEnabled() && h(x, y)) {
                this.w = 1;
                this.y = x;
                this.z = y;
            }
        } else if (actionMasked == 1) {
            if (this.w == 2) {
                q(motionEvent);
                super.onTouchEvent(motionEvent);
                return true;
            }
            this.w = 0;
            this.A.clear();
        } else if (actionMasked == 2) {
            int i2 = this.w;
            if (i2 == 1) {
                float x2 = motionEvent.getX();
                float y2 = motionEvent.getY();
                if (Math.abs(x2 - this.y) > this.x || Math.abs(y2 - this.z) > this.x) {
                    this.w = 2;
                    getParent().requestDisallowInterceptTouchEvent(true);
                    this.y = x2;
                    this.z = y2;
                    return true;
                }
            } else if (i2 == 2) {
                float x3 = motionEvent.getX();
                int thumbScrollRange = getThumbScrollRange();
                float f3 = x3 - this.y;
                if (thumbScrollRange != 0) {
                    f2 = f3 / thumbScrollRange;
                } else {
                    f2 = f3 > 0.0f ? 1.0f : -1.0f;
                }
                if (h1.b(this)) {
                    f2 = -f2;
                }
                float f4 = f(this.C + f2, 0.0f, 1.0f);
                if (f4 != this.C) {
                    this.y = x3;
                    setThumbPosition(f4);
                }
                return true;
            }
        } else if (actionMasked == 3) {
            if (this.w == 2) {
                q(motionEvent);
                super.onTouchEvent(motionEvent);
                return true;
            }
            this.w = 0;
            this.A.clear();
        }
        return super.onTouchEvent(motionEvent);
    }

    @Override // android.widget.TextView
    public void setAllCaps(boolean z) {
        super.setAllCaps(z);
        getEmojiTextViewHelper().d(z);
    }

    @Override // android.widget.CompoundButton, android.widget.Checkable
    public void setChecked(boolean z) {
        super.setChecked(z);
        boolean zIsChecked = isChecked();
        if (zIsChecked) {
            l();
        } else {
            k();
        }
        if (getWindowToken() != null && b.g.l.b0.U(this)) {
            a(zIsChecked);
        } else {
            d();
            setThumbPosition(zIsChecked ? 1.0f : 0.0f);
        }
    }

    @Override // android.widget.TextView
    public void setCustomSelectionActionModeCallback(ActionMode.Callback callback) {
        super.setCustomSelectionActionModeCallback(androidx.core.widget.j.t(this, callback));
    }

    public void setEmojiCompatEnabled(boolean z) {
        getEmojiTextViewHelper().e(z);
        setTextOnInternal(this.r);
        setTextOffInternal(this.t);
        requestLayout();
    }

    @Override // android.widget.TextView
    public void setFilters(InputFilter[] inputFilterArr) {
        super.setFilters(getEmojiTextViewHelper().a(inputFilterArr));
    }

    public void setShowText(boolean z) {
        if (this.v != z) {
            this.v = z;
            requestLayout();
            if (z) {
                p();
            }
        }
    }

    public void setSplitTrack(boolean z) {
        this.q = z;
        invalidate();
    }

    public void setSwitchMinWidth(int i2) {
        this.o = i2;
        requestLayout();
    }

    public void setSwitchPadding(int i2) {
        this.p = i2;
        requestLayout();
    }

    public void setSwitchTypeface(Typeface typeface) {
        if ((this.K.getTypeface() == null || this.K.getTypeface().equals(typeface)) && (this.K.getTypeface() != null || typeface == null)) {
            return;
        }
        this.K.setTypeface(typeface);
        requestLayout();
        invalidate();
    }

    public void setTextOff(CharSequence charSequence) {
        setTextOffInternal(charSequence);
        requestLayout();
        if (isChecked()) {
            return;
        }
        k();
    }

    public void setTextOn(CharSequence charSequence) {
        setTextOnInternal(charSequence);
        requestLayout();
        if (isChecked()) {
            l();
        }
    }

    public void setThumbDrawable(Drawable drawable) {
        Drawable drawable2 = this.f523d;
        if (drawable2 != null) {
            drawable2.setCallback(null);
        }
        this.f523d = drawable;
        if (drawable != null) {
            drawable.setCallback(this);
        }
        requestLayout();
    }

    void setThumbPosition(float f2) {
        this.C = f2;
        invalidate();
    }

    public void setThumbResource(int i2) {
        setThumbDrawable(b.a.k.a.a.b(getContext(), i2));
    }

    public void setThumbTextPadding(int i2) {
        this.n = i2;
        requestLayout();
    }

    public void setThumbTintList(ColorStateList colorStateList) {
        this.f524e = colorStateList;
        this.f526g = true;
        b();
    }

    public void setThumbTintMode(PorterDuff.Mode mode) {
        this.f525f = mode;
        this.f527h = true;
        b();
    }

    public void setTrackDrawable(Drawable drawable) {
        Drawable drawable2 = this.f528i;
        if (drawable2 != null) {
            drawable2.setCallback(null);
        }
        this.f528i = drawable;
        if (drawable != null) {
            drawable.setCallback(this);
        }
        requestLayout();
    }

    public void setTrackResource(int i2) {
        setTrackDrawable(b.a.k.a.a.b(getContext(), i2));
    }

    public void setTrackTintList(ColorStateList colorStateList) {
        this.j = colorStateList;
        this.l = true;
        c();
    }

    public void setTrackTintMode(PorterDuff.Mode mode) {
        this.k = mode;
        this.m = true;
        c();
    }

    @Override // android.widget.CompoundButton, android.widget.Checkable
    public void toggle() {
        setChecked(!isChecked());
    }

    @Override // android.widget.CompoundButton, android.widget.TextView, android.view.View
    protected boolean verifyDrawable(Drawable drawable) {
        return super.verifyDrawable(drawable) || drawable == this.f523d || drawable == this.f528i;
    }

    public SwitchCompat(Context context, AttributeSet attributeSet, int i2) {
        super(context, attributeSet, i2);
        this.f524e = null;
        this.f525f = null;
        this.f526g = false;
        this.f527h = false;
        this.j = null;
        this.k = null;
        this.l = false;
        this.m = false;
        this.A = VelocityTracker.obtain();
        this.T = new Rect();
        w0.a(this, getContext());
        TextPaint textPaint = new TextPaint(1);
        this.K = textPaint;
        textPaint.density = getResources().getDisplayMetrics().density;
        int[] iArr = b.a.j.L2;
        b1 b1VarV = b1.v(context, attributeSet, iArr, i2, 0);
        b.g.l.b0.o0(this, context, iArr, attributeSet, b1VarV.r(), i2, 0);
        Drawable drawableG = b1VarV.g(b.a.j.O2);
        this.f523d = drawableG;
        if (drawableG != null) {
            drawableG.setCallback(this);
        }
        Drawable drawableG2 = b1VarV.g(b.a.j.X2);
        this.f528i = drawableG2;
        if (drawableG2 != null) {
            drawableG2.setCallback(this);
        }
        setTextOnInternal(b1VarV.p(b.a.j.M2));
        setTextOffInternal(b1VarV.p(b.a.j.N2));
        this.v = b1VarV.a(b.a.j.P2, true);
        this.n = b1VarV.f(b.a.j.U2, 0);
        this.o = b1VarV.f(b.a.j.R2, 0);
        this.p = b1VarV.f(b.a.j.S2, 0);
        this.q = b1VarV.a(b.a.j.Q2, false);
        ColorStateList colorStateListC = b1VarV.c(b.a.j.V2);
        if (colorStateListC != null) {
            this.f524e = colorStateListC;
            this.f526g = true;
        }
        PorterDuff.Mode modeE = i0.e(b1VarV.k(b.a.j.W2, -1), null);
        if (this.f525f != modeE) {
            this.f525f = modeE;
            this.f527h = true;
        }
        if (this.f526g || this.f527h) {
            b();
        }
        ColorStateList colorStateListC2 = b1VarV.c(b.a.j.Y2);
        if (colorStateListC2 != null) {
            this.j = colorStateListC2;
            this.l = true;
        }
        PorterDuff.Mode modeE2 = i0.e(b1VarV.k(b.a.j.Z2, -1), null);
        if (this.k != modeE2) {
            this.k = modeE2;
            this.m = true;
        }
        if (this.l || this.m) {
            c();
        }
        int iN = b1VarV.n(b.a.j.T2, 0);
        if (iN != 0) {
            m(context, iN);
        }
        c0 c0Var = new c0(this);
        this.Q = c0Var;
        c0Var.m(attributeSet, i2);
        b1VarV.w();
        ViewConfiguration viewConfiguration = ViewConfiguration.get(context);
        this.x = viewConfiguration.getScaledTouchSlop();
        this.B = viewConfiguration.getScaledMinimumFlingVelocity();
        getEmojiTextViewHelper().c(attributeSet, i2);
        refreshDrawableState();
        setChecked(isChecked());
    }
}
