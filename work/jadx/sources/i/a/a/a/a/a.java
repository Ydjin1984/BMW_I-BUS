package i.a.a.a.a;

import java.util.Locale;

/* JADX INFO: compiled from: FuzzyScore.java */
/* JADX INFO: loaded from: classes.dex */
public class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final Locale f7546a;

    public a(Locale locale) {
        if (locale == null) {
            throw new IllegalArgumentException("Locale must not be null");
        }
        this.f7546a = locale;
    }

    public Integer a(CharSequence charSequence, CharSequence charSequence2) {
        if (charSequence == null || charSequence2 == null) {
            throw new IllegalArgumentException("Strings must not be null");
        }
        String lowerCase = charSequence.toString().toLowerCase(this.f7546a);
        String lowerCase2 = charSequence2.toString().toLowerCase(this.f7546a);
        int i2 = Integer.MIN_VALUE;
        int i3 = 0;
        int i4 = 0;
        for (int i5 = 0; i5 < lowerCase2.length(); i5++) {
            char cCharAt = lowerCase2.charAt(i5);
            boolean z = false;
            while (i4 < lowerCase.length() && !z) {
                if (cCharAt == lowerCase.charAt(i4)) {
                    i3++;
                    if (i2 + 1 == i4) {
                        i3 += 2;
                    }
                    z = true;
                    i2 = i4;
                }
                i4++;
            }
        }
        return Integer.valueOf(i3);
    }
}
