package b.k.a;

import android.text.InputFilter;
import android.text.Selection;
import android.text.Spannable;
import android.text.Spanned;
import android.widget.TextView;
import java.lang.ref.Reference;
import java.lang.ref.WeakReference;

/* JADX INFO: compiled from: EmojiInputFilter.java */
/* JADX INFO: loaded from: classes.dex */
final class d implements InputFilter {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final TextView f3328a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private androidx.emoji2.text.f.e f3329b;

    /* JADX INFO: compiled from: EmojiInputFilter.java */
    private static class a extends androidx.emoji2.text.f.e {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private final Reference<TextView> f3330a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private final Reference<d> f3331b;

        a(TextView textView, d dVar) {
            this.f3330a = new WeakReference(textView);
            this.f3331b = new WeakReference(dVar);
        }

        private boolean c(TextView textView, InputFilter inputFilter) {
            InputFilter[] filters;
            if (inputFilter == null || textView == null || (filters = textView.getFilters()) == null) {
                return false;
            }
            for (InputFilter inputFilter2 : filters) {
                if (inputFilter2 == inputFilter) {
                    return true;
                }
            }
            return false;
        }

        @Override // androidx.emoji2.text.f.e
        public void b() {
            super.b();
            TextView textView = this.f3330a.get();
            if (c(textView, this.f3331b.get()) && textView.isAttachedToWindow()) {
                CharSequence charSequenceO = androidx.emoji2.text.f.b().o(textView.getText());
                int selectionStart = Selection.getSelectionStart(charSequenceO);
                int selectionEnd = Selection.getSelectionEnd(charSequenceO);
                textView.setText(charSequenceO);
                if (charSequenceO instanceof Spannable) {
                    d.b((Spannable) charSequenceO, selectionStart, selectionEnd);
                }
            }
        }
    }

    d(TextView textView) {
        this.f3328a = textView;
    }

    private androidx.emoji2.text.f.e a() {
        if (this.f3329b == null) {
            this.f3329b = new a(this.f3328a, this);
        }
        return this.f3329b;
    }

    static void b(Spannable spannable, int i2, int i3) {
        if (i2 >= 0 && i3 >= 0) {
            Selection.setSelection(spannable, i2, i3);
        } else if (i2 >= 0) {
            Selection.setSelection(spannable, i2);
        } else if (i3 >= 0) {
            Selection.setSelection(spannable, i3);
        }
    }

    @Override // android.text.InputFilter
    public CharSequence filter(CharSequence charSequence, int i2, int i3, Spanned spanned, int i4, int i5) {
        if (this.f3328a.isInEditMode()) {
            return charSequence;
        }
        int iD = androidx.emoji2.text.f.b().d();
        if (iD != 0) {
            boolean z = true;
            if (iD == 1) {
                if (i5 == 0 && i4 == 0 && spanned.length() == 0 && charSequence == this.f3328a.getText()) {
                    z = false;
                }
                if (!z || charSequence == null) {
                    return charSequence;
                }
                if (i2 != 0 || i3 != charSequence.length()) {
                    charSequence = charSequence.subSequence(i2, i3);
                }
                return androidx.emoji2.text.f.b().p(charSequence, 0, charSequence.length());
            }
            if (iD != 3) {
                return charSequence;
            }
        }
        androidx.emoji2.text.f.b().s(a());
        return charSequence;
    }
}
