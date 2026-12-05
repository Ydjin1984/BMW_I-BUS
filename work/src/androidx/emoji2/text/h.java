package androidx.emoji2.text;

import android.os.Build;
import android.text.Editable;
import android.text.Selection;
import android.text.Spannable;
import android.text.SpannableString;
import android.text.Spanned;
import android.text.TextPaint;
import android.text.method.MetaKeyKeyListener;
import android.view.KeyEvent;
import android.view.inputmethod.InputConnection;
import java.util.Arrays;

/* JADX INFO: compiled from: EmojiProcessor.java */
/* JADX INFO: loaded from: classes.dex */
final class h {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final f.i f1344a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final l f1345b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private f.d f1346c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private final boolean f1347d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private final int[] f1348e;

    /* JADX INFO: compiled from: EmojiProcessor.java */
    private static final class a {
        static int a(CharSequence charSequence, int i2, int i3) {
            int length = charSequence.length();
            if (i2 < 0 || length < i2 || i3 < 0) {
                return -1;
            }
            while (true) {
                boolean z = false;
                while (i3 != 0) {
                    i2--;
                    if (i2 < 0) {
                        return z ? -1 : 0;
                    }
                    char cCharAt = charSequence.charAt(i2);
                    if (z) {
                        if (!Character.isHighSurrogate(cCharAt)) {
                            return -1;
                        }
                        i3--;
                    } else if (!Character.isSurrogate(cCharAt)) {
                        i3--;
                    } else {
                        if (Character.isHighSurrogate(cCharAt)) {
                            return -1;
                        }
                        z = true;
                    }
                }
                return i2;
            }
        }

        static int b(CharSequence charSequence, int i2, int i3) {
            int length = charSequence.length();
            if (i2 < 0 || length < i2 || i3 < 0) {
                return -1;
            }
            while (true) {
                boolean z = false;
                while (i3 != 0) {
                    if (i2 >= length) {
                        if (z) {
                            return -1;
                        }
                        return length;
                    }
                    char cCharAt = charSequence.charAt(i2);
                    if (z) {
                        if (!Character.isLowSurrogate(cCharAt)) {
                            return -1;
                        }
                        i3--;
                        i2++;
                    } else if (!Character.isSurrogate(cCharAt)) {
                        i3--;
                        i2++;
                    } else {
                        if (Character.isLowSurrogate(cCharAt)) {
                            return -1;
                        }
                        i2++;
                        z = true;
                    }
                }
                return i2;
            }
        }
    }

    /* JADX INFO: compiled from: EmojiProcessor.java */
    public static class b implements f.d {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private static final ThreadLocal<StringBuilder> f1349a = new ThreadLocal<>();

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private final TextPaint f1350b;

        b() {
            TextPaint textPaint = new TextPaint();
            this.f1350b = textPaint;
            textPaint.setTextSize(10.0f);
        }

        private static StringBuilder b() {
            ThreadLocal<StringBuilder> threadLocal = f1349a;
            if (threadLocal.get() == null) {
                threadLocal.set(new StringBuilder());
            }
            return threadLocal.get();
        }

        @Override // androidx.emoji2.text.f.d
        public boolean a(CharSequence charSequence, int i2, int i3, int i4) {
            int i5 = Build.VERSION.SDK_INT;
            if (i5 < 23 && i4 > i5) {
                return false;
            }
            StringBuilder sbB = b();
            sbB.setLength(0);
            while (i2 < i3) {
                sbB.append(charSequence.charAt(i2));
                i2++;
            }
            return b.g.e.c.a(this.f1350b, sbB.toString());
        }
    }

    /* JADX INFO: compiled from: EmojiProcessor.java */
    static final class c {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private int f1351a = 1;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private final l.a f1352b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private l.a f1353c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        private l.a f1354d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        private int f1355e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        private int f1356f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        private final boolean f1357g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        private final int[] f1358h;

        c(l.a aVar, boolean z, int[] iArr) {
            this.f1352b = aVar;
            this.f1353c = aVar;
            this.f1357g = z;
            this.f1358h = iArr;
        }

        private static boolean d(int i2) {
            return i2 == 65039;
        }

        private static boolean f(int i2) {
            return i2 == 65038;
        }

        private int g() {
            this.f1351a = 1;
            this.f1353c = this.f1352b;
            this.f1356f = 0;
            return 1;
        }

