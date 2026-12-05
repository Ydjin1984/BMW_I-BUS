package b.k.a;

import android.os.Build;
import android.text.method.KeyListener;
import android.view.inputmethod.EditorInfo;
import android.view.inputmethod.InputConnection;
import android.widget.EditText;

/* JADX INFO: compiled from: EmojiEditTextHelper.java */
/* JADX INFO: loaded from: classes.dex */
public final class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final b f3318a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private int f3319b = Integer.MAX_VALUE;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private int f3320c = 0;

    /* JADX INFO: renamed from: b.k.a.a$a, reason: collision with other inner class name */
    /* JADX INFO: compiled from: EmojiEditTextHelper.java */
    private static class C0064a extends b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private final EditText f3321a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private final g f3322b;

        C0064a(EditText editText, boolean z) {
            this.f3321a = editText;
            g gVar = new g(editText, z);
            this.f3322b = gVar;
            editText.addTextChangedListener(gVar);
            editText.setEditableFactory(b.k.a.b.getInstance());
        }

        @Override // b.k.a.a.b
        KeyListener a(KeyListener keyListener) {
            if (keyListener instanceof e) {
                return keyListener;
            }
            if (keyListener == null) {
                return null;
            }
            return new e(keyListener);
        }

        @Override // b.k.a.a.b
        InputConnection b(InputConnection inputConnection, EditorInfo editorInfo) {
            return inputConnection instanceof c ? inputConnection : new c(this.f3321a, inputConnection, editorInfo);
        }

        @Override // b.k.a.a.b
        void c(boolean z) {
            this.f3322b.c(z);
        }
    }

    /* JADX INFO: compiled from: EmojiEditTextHelper.java */
    static class b {
        b() {
        }

        KeyListener a(KeyListener keyListener) {
            return keyListener;
        }

        InputConnection b(InputConnection inputConnection, EditorInfo editorInfo) {
            return inputConnection;
        }

        void c(boolean z) {
        }
    }

    public a(EditText editText, boolean z) {
        b.g.k.h.g(editText, "editText cannot be null");
        if (Build.VERSION.SDK_INT < 19) {
            this.f3318a = new b();
        } else {
            this.f3318a = new C0064a(editText, z);
        }
    }

    public KeyListener a(KeyListener keyListener) {
        return this.f3318a.a(keyListener);
    }

    public InputConnection b(InputConnection inputConnection, EditorInfo editorInfo) {
        if (inputConnection == null) {
            return null;
        }
        return this.f3318a.b(inputConnection, editorInfo);
    }

    public void c(boolean z) {
        this.f3318a.c(z);
    }
}
