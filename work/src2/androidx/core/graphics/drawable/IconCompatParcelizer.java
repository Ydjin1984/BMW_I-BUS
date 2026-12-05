package androidx.core.graphics.drawable;

import android.content.res.ColorStateList;
import android.os.Parcelable;

/* JADX INFO: loaded from: classes.dex */
public class IconCompatParcelizer {
    public static IconCompat read(androidx.versionedparcelable.a aVar) {
        IconCompat iconCompat = new IconCompat();
        iconCompat.f1207b = aVar.p(iconCompat.f1207b, 1);
        iconCompat.f1209d = aVar.j(iconCompat.f1209d, 2);
        iconCompat.f1210e = aVar.r(iconCompat.f1210e, 3);
        iconCompat.f1211f = aVar.p(iconCompat.f1211f, 4);
        iconCompat.f1212g = aVar.p(iconCompat.f1212g, 5);
        iconCompat.f1213h = (ColorStateList) aVar.r(iconCompat.f1213h, 6);
        iconCompat.j = aVar.t(iconCompat.j, 7);
        iconCompat.k = aVar.t(iconCompat.k, 8);
        iconCompat.l();
        return iconCompat;
    }

    public static void write(IconCompat iconCompat, androidx.versionedparcelable.a aVar) {
        aVar.x(true, true);
        iconCompat.m(aVar.f());
        int i2 = iconCompat.f1207b;
        if (-1 != i2) {
            aVar.F(i2, 1);
        }
        byte[] bArr = iconCompat.f1209d;
        if (bArr != null) {
            aVar.B(bArr, 2);
        }
        Parcelable parcelable = iconCompat.f1210e;
        if (parcelable != null) {
            aVar.H(parcelable, 3);
        }
        int i3 = iconCompat.f1211f;
        if (i3 != 0) {
            aVar.F(i3, 4);
        }
        int i4 = iconCompat.f1212g;
        if (i4 != 0) {
            aVar.F(i4, 5);
        }
        ColorStateList colorStateList = iconCompat.f1213h;
        if (colorStateList != null) {
            aVar.H(colorStateList, 6);
        }
        String str = iconCompat.j;
        if (str != null) {
            aVar.J(str, 7);
        }
        String str2 = iconCompat.k;
        if (str2 != null) {
            aVar.J(str2, 8);
        }
    }
}
