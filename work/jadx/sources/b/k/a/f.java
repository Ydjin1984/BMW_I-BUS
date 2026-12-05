package b.k.a;

import android.os.Build;
import android.text.InputFilter;
import android.text.method.PasswordTransformationMethod;
import android.text.method.TransformationMethod;
import android.util.SparseArray;
import android.widget.TextView;

/* JADX INFO: compiled from: EmojiTextViewHelper.java */
/* JADX INFO: loaded from: classes.dex */
public final class f {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final b f3334a;

    /* JADX INFO: compiled from: EmojiTextViewHelper.java */
    private static class a extends b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private final TextView f3335a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private final d f3336b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private boolean f3337c = true;

        a(TextView textView) {
            this.f3335a = textView;
            this.f3336b = new d(textView);
        }

        private InputFilter[] f(InputFilter[] inputFilterArr) {
            int length = inputFilterArr.length;
            for (InputFilter inputFilter : inputFilterArr) {
                if (inputFilter == this.f3336b) {
                    return inputFilterArr;
                }
            }
            InputFilter[] inputFilterArr2 = new InputFilter[inputFilterArr.length + 1];
            System.arraycopy(inputFilterArr, 0, inputFilterArr2, 0, length);
            inputFilterArr2[length] = this.f3336b;
            return inputFilterArr2;
        }

        private SparseArray<InputFilter> g(InputFilter[] inputFilterArr) {
            SparseArray<InputFilter> sparseArray = new SparseArray<>(1);
            for (int i2 = 0; i2 < inputFilterArr.length; i2++) {
                if (inputFilterArr[i2] instanceof d) {
                    sparseArray.put(i2, inputFilterArr[i2]);
                }
            }
            return sparseArray;
        }

        private InputFilter[] h(InputFilter[] inputFilterArr) {
            SparseArray<InputFilter> sparseArrayG = g(inputFilterArr);
            if (sparseArrayG.size() == 0) {
                return inputFilterArr;
            }
            int length = inputFilterArr.length;
            InputFilter[] inputFilterArr2 = new InputFilter[inputFilterArr.length - sparseArrayG.size()];
            int i2 = 0;
            for (int i3 = 0; i3 < length; i3++) {
                if (sparseArrayG.indexOfKey(i3) < 0) {
                    inputFilterArr2[i2] = inputFilterArr[i3];
                    i2++;
                }
            }
            return inputFilterArr2;
        }

        private TransformationMethod j(TransformationMethod transformationMethod) {
            return transformationMethod instanceof h ? ((h) transformationMethod).a() : transformationMethod;
        }

        private void k() {
            this.f3335a.setFilters(a(this.f3335a.getFilters()));
        }

        private TransformationMethod m(TransformationMethod transformationMethod) {
            return ((transformationMethod instanceof h) || (transformationMethod instanceof PasswordTransformationMethod)) ? transformationMethod : new h(transformationMethod);
        }

        @Override // b.k.a.f.b
        InputFilter[] a(InputFilter[] inputFilterArr) {
            return !this.f3337c ? h(inputFilterArr) : f(inputFilterArr);
        }

        @Override // b.k.a.f.b
        public boolean b() {
            return this.f3337c;
        }

        @Override // b.k.a.f.b
        void c(boolean z) {
            if (z) {
                l();
            }
        }

        @Override // b.k.a.f.b
        void d(boolean z) {
            this.f3337c = z;
            l();
            k();
        }

        @Override // b.k.a.f.b
        TransformationMethod e(TransformationMethod transformationMethod) {
            return this.f3337c ? m(transformationMethod) : j(transformationMethod);
        }

        void i(boolean z) {
            this.f3337c = z;
        }

        void l() {
            this.f3335a.setTransformationMethod(e(this.f3335a.getTransformationMethod()));
        }
    }

    /* JADX INFO: compiled from: EmojiTextViewHelper.java */
    static class b {
        b() {
        }

        InputFilter[] a(InputFilter[] inputFilterArr) {
            return inputFilterArr;
        }

        public boolean b() {
            return false;
        }

        void c(boolean z) {
        }

        void d(boolean z) {
        }

        TransformationMethod e(TransformationMethod transformationMethod) {
            return transformationMethod;
        }
    }

    /* JADX INFO: compiled from: EmojiTextViewHelper.java */
    private static class c extends b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private final a f3338a;

        c(TextView textView) {
            this.f3338a = new a(textView);
        }

        private boolean f() {
            return !androidx.emoji2.text.f.h();
        }

        @Override // b.k.a.f.b
        InputFilter[] a(InputFilter[] inputFilterArr) {
            return f() ? inputFilterArr : this.f3338a.a(inputFilterArr);
        }

        @Override // b.k.a.f.b
        public boolean b() {
            return this.f3338a.b();
        }

        @Override // b.k.a.f.b
        void c(boolean z) {
            if (f()) {
                return;
            }
            this.f3338a.c(z);
        }

        @Override // b.k.a.f.b
        void d(boolean z) {
            if (f()) {
                this.f3338a.i(z);
            } else {
                this.f3338a.d(z);
            }
        }

        @Override // b.k.a.f.b
        TransformationMethod e(TransformationMethod transformationMethod) {
            return f() ? transformationMethod : this.f3338a.e(transformationMethod);
        }
    }

    public f(TextView textView, boolean z) {
        b.g.k.h.g(textView, "textView cannot be null");
        if (Build.VERSION.SDK_INT < 19) {
            this.f3334a = new b();
        } else if (z) {
            this.f3334a = new a(textView);
        } else {
            this.f3334a = new c(textView);
        }
    }

    public InputFilter[] a(InputFilter[] inputFilterArr) {
        return this.f3334a.a(inputFilterArr);
    }

    public boolean b() {
        return this.f3334a.b();
    }

    public void c(boolean z) {
        this.f3334a.c(z);
    }

    public void d(boolean z) {
        this.f3334a.d(z);
    }

    public TransformationMethod e(TransformationMethod transformationMethod) {
        return this.f3334a.e(transformationMethod);
    }
}
