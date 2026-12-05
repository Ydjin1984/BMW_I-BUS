package androidx.appcompat.widget;

import android.content.res.TypedArray;
import android.text.InputFilter;
import android.text.method.TransformationMethod;
import android.util.AttributeSet;
import android.widget.TextView;

/* JADX INFO: compiled from: AppCompatEmojiTextHelper.java */
/* JADX INFO: loaded from: classes.dex */
class n {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final TextView f749a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final b.k.a.f f750b;

    n(TextView textView) {
        this.f749a = textView;
        this.f750b = new b.k.a.f(textView, false);
    }

    InputFilter[] a(InputFilter[] inputFilterArr) {
        return this.f750b.a(inputFilterArr);
    }

    public boolean b() {
        return this.f750b.b();
    }

    void c(AttributeSet attributeSet, int i2) {
        TypedArray typedArrayObtainStyledAttributes = this.f749a.getContext().obtainStyledAttributes(attributeSet, b.a.j.g0, i2, 0);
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

    void d(boolean z) {
        this.f750b.c(z);
    }

    void e(boolean z) {
        this.f750b.d(z);
    }

    public TransformationMethod f(TransformationMethod transformationMethod) {
        return this.f750b.e(transformationMethod);
    }
}
