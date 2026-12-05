package androidx.appcompat.widget;

import android.content.res.TypedArray;
import android.text.method.KeyListener;
import android.util.AttributeSet;
import android.view.inputmethod.EditorInfo;
import android.view.inputmethod.InputConnection;
import android.widget.EditText;

/* JADX INFO: compiled from: AppCompatEmojiEditTextHelper.java */
/* JADX INFO: loaded from: classes.dex */
class m {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final EditText f739a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final b.k.a.a f740b;

    m(EditText editText) {
        this.f739a = editText;
        this.f740b = new b.k.a.a(editText, false);
    }

    KeyListener a(KeyListener keyListener) {
        return this.f740b.a(keyListener);
    }

    void b() {
        boolean zIsFocusable = this.f739a.isFocusable();
        int inputType = this.f739a.getInputType();
        EditText editText = this.f739a;
        editText.setKeyListener(editText.getKeyListener());
        this.f739a.setRawInputType(inputType);
        this.f739a.setFocusable(zIsFocusable);
    }

    void c(AttributeSet attributeSet, int i2) {
        TypedArray typedArrayObtainStyledAttributes = this.f739a.getContext().obtainStyledAttributes(attributeSet, b.a.j.g0, i2, 0);
        try {
            int i3 = b.a.j.u0;
            boolean z = typedArrayObtainStyledAttributes.hasValue(i3) ? typedArrayObtainStyledAttributes.getBoolean(i3, true) : true;
            typedArrayObtainStyledAttributes.recycle();
            e(z);
        } catch (Throwable th) {
            typedArrayObtainStyledAttributes.recycle();
            throw th;
        }
    }

    InputConnection d(InputConnection inputConnection, EditorInfo editorInfo) {
        return this.f740b.b(inputConnection, editorInfo);
    }

    void e(boolean z) {
        this.f740b.c(z);
    }
}
