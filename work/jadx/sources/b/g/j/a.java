package b.g.j;

import android.text.SpannableStringBuilder;
import java.util.Locale;

/* JADX INFO: compiled from: BidiFormatter.java */
/* JADX INFO: loaded from: classes.dex */
public final class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    static final d f3090a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f3091b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final String f3092c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    static final a f3093d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    static final a f3094e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private final boolean f3095f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private final int f3096g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private final d f3097h;

    /* JADX INFO: renamed from: b.g.j.a$a, reason: collision with other inner class name */
    /* JADX INFO: compiled from: BidiFormatter.java */
    public static final class C0051a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private boolean f3098a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private int f3099b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private d f3100c;

        public C0051a() {
            c(a.e(Locale.getDefault()));
        }

        private static a b(boolean z) {
            return z ? a.f3094e : a.f3093d;
        }

        private void c(boolean z) {
            this.f3098a = z;
            this.f3100c = a.f3090a;
            this.f3099b = 2;
        }

        public a a() {
            return (this.f3099b == 2 && this.f3100c == a.f3090a) ? b(this.f3098a) : new a(this.f3098a, this.f3099b, this.f3100c);
        }
    }

    /* JADX INFO: compiled from: BidiFormatter.java */
    private static class b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private static final byte[] f3101a = new byte[1792];

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private final CharSequence f3102b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private final boolean f3103c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        private final int f3104d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        private int f3105e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        private char f3106f;

        static {
            for (int i2 = 0; i2 < 1792; i2++) {
                f3101a[i2] = Character.getDirectionality(i2);
            }
        }

        b(CharSequence charSequence, boolean z) {
            this.f3102b = charSequence;
            this.f3103c = z;
            this.f3104d = charSequence.length();
        }

        private static byte c(char c2) {
            return c2 < 1792 ? f3101a[c2] : Character.getDirectionality(c2);
        }

        private byte f() {
            char cCharAt;
            int i2 = this.f3105e;
            do {
                int i3 = this.f3105e;
                if (i3 <= 0) {
                    break;
                }
                CharSequence charSequence = this.f3102b;
                int i4 = i3 - 1;
                this.f3105e = i4;
                cCharAt = charSequence.charAt(i4);
                this.f3106f = cCharAt;
                if (cCharAt == '&') {
                    return (byte) 12;
                }
            } while (cCharAt != ';');
            this.f3105e = i2;
            this.f3106f = ';';
            return (byte) 13;
        }

        private byte g() {
            char cCharAt;
            do {
                int i2 = this.f3105e;
                if (i2 >= this.f3104d) {
                    return (byte) 12;
                }
                CharSequence charSequence = this.f3102b;
                this.f3105e = i2 + 1;
                cCharAt = charSequence.charAt(i2);
                this.f3106f = cCharAt;
            } while (cCharAt != ';');
            return (byte) 12;
        }

        private byte h() {
            char cCharAt;
            int i2 = this.f3105e;
            while (true) {
                int i3 = this.f3105e;
                if (i3 <= 0) {
                    break;
                }
                CharSequence charSequence = this.f3102b;
                int i4 = i3 - 1;
                this.f3105e = i4;
                char cCharAt2 = charSequence.charAt(i4);
                this.f3106f = cCharAt2;
                if (cCharAt2 == '<') {
                    return (byte) 12;
                }
                if (cCharAt2 == '>') {
                    break;
                }
                if (cCharAt2 == '\"' || cCharAt2 == '\'') {
                    do {
                        int i5 = this.f3105e;
                        if (i5 <= 0) {
                            break;
                        }
                        CharSequence charSequence2 = this.f3102b;
                        int i6 = i5 - 1;
                        this.f3105e = i6;
                        cCharAt = charSequence2.charAt(i6);
                        this.f3106f = cCharAt;
                    } while (cCharAt != cCharAt2);
                }
            }
            this.f3105e = i2;
            this.f3106f = '>';
            return (byte) 13;
        }

        private byte i() {
            char cCharAt;
            int i2 = this.f3105e;
            while (true) {
                int i3 = this.f3105e;
                if (i3 >= this.f3104d) {
                    this.f3105e = i2;
                    this.f3106f = '<';
                    return (byte) 13;
                }
                CharSequence charSequence = this.f3102b;
                this.f3105e = i3 + 1;
                char cCharAt2 = charSequence.charAt(i3);
                this.f3106f = cCharAt2;
                if (cCharAt2 == '>') {
                    return (byte) 12;
                }
                if (cCharAt2 == '\"' || cCharAt2 == '\'') {
                    do {
                        int i4 = this.f3105e;
                        if (i4 >= this.f3104d) {
                            break;
                        }
                        CharSequence charSequence2 = this.f3102b;
                        this.f3105e = i4 + 1;
                        cCharAt = charSequence2.charAt(i4);
                        this.f3106f = cCharAt;
                    } while (cCharAt != cCharAt2);
                }
            }
        }

        byte a() {
            char cCharAt = this.f3102b.charAt(this.f3105e - 1);
            this.f3106f = cCharAt;
            if (Character.isLowSurrogate(cCharAt)) {
                int iCodePointBefore = Character.codePointBefore(this.f3102b, this.f3105e);
                this.f3105e -= Character.charCount(iCodePointBefore);
                return Character.getDirectionality(iCodePointBefore);
            }
            this.f3105e--;
            byte bC = c(this.f3106f);
            if (!this.f3103c) {
                return bC;
            }
            char c2 = this.f3106f;
            if (c2 == '>') {
                return h();
            }
            return c2 == ';' ? f() : bC;
        }

        byte b() {
            char cCharAt = this.f3102b.charAt(this.f3105e);
            this.f3106f = cCharAt;
            if (Character.isHighSurrogate(cCharAt)) {
                int iCodePointAt = Character.codePointAt(this.f3102b, this.f3105e);
                this.f3105e += Character.charCount(iCodePointAt);
                return Character.getDirectionality(iCodePointAt);
            }
            this.f3105e++;
            byte bC = c(this.f3106f);
            if (!this.f3103c) {
                return bC;
            }
            char c2 = this.f3106f;
            if (c2 == '<') {
                return i();
            }
            return c2 == '&' ? g() : bC;
        }

        int d() {
            this.f3105e = 0;
            int i2 = 0;
            int i3 = 0;
            int i4 = 0;
            while (this.f3105e < this.f3104d && i2 == 0) {
                byte b2 = b();
                if (b2 != 0) {
                    if (b2 == 1 || b2 == 2) {
                        if (i4 == 0) {
                            return 1;
                        }
                    } else if (b2 != 9) {
                        switch (b2) {
                            case 14:
                            case 15:
                                i4++;
                                i3 = -1;
                                continue;
                            case 16:
                            case 17:
                                i4++;
                                i3 = 1;
                                continue;
                            case 18:
                                i4--;
                                i3 = 0;
                                continue;
                        }
                    }
                } else if (i4 == 0) {
                    return -1;
                }
                i2 = i4;
            }
            if (i2 == 0) {
                return 0;
            }
            if (i3 != 0) {
                return i3;
            }
            while (this.f3105e > 0) {
                switch (a()) {
                    case 14:
                    case 15:
                        if (i2 == i4) {
                            return -1;
                        }
                        break;
                    case 16:
                    case 17:
                        if (i2 == i4) {
                            return 1;
                        }
                        break;
                    case 18:
                        i4++;
                        continue;
                    default:
                        continue;
                }
                i4--;
            }
            return 0;
        }

        int e() {
            this.f3105e = this.f3104d;
            int i2 = 0;
            int i3 = 0;
            while (this.f3105e > 0) {
                byte bA = a();
                if (bA == 0) {
                    if (i2 == 0) {
                        return -1;
                    }
                    if (i3 == 0) {
                        i3 = i2;
                    }
                } else if (bA == 1 || bA == 2) {
                    if (i2 == 0) {
                        return 1;
                    }
                    if (i3 == 0) {
                        i3 = i2;
                    }
                } else if (bA != 9) {
                    switch (bA) {
                        case 14:
                        case 15:
                            if (i3 == i2) {
                                return -1;
                            }
                            i2--;
                            break;
                        case 16:
                        case 17:
                            if (i3 == i2) {
                                return 1;
                            }
                            i2--;
                            break;
                        case 18:
                            i2++;
                            break;
                        default:
                            if (i3 == 0) {
                                i3 = i2;
                            }
                            break;
                    }
                } else {
                    continue;
                }
            }
            return 0;
        }
    }

    static {
        d dVar = e.f3124c;
        f3090a = dVar;
        f3091b = Character.toString((char) 8206);
        f3092c = Character.toString((char) 8207);
        f3093d = new a(false, 2, dVar);
        f3094e = new a(true, 2, dVar);
    }

    a(boolean z, int i2, d dVar) {
        this.f3095f = z;
        this.f3096g = i2;
        this.f3097h = dVar;
    }

    private static int a(CharSequence charSequence) {
        return new b(charSequence, false).d();
    }

    private static int b(CharSequence charSequence) {
        return new b(charSequence, false).e();
    }

    public static a c() {
        return new C0051a().a();
    }

    static boolean e(Locale locale) {
        return f.b(locale) == 1;
    }

    private String f(CharSequence charSequence, d dVar) {
        boolean zA = dVar.a(charSequence, 0, charSequence.length());
        if (!this.f3095f && (zA || b(charSequence) == 1)) {
            return f3091b;
        }
        if (this.f3095f) {
            return (!zA || b(charSequence) == -1) ? f3092c : "";
        }
        return "";
    }

    private String g(CharSequence charSequence, d dVar) {
        boolean zA = dVar.a(charSequence, 0, charSequence.length());
        if (!this.f3095f && (zA || a(charSequence) == 1)) {
            return f3091b;
        }
        if (this.f3095f) {
            return (!zA || a(charSequence) == -1) ? f3092c : "";
        }
        return "";
    }

    public boolean d() {
        return (this.f3096g & 2) != 0;
    }

    public CharSequence h(CharSequence charSequence) {
        return i(charSequence, this.f3097h, true);
    }

    public CharSequence i(CharSequence charSequence, d dVar, boolean z) {
        if (charSequence == null) {
            return null;
        }
        boolean zA = dVar.a(charSequence, 0, charSequence.length());
        SpannableStringBuilder spannableStringBuilder = new SpannableStringBuilder();
        if (d() && z) {
            spannableStringBuilder.append((CharSequence) g(charSequence, zA ? e.f3123b : e.f3122a));
        }
        if (zA != this.f3095f) {
            spannableStringBuilder.append(zA ? (char) 8235 : (char) 8234);
            spannableStringBuilder.append(charSequence);
            spannableStringBuilder.append((char) 8236);
        } else {
            spannableStringBuilder.append(charSequence);
        }
        if (z) {
            spannableStringBuilder.append((CharSequence) f(charSequence, zA ? e.f3123b : e.f3122a));
        }
        return spannableStringBuilder;
    }

    public String j(String str) {
        return k(str, this.f3097h, true);
    }

    public String k(String str, d dVar, boolean z) {
        if (str == null) {
            return null;
        }
        return i(str, dVar, z).toString();
    }
}