        private boolean h() {
            if (this.f1353c.b().j() || d(this.f1355e)) {
                return true;
            }
            if (this.f1357g) {
                if (this.f1358h == null) {
                    return true;
                }
                if (Arrays.binarySearch(this.f1358h, this.f1353c.b().b(0)) < 0) {
                    return true;
                }
            }
            return false;
        }

        int a(int i2) {
            l.a aVarA = this.f1353c.a(i2);
            int iG = 3;
            if (this.f1351a == 2) {
                if (aVarA != null) {
                    this.f1353c = aVarA;
                    this.f1356f++;
                } else if (f(i2)) {
                    iG = g();
                } else if (!d(i2)) {
                    if (this.f1353c.b() == null) {
                        iG = g();
                    } else if (this.f1356f != 1 || h()) {
                        this.f1354d = this.f1353c;
                        g();
                    } else {
                        iG = g();
                    }
                }
                iG = 2;
            } else if (aVarA == null) {
                iG = g();
            } else {
                this.f1351a = 2;
                this.f1353c = aVarA;
                this.f1356f = 1;
                iG = 2;
            }
            this.f1355e = i2;
            return iG;
        }

        g b() {
            return this.f1353c.b();
        }

        g c() {
            return this.f1354d.b();
        }

        boolean e() {
            return this.f1351a == 2 && this.f1353c.b() != null && (this.f1356f > 1 || h());
        }
    }

    h(l lVar, f.i iVar, f.d dVar, boolean z, int[] iArr) {
        this.f1344a = iVar;
        this.f1345b = lVar;
        this.f1346c = dVar;
        this.f1347d = z;
        this.f1348e = iArr;
    }

    private void a(Spannable spannable, g gVar, int i2, int i3) {
        spannable.setSpan(this.f1344a.a(gVar), i2, i3, 33);
    }

    private static boolean b(Editable editable, KeyEvent keyEvent, boolean z) {
        i[] iVarArr;
        if (g(keyEvent)) {
            return false;
        }
        int selectionStart = Selection.getSelectionStart(editable);
        int selectionEnd = Selection.getSelectionEnd(editable);
        if (!f(selectionStart, selectionEnd) && (iVarArr = (i[]) editable.getSpans(selectionStart, selectionEnd, i.class)) != null && iVarArr.length > 0) {
            for (i iVar : iVarArr) {
                int spanStart = editable.getSpanStart(iVar);
                int spanEnd = editable.getSpanEnd(iVar);
                if ((z && spanStart == selectionStart) || ((!z && spanEnd == selectionStart) || (selectionStart > spanStart && selectionStart < spanEnd))) {
                    editable.delete(spanStart, spanEnd);
                    return true;
                }
            }
        }
        return false;
    }

    static boolean c(InputConnection inputConnection, Editable editable, int i2, int i3, boolean z) {
        int iMax;
        int iMin;
        if (editable != null && inputConnection != null && i2 >= 0 && i3 >= 0) {
            int selectionStart = Selection.getSelectionStart(editable);
            int selectionEnd = Selection.getSelectionEnd(editable);
            if (f(selectionStart, selectionEnd)) {
                return false;
            }
            if (z) {
                iMax = a.a(editable, selectionStart, Math.max(i2, 0));
                iMin = a.b(editable, selectionEnd, Math.max(i3, 0));
                if (iMax == -1 || iMin == -1) {
                    return false;
                }
            } else {
                iMax = Math.max(selectionStart - i2, 0);
                iMin = Math.min(selectionEnd + i3, editable.length());
            }
            i[] iVarArr = (i[]) editable.getSpans(iMax, iMin, i.class);
            if (iVarArr != null && iVarArr.length > 0) {
                for (i iVar : iVarArr) {
                    int spanStart = editable.getSpanStart(iVar);
                    int spanEnd = editable.getSpanEnd(iVar);
                    iMax = Math.min(spanStart, iMax);
                    iMin = Math.max(spanEnd, iMin);
                }
                int iMax2 = Math.max(iMax, 0);
                int iMin2 = Math.min(iMin, editable.length());
                inputConnection.beginBatchEdit();
                editable.delete(iMax2, iMin2);
                inputConnection.endBatchEdit();
                return true;
            }
        }
        return false;
    }

