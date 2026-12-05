package androidx.appcompat.widget;

import android.content.Context;
import android.content.res.ColorStateList;
import android.graphics.PorterDuff;
import android.graphics.drawable.Drawable;
import android.os.Build;
import android.text.Editable;
import android.text.method.KeyListener;
import android.util.AttributeSet;
import android.view.ActionMode;
import android.view.DragEvent;
import android.view.inputmethod.EditorInfo;
import android.view.inputmethod.InputConnection;
import android.view.textclassifier.TextClassifier;
import android.widget.EditText;

/* JADX INFO: compiled from: AppCompatEditText.java */
/* JADX INFO: loaded from: classes.dex */
public class l extends EditText implements b.g.l.a0, b.g.l.x {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final f f724b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final c0 f725c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private final b0 f726d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private final androidx.core.widget.k f727e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private final m f728f;

    public l(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, b.a.a.D);
    }

    @Override // b.g.l.x
    public b.g.l.f a(b.g.l.f fVar) {
        return this.f727e.a(this, fVar);
    }

    @Override // android.widget.TextView, android.view.View
    protected void drawableStateChanged() {
        super.drawableStateChanged();
        f fVar = this.f724b;
        if (fVar != null) {
            fVar.b();
        }
        c0 c0Var = this.f725c;
        if (c0Var != null) {
            c0Var.b();
        }
    }

    @Override // android.widget.TextView
    public ActionMode.Callback getCustomSelectionActionModeCallback() {
        return androidx.core.widget.j.s(super.getCustomSelectionActionModeCallback());
    }

    @Override // b.g.l.a0
    public ColorStateList getSupportBackgroundTintList() {
        f fVar = this.f724b;
        if (fVar != null) {
            return fVar.c();
        }
        return null;
    }

    @Override // b.g.l.a0
    public PorterDuff.Mode getSupportBackgroundTintMode() {
        f fVar = this.f724b;
        if (fVar != null) {
            return fVar.d();
        }
        return null;
    }

    @Override // android.widget.TextView
    public TextClassifier getTextClassifier() {
        b0 b0Var;
        return (Build.VERSION.SDK_INT >= 28 || (b0Var = this.f726d) == null) ? super.getTextClassifier() : b0Var.a();
    }

    @Override // android.widget.TextView, android.view.View
    public InputConnection onCreateInputConnection(EditorInfo editorInfo) {
        String[] strArrG;
        InputConnection inputConnectionOnCreateInputConnection = super.onCreateInputConnection(editorInfo);
        this.f725c.r(this, inputConnectionOnCreateInputConnection, editorInfo);
        InputConnection inputConnectionA = o.a(inputConnectionOnCreateInputConnection, editorInfo, this);
        if (inputConnectionA != null && Build.VERSION.SDK_INT <= 30 && (strArrG = b.g.l.b0.G(this)) != null) {
            b.g.l.l0.b.d(editorInfo, strArrG);
            inputConnectionA = b.g.l.l0.c.b(this, inputConnectionA, editorInfo);
        }
        return this.f728f.d(inputConnectionA, editorInfo);
    }

    @Override // android.widget.TextView, android.view.View
    public boolean onDragEvent(DragEvent dragEvent) {
        if (x.a(this, dragEvent)) {
            return true;
        }
        return super.onDragEvent(dragEvent);
    }

    @Override // android.widget.EditText, android.widget.TextView
    public boolean onTextContextMenuItem(int i2) {
        if (x.b(this, i2)) {
            return true;
        }
        return super.onTextContextMenuItem(i2);
    }

    @Override // android.view.View
    public void setBackgroundDrawable(Drawable drawable) {
        super.setBackgroundDrawable(drawable);
        f fVar = this.f724b;
        if (fVar != null) {
            fVar.f(drawable);
        }
    }

    @Override // android.view.View
    public void setBackgroundResource(int i2) {
        super.setBackgroundResource(i2);
        f fVar = this.f724b;
        if (fVar != null) {
            fVar.g(i2);
        }
    }

    @Override // android.widget.TextView
    public void setCustomSelectionActionModeCallback(ActionMode.Callback callback) {
        super.setCustomSelectionActionModeCallback(androidx.core.widget.j.t(this, callback));
    }

    public void setEmojiCompatEnabled(boolean z) {
        this.f728f.e(z);
    }

    @Override // android.widget.TextView
    public void setKeyListener(KeyListener keyListener) {
        super.setKeyListener(this.f728f.a(keyListener));
    }

    @Override // b.g.l.a0
    public void setSupportBackgroundTintList(ColorStateList colorStateList) {
        f fVar = this.f724b;
        if (fVar != null) {
            fVar.i(colorStateList);
        }
    }

    @Override // b.g.l.a0
    public void setSupportBackgroundTintMode(PorterDuff.Mode mode) {
        f fVar = this.f724b;
        if (fVar != null) {
            fVar.j(mode);
        }
    }

    @Override // android.widget.TextView
    public void setTextAppearance(Context context, int i2) {
        super.setTextAppearance(context, i2);
        c0 c0Var = this.f725c;
        if (c0Var != null) {
            c0Var.q(context, i2);
        }
    }

    @Override // android.widget.TextView
    public void setTextClassifier(TextClassifier textClassifier) {
        b0 b0Var;
        if (Build.VERSION.SDK_INT >= 28 || (b0Var = this.f726d) == null) {
            super.setTextClassifier(textClassifier);
        } else {
            b0Var.b(textClassifier);
        }
    }

    public l(Context context, AttributeSet attributeSet, int i2) {
        super(y0.b(context), attributeSet, i2);
        w0.a(this, getContext());
        f fVar = new f(this);
        this.f724b = fVar;
        fVar.e(attributeSet, i2);
        c0 c0Var = new c0(this);
        this.f725c = c0Var;
        c0Var.m(attributeSet, i2);
        c0Var.b();
        this.f726d = new b0(this);
        this.f727e = new androidx.core.widget.k();
        m mVar = new m(this);
        this.f728f = mVar;
        mVar.c(attributeSet, i2);
        mVar.b();
    }

    @Override // android.widget.EditText, android.widget.TextView
    public Editable getText() {
        return Build.VERSION.SDK_INT >= 28 ? super.getText() : super.getEditableText();
    }
}
