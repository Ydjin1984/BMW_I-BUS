package b.g.j;

import android.os.Build;
import android.text.PrecomputedText;
import android.text.Spannable;
import android.text.TextDirectionHeuristic;
import android.text.TextDirectionHeuristics;
import android.text.TextPaint;
import android.text.TextUtils;
import android.text.style.MetricAffectingSpan;

/* JADX INFO: compiled from: PrecomputedTextCompat.java */
/* JADX INFO: loaded from: classes.dex */
public class c implements Spannable {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final Object f3109b = new Object();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final Spannable f3110c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private final a f3111d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private final PrecomputedText f3112e;

    public a a() {
        return this.f3111d;
    }

    public PrecomputedText b() {
        Spannable spannable = this.f3110c;
        if (spannable instanceof PrecomputedText) {
            return (PrecomputedText) spannable;
        }
        return null;
    }

    @Override // java.lang.CharSequence
    public char charAt(int i2) {
        return this.f3110c.charAt(i2);
    }

    @Override // android.text.Spanned
    public int getSpanEnd(Object obj) {
        return this.f3110c.getSpanEnd(obj);
    }

    @Override // android.text.Spanned
    public int getSpanFlags(Object obj) {
        return this.f3110c.getSpanFlags(obj);
    }

    @Override // android.text.Spanned
    public int getSpanStart(Object obj) {
        return this.f3110c.getSpanStart(obj);
    }

    @Override // android.text.Spanned
    public <T> T[] getSpans(int i2, int i3, Class<T> cls) {
        return Build.VERSION.SDK_INT >= 29 ? (T[]) this.f3112e.getSpans(i2, i3, cls) : (T[]) this.f3110c.getSpans(i2, i3, cls);
    }

    @Override // java.lang.CharSequence
    public int length() {
        return this.f3110c.length();
    }

    @Override // android.text.Spanned
    public int nextSpanTransition(int i2, int i3, Class cls) {
        return this.f3110c.nextSpanTransition(i2, i3, cls);
    }

    @Override // android.text.Spannable
    public void removeSpan(Object obj) {
        if (obj instanceof MetricAffectingSpan) {
            throw new IllegalArgumentException("MetricAffectingSpan can not be removed from PrecomputedText.");
        }
        if (Build.VERSION.SDK_INT >= 29) {
            this.f3112e.removeSpan(obj);
        } else {
            this.f3110c.removeSpan(obj);
        }
    }

    @Override // android.text.Spannable
    public void setSpan(Object obj, int i2, int i3, int i4) {
        if (obj instanceof MetricAffectingSpan) {
            throw new IllegalArgumentException("MetricAffectingSpan can not be set to PrecomputedText.");
        }
        if (Build.VERSION.SDK_INT >= 29) {
            this.f3112e.setSpan(obj, i2, i3, i4);
        } else {
            this.f3110c.setSpan(obj, i2, i3, i4);
        }
    }

    @Override // java.lang.CharSequence
    public CharSequence subSequence(int i2, int i3) {
        return this.f3110c.subSequence(i2, i3);
    }

    @Override // java.lang.CharSequence
    public String toString() {
        return this.f3110c.toString();
    }

    /* JADX INFO: compiled from: PrecomputedTextCompat.java */
    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private final TextPaint f3113a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private final TextDirectionHeuristic f3114b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private final int f3115c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        private final int f3116d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        final PrecomputedText.Params f3117e;

        /* JADX INFO: renamed from: b.g.j.c$a$a, reason: collision with other inner class name */
        /* JADX INFO: compiled from: PrecomputedTextCompat.java */
        public static class C0053a {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            private final TextPaint f3118a;

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            private TextDirectionHeuristic f3119b;

            /* JADX INFO: renamed from: c, reason: collision with root package name */
            private int f3120c;

            /* JADX INFO: renamed from: d, reason: collision with root package name */
            private int f3121d;

            public C0053a(TextPaint textPaint) {
                this.f3118a = textPaint;
                int i2 = Build.VERSION.SDK_INT;
                if (i2 >= 23) {
                    this.f3120c = 1;
                    this.f3121d = 1;
                } else {
                    this.f3121d = 0;
                    this.f3120c = 0;
                }
                if (i2 >= 18) {
                    this.f3119b = TextDirectionHeuristics.FIRSTSTRONG_LTR;
                } else {
                    this.f3119b = null;
                }
            }

            public a a() {
                return new a(this.f3118a, this.f3119b, this.f3120c, this.f3121d);
            }

            public C0053a b(int i2) {
                this.f3120c = i2;
                return this;
            }

            public C0053a c(int i2) {
                this.f3121d = i2;
                return this;
            }

            public C0053a d(TextDirectionHeuristic textDirectionHeuristic) {
                this.f3119b = textDirectionHeuristic;
                return this;
            }
        }

        a(TextPaint textPaint, TextDirectionHeuristic textDirectionHeuristic, int i2, int i3) {
            if (Build.VERSION.SDK_INT >= 29) {
                this.f3117e = new PrecomputedText.Params.Builder(textPaint).setBreakStrategy(i2).setHyphenationFrequency(i3).setTextDirection(textDirectionHeuristic).build();
            } else {
                this.f3117e = null;
            }
            this.f3113a = textPaint;
            this.f3114b = textDirectionHeuristic;
            this.f3115c = i2;
            this.f3116d = i3;
        }

