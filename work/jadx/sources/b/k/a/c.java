package b.k.a;

import android.text.Editable;
import android.view.inputmethod.EditorInfo;
import android.view.inputmethod.InputConnection;
import android.view.inputmethod.InputConnectionWrapper;
import android.widget.TextView;

/* JADX INFO: compiled from: EmojiInputConnection.java */
/* JADX INFO: loaded from: classes.dex */
final class c extends InputConnectionWrapper {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final TextView f3326a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final a f3327b;

    /* JADX INFO: compiled from: EmojiInputConnection.java */
    public static class a {
        public boolean a(InputConnection inputConnection, Editable editable, int i2, int i3, boolean z) {
            return androidx.emoji2.text.f.e(inputConnection, editable, i2, i3, z);
        }

        public void b(EditorInfo editorInfo) {
            if (androidx.emoji2.text.f.h()) {
                androidx.emoji2.text.f.b().u(editorInfo);
            }
        }
    }

    c(TextView textView, InputConnection inputConnection, EditorInfo editorInfo) {
        this(textView, inputConnection, editorInfo, new a());
    }

    private Editable a() {
        return this.f3326a.getEditableText();
    }

    @Override // android.view.inputmethod.InputConnectionWrapper, android.view.inputmethod.InputConnection
    public boolean deleteSurroundingText(int i2, int i3) {
        return this.f3327b.a(this, a(), i2, i3, false) || super.deleteSurroundingText(i2, i3);
    }

    @Override // android.view.inputmethod.InputConnectionWrapper, android.view.inputmethod.InputConnection
    public boolean deleteSurroundingTextInCodePoints(int i2, int i3) {
        return this.f3327b.a(this, a(), i2, i3, true) || super.deleteSurroundingTextInCodePoints(i2, i3);
    }

    c(TextView textView, InputConnection inputConnection, EditorInfo editorInfo, a aVar) {
        super(inputConnection, false);
        this.f3326a = textView;
        this.f3327b = aVar;
        aVar.b(editorInfo);
    }
}
