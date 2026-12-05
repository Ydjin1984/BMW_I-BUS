package b.k.a;

import android.text.Editable;
import android.text.Selection;
import android.text.Spannable;
import android.text.TextWatcher;
import android.widget.EditText;
import java.lang.ref.Reference;
import java.lang.ref.WeakReference;

/* JADX INFO: compiled from: EmojiTextWatcher.java */
/* JADX INFO: loaded from: classes.dex */
final class g implements TextWatcher {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final EditText f3339b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final boolean f3340c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private androidx.emoji2.text.f.e f3341d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private int f3342e = Integer.MAX_VALUE;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private int f3343f = 0;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private boolean f3344g = true;

    /* JADX INFO: compiled from: EmojiTextWatcher.java */
    private static class a extends androidx.emoji2.text.f.e {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private final Reference<EditText> f3345a;

        a(EditText editText) {
            this.f3345a = new WeakReference(editText);
        }

        @Override // androidx.emoji2.text.f.e
        public void b() {
            super.b();
            g.b(this.f3345a.get(), 1);
        }
    }

    g(EditText editText, boolean z) {
        this.f3339b = editText;
        this.f3340c = z;
    }

    private androidx.emoji2.text.f.e a() {
        if (this.f3341d == null) {
            this.f3341d = new a(this.f3339b);
        }
        return this.f3341d;
    }

    static void b(EditText editText, int i2) {
        if (i2 == 1 && editText != null && editText.isAttachedToWindow()) {
            Editable editableText = editText.getEditableText();
            int selectionStart = Selection.getSelectionStart(editableText);
            int selectionEnd = Selection.getSelectionEnd(editableText);
            androidx.emoji2.text.f.b().o(editableText);
            d.b(editableText, selectionStart, selectionEnd);
        }
    }

    private boolean d() {
        return (this.f3344g && (this.f3340c || androidx.emoji2.text.f.h())) ? false : true;
    }

    @Override // android.text.TextWatcher
    public void afterTextChanged(Editable editable) {
    }

    @Override // android.text.TextWatcher
    public void beforeTextChanged(CharSequence charSequence, int i2, int i3, int i4) {
    }

    public void c(boolean z) {
        if (this.f3344g != z) {
            if (this.f3341d != null) {
                androidx.emoji2.text.f.b().t(this.f3341d);
            }
            this.f3344g = z;
            if (z) {
                b(this.f3339b, androidx.emoji2.text.f.b().d());
            }
        }
    }

    @Override // android.text.TextWatcher
    public void onTextChanged(CharSequence charSequence, int i2, int i3, int i4) {
        if (this.f3339b.isInEditMode() || d() || i3 > i4 || !(charSequence instanceof Spannable)) {
            return;
        }
        int iD = androidx.emoji2.text.f.b().d();
        if (iD != 0) {
            if (iD == 1) {
                androidx.emoji2.text.f.b().r((Spannable) charSequence, i2, i2 + i4, this.f3342e, this.f3343f);
                return;
            } else if (iD != 3) {
                return;
            }
        }
        androidx.emoji2.text.f.b().s(a());
    }
}