        public boolean a(a aVar) {
            int i2 = Build.VERSION.SDK_INT;
            if ((i2 >= 23 && (this.f3115c != aVar.b() || this.f3116d != aVar.c())) || this.f3113a.getTextSize() != aVar.e().getTextSize() || this.f3113a.getTextScaleX() != aVar.e().getTextScaleX() || this.f3113a.getTextSkewX() != aVar.e().getTextSkewX()) {
                return false;
            }
            if ((i2 >= 21 && (this.f3113a.getLetterSpacing() != aVar.e().getLetterSpacing() || !TextUtils.equals(this.f3113a.getFontFeatureSettings(), aVar.e().getFontFeatureSettings()))) || this.f3113a.getFlags() != aVar.e().getFlags()) {
                return false;
            }
            if (i2 >= 24) {
                if (!this.f3113a.getTextLocales().equals(aVar.e().getTextLocales())) {
                    return false;
                }
            } else if (i2 >= 17 && !this.f3113a.getTextLocale().equals(aVar.e().getTextLocale())) {
                return false;
            }
            if (this.f3113a.getTypeface() == null) {
                return aVar.e().getTypeface() == null;
            }
            return this.f3113a.getTypeface().equals(aVar.e().getTypeface());
        }

        public int b() {
            return this.f3115c;
        }

        public int c() {
            return this.f3116d;
        }

        public TextDirectionHeuristic d() {
            return this.f3114b;
        }

        public TextPaint e() {
            return this.f3113a;
        }

        public boolean equals(Object obj) {
            if (obj == this) {
                return true;
            }
            if (!(obj instanceof a)) {
                return false;
            }
            a aVar = (a) obj;
            if (a(aVar)) {
                return Build.VERSION.SDK_INT < 18 || this.f3114b == aVar.d();
            }
            return false;
        }

        public int hashCode() {
            int i2 = Build.VERSION.SDK_INT;
            if (i2 >= 24) {
                return b.g.k.c.b(Float.valueOf(this.f3113a.getTextSize()), Float.valueOf(this.f3113a.getTextScaleX()), Float.valueOf(this.f3113a.getTextSkewX()), Float.valueOf(this.f3113a.getLetterSpacing()), Integer.valueOf(this.f3113a.getFlags()), this.f3113a.getTextLocales(), this.f3113a.getTypeface(), Boolean.valueOf(this.f3113a.isElegantTextHeight()), this.f3114b, Integer.valueOf(this.f3115c), Integer.valueOf(this.f3116d));
            }
            if (i2 >= 21) {
                return b.g.k.c.b(Float.valueOf(this.f3113a.getTextSize()), Float.valueOf(this.f3113a.getTextScaleX()), Float.valueOf(this.f3113a.getTextSkewX()), Float.valueOf(this.f3113a.getLetterSpacing()), Integer.valueOf(this.f3113a.getFlags()), this.f3113a.getTextLocale(), this.f3113a.getTypeface(), Boolean.valueOf(this.f3113a.isElegantTextHeight()), this.f3114b, Integer.valueOf(this.f3115c), Integer.valueOf(this.f3116d));
            }
            if (i2 >= 18) {
                return b.g.k.c.b(Float.valueOf(this.f3113a.getTextSize()), Float.valueOf(this.f3113a.getTextScaleX()), Float.valueOf(this.f3113a.getTextSkewX()), Integer.valueOf(this.f3113a.getFlags()), this.f3113a.getTextLocale(), this.f3113a.getTypeface(), this.f3114b, Integer.valueOf(this.f3115c), Integer.valueOf(this.f3116d));
            }
            return i2 >= 17 ? b.g.k.c.b(Float.valueOf(this.f3113a.getTextSize()), Float.valueOf(this.f3113a.getTextScaleX()), Float.valueOf(this.f3113a.getTextSkewX()), Integer.valueOf(this.f3113a.getFlags()), this.f3113a.getTextLocale(), this.f3113a.getTypeface(), this.f3114b, Integer.valueOf(this.f3115c), Integer.valueOf(this.f3116d)) : b.g.k.c.b(Float.valueOf(this.f3113a.getTextSize()), Float.valueOf(this.f3113a.getTextScaleX()), Float.valueOf(this.f3113a.getTextSkewX()), Integer.valueOf(this.f3113a.getFlags()), this.f3113a.getTypeface(), this.f3114b, Integer.valueOf(this.f3115c), Integer.valueOf(this.f3116d));
        }

        public String toString() {
            StringBuilder sb = new StringBuilder("{");
            sb.append("textSize=" + this.f3113a.getTextSize());
            sb.append(", textScaleX=" + this.f3113a.getTextScaleX());
            sb.append(", textSkewX=" + this.f3113a.getTextSkewX());
            int i2 = Build.VERSION.SDK_INT;
            if (i2 >= 21) {
                sb.append(", letterSpacing=" + this.f3113a.getLetterSpacing());
                sb.append(", elegantTextHeight=" + this.f3113a.isElegantTextHeight());
            }
            if (i2 >= 24) {
                sb.append(", textLocale=" + this.f3113a.getTextLocales());
            } else if (i2 >= 17) {
                sb.append(", textLocale=" + this.f3113a.getTextLocale());
            }
            sb.append(", typeface=" + this.f3113a.getTypeface());
            if (i2 >= 26) {
                sb.append(", variationSettings=" + this.f3113a.getFontVariationSettings());
            }
            sb.append(", textDir=" + this.f3114b);
            sb.append(", breakStrategy=" + this.f3115c);
            sb.append(", hyphenationFrequency=" + this.f3116d);
            sb.append("}");
            return sb.toString();
        }

        public a(PrecomputedText.Params params) {
            this.f3113a = params.getTextPaint();
            this.f3114b = params.getTextDirection();
            this.f3115c = params.getBreakStrategy();
            this.f3116d = params.getHyphenationFrequency();
            this.f3117e = Build.VERSION.SDK_INT < 29 ? null : params;
        }
    }
}
