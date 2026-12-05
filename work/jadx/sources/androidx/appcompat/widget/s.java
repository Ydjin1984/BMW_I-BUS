package androidx.appcompat.widget;

import android.R;
import android.content.Context;
import android.content.res.ColorStateList;
import android.graphics.PorterDuff;
import android.graphics.drawable.Drawable;
import android.text.method.KeyListener;
import android.util.AttributeSet;
import android.view.inputmethod.EditorInfo;
import android.view.inputmethod.InputConnection;
import android.widget.MultiAutoCompleteTextView;

/* JADX INFO: compiled from: AppCompatMultiAutoCompleteTextView.java */
/* JADX INFO: loaded from: classes.dex */
public class s extends MultiAutoCompleteTextView implements b.g.l.a0 {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final int[] f794b = {R.attr.popupBackground};

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final f f795c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private final c0 f796d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private final m f797e;

    public s(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, b.a.a.p);
    }

    @Override // android.widget.TextView, android.view.View
    protected void drawableStateChanged() {
        super.drawableStateChanged();
        f fVar = this.f795c;
        if (fVar != null) {
            fVar.b();
        }
        c0 c0Var = this.f796d;
        if (c0Var != null) {
            c0Var.b();
        }
    }

    @Override // b.g.l.a0
    public ColorStateList getSupportBackgroundTintList() {
        f fVar = this.f795c;
        if (fVar != null) {
            return fVar.c();
        }
        return null;
    }

    @Override // b.g.l.a0
    public PorterDuff.Mode getSupportBackgroundTintMode() {
        f fVar = this.f795c;
        if (fVar != null) {
            return fVar.d();
        }
        return null;
    }

    @Override // android.widget.TextView, android.view.View
    public InputConnection onCreateInputConnection(EditorInfo editorInfo) {
        return this.f797e.d(o.a(super.onCreateInputConnection(editorInfo), editorInfo, this), editorInfo);
    }

    @Override // android.view.View
    public void setBackgroundDrawable(Drawable drawable) {
        super.setBackgroundDrawable(drawable);
        f fVar = this.f795c;
        if (fVar != null) {
            fVar.f(drawable);
        }
    }

    @Override // android.view.View
    public void setBackgroundResource(int i2) {
        super.setBackgroundResource(i2);
        f fVar = this.f795c;
        if (fVar != null) {
            fVar.g(i2);
        }
    }

    @Override // android.widget.AutoCompleteTextView
    public void setDropDownBackgroundResource(int i2) {
        setDropDownBackgroundDrawable(b.a.k.a.a.b(getContext(), i2));
    }

    public void setEmojiCompatEnabled(boolean z) {
        this.f797e.e(z);
    }

    @Override // android.widget.TextView
    public void setKeyListener(KeyListener keyListener) {
        super.setKeyListener(this.f797e.a(keyListener));
    }

    @Override // b.g.l.a0
    public void setSupportBackgroundTintList(ColorStateList colorStateList) {
        f fVar = this.f795c;
        if (fVar != null) {
            fVar.i(colorStateList);
        }
    }

    @Override // b.g.l.a0
    public void setSupportBackgroundTintMode(PorterDuff.Mode mode) {
        f fVar = this.f795c;
        if (fVar != null) {
            fVar.j(mode);
        }
    }

    @Override // android.widget.TextView
    public void setTextAppearance(Context context, int i2) {
        super.setTextAppearance(context, i2);
        c0 c0Var = this.f796d;
        if (c0Var != null) {
            c0Var.q(context, i2);
        }
    }

    public s(Context context, AttributeSet attributeSet, int i2) {
        super(y0.b(context), attributeSet, i2);
        w0.a(this, getContext());
        b1 b1VarV = b1.v(getContext(), attributeSet, f794b, i2, 0);
        if (b1VarV.s(0)) {
            setDropDownBackgroundDrawable(b1VarV.g(0));
        }
        b1VarV.w();
        f fVar = new f(this);
        this.f795c = fVar;
        fVar.e(attributeSet, i2);
        c0 c0Var = new c0(this);
        this.f796d = c0Var;
        c0Var.m(attributeSet, i2);
        c0Var.b();
        m mVar = new m(this);
        this.f797e = mVar;
        mVar.c(attributeSet, i2);
        mVar.b();
    }
}