    static boolean d(Editable editable, int i2, KeyEvent keyEvent) {
        boolean zB;
        if (i2 != 67) {
            zB = i2 != 112 ? false : b(editable, keyEvent, true);
        } else {
            zB = b(editable, keyEvent, false);
        }
        if (!zB) {
            return false;
        }
        MetaKeyKeyListener.adjustMetaAfterKeypress(editable);
        return true;
    }

    private boolean e(CharSequence charSequence, int i2, int i3, g gVar) {
        if (gVar.d() == 0) {
            gVar.k(this.f1346c.a(charSequence, i2, i3, gVar.h()));
        }
        return gVar.d() == 2;
    }

    private static boolean f(int i2, int i3) {
        return i2 == -1 || i3 == -1 || i2 != i3;
    }

    private static boolean g(KeyEvent keyEvent) {
        return !KeyEvent.metaStateHasNoModifiers(keyEvent.getMetaState());
    }

    CharSequence h(CharSequence charSequence, int i2, int i3, int i4, boolean z) {
        int iCharCount;
        i[] iVarArr;
        boolean z2 = charSequence instanceof m;
        if (z2) {
            ((m) charSequence).a();
        }
        Spannable spannableString = null;
        if (z2) {
            spannableString = (Spannable) charSequence;
        } else {
            try {
                if (charSequence instanceof Spannable) {
                    spannableString = (Spannable) charSequence;
                } else if ((charSequence instanceof Spanned) && ((Spanned) charSequence).nextSpanTransition(i2 - 1, i3 + 1, i.class) <= i3) {
                    spannableString = new SpannableString(charSequence);
                }
            } finally {
                if (z2) {
                    ((m) charSequence).d();
                }
            }
        }
        if (spannableString != null && (iVarArr = (i[]) spannableString.getSpans(i2, i3, i.class)) != null && iVarArr.length > 0) {
            for (i iVar : iVarArr) {
                int spanStart = spannableString.getSpanStart(iVar);
                int spanEnd = spannableString.getSpanEnd(iVar);
                if (spanStart != i3) {
                    spannableString.removeSpan(iVar);
                }
                i2 = Math.min(spanStart, i2);
                i3 = Math.max(spanEnd, i3);
            }
        }
        if (i2 != i3 && i2 < charSequence.length()) {
            if (i4 != Integer.MAX_VALUE && spannableString != null) {
                i4 -= ((i[]) spannableString.getSpans(0, spannableString.length(), i.class)).length;
            }
            c cVar = new c(this.f1345b.f(), this.f1347d, this.f1348e);
            Spannable spannableString2 = spannableString;
            int iCodePointAt = Character.codePointAt(charSequence, i2);
            int i5 = 0;
            loop1: while (true) {
                iCharCount = i2;
                while (true) {
                    if (i2 >= i3 || i5 >= i4) {
                        break loop1;
                    }
                    int iA = cVar.a(iCodePointAt);
                    if (iA == 1) {
                        iCharCount += Character.charCount(Character.codePointAt(charSequence, iCharCount));
                        if (iCharCount < i3) {
                            iCodePointAt = Character.codePointAt(charSequence, iCharCount);
                        }
                        i2 = iCharCount;
                    } else if (iA == 2) {
                        i2 += Character.charCount(iCodePointAt);
                        if (i2 < i3) {
                            iCodePointAt = Character.codePointAt(charSequence, i2);
                        }
                    } else if (iA != 3) {
                    }
                }
                if (z || !e(charSequence, iCharCount, i2, cVar.c())) {
                    if (spannableString2 == null) {
                        spannableString2 = new SpannableString(charSequence);
                    }
                    a(spannableString2, cVar.c(), iCharCount, i2);
                    i5++;
                }
            }
            CharSequence charSequence2 = spannableString2;
            charSequence2 = spannableString2;
            if (cVar.e() && i5 < i4 && (z || !e(charSequence, iCharCount, i2, cVar.b()))) {
                if (spannableString2 == null) {
                    spannableString2 = new SpannableString(charSequence);
                }
                a(spannableString2, cVar.b(), iCharCount, i2);
                charSequence2 = spannableString2;
            }
            if (charSequence2 == null) {
                charSequence2 = charSequence;
            }
            return charSequence2;
        }
        return charSequence;
    }
}
