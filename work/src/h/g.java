package h;

import e.t.d.i;
import java.util.Arrays;

/* JADX INFO: compiled from: SegmentedByteString.kt */
/* JADX INFO: loaded from: classes.dex */
public final class g extends d {

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private final transient byte[][] f7542g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private final transient int[] f7543h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public g(c cVar, int i2) {
        super(d.f7526b.d());
        i.g(cVar, "buffer");
        b.b(cVar.f(), 0L, i2);
        e eVar = cVar.f7524d;
        int i3 = 0;
        int i4 = 0;
        int i5 = 0;
        while (i4 < i2) {
            if (eVar == null) {
                i.n();
            }
            int i6 = eVar.f7534d;
            int i7 = eVar.f7533c;
            if (i6 == i7) {
                throw new AssertionError("s.limit == s.pos");
            }
            i4 += i6 - i7;
            i5++;
            eVar = eVar.f7537g;
        }
        byte[][] bArr = new byte[i5][];
        this.f7543h = new int[i5 * 2];
        e eVar2 = cVar.f7524d;
        int i8 = 0;
        while (i3 < i2) {
            if (eVar2 == null) {
                i.n();
            }
            bArr[i8] = eVar2.f7532b;
            int i9 = eVar2.f7534d;
            int i10 = eVar2.f7533c;
            i3 += i9 - i10;
            if (i3 > i2) {
                i3 = i2;
            }
            int[] iArr = this.f7543h;
            iArr[i8] = i3;
            iArr[i8 + i5] = i10;
            eVar2.f7535e = true;
            i8++;
            eVar2 = eVar2.f7537g;
        }
        this.f7542g = bArr;
    }

    private final int q(int i2) {
        int iBinarySearch = Arrays.binarySearch(this.f7543h, 0, this.f7542g.length, i2 + 1);
        return iBinarySearch >= 0 ? iBinarySearch : iBinarySearch ^ (-1);
    }

    private final d s() {
        return new d(r());
    }

    @Override // h.d
    public boolean equals(Object obj) {
        if (obj == this) {
            return true;
        }
        if (obj instanceof d) {
            d dVar = (d) obj;
            if (dVar.n() == n() && p(0, dVar, 0, n())) {
                return true;
            }
        }
        return false;
    }

    @Override // h.d
    public int g() {
        return this.f7543h[this.f7542g.length - 1];
    }

    @Override // h.d
    public int hashCode() {
        int iF = f();
        if (iF != 0) {
            return iF;
        }
        int length = this.f7542g.length;
        int i2 = 0;
        int i3 = 0;
        int i4 = 1;
        while (i2 < length) {
            byte[] bArr = this.f7542g[i2];
            int[] iArr = this.f7543h;
            int i5 = iArr[length + i2];
            int i6 = iArr[i2];
            int i7 = (i6 - i3) + i5;
            while (i5 < i7) {
                i4 = (i4 * 31) + bArr[i5];
                i5++;
            }
            i2++;
            i3 = i6;
        }
        l(i4);
        return i4;
    }

    @Override // h.d
    public String i() {
        return s().i();
    }

    @Override // h.d
    public byte j(int i2) {
        b.b(this.f7543h[this.f7542g.length - 1], i2, 1L);
        int iQ = q(i2);
        int i3 = iQ == 0 ? 0 : this.f7543h[iQ - 1];
        int[] iArr = this.f7543h;
        byte[][] bArr = this.f7542g;
        return bArr[iQ][(i2 - i3) + iArr[bArr.length + iQ]];
    }

    @Override // h.d
    public boolean k(int i2, byte[] bArr, int i3, int i4) {
        i.g(bArr, "other");
        if (i2 < 0 || i2 > n() - i4 || i3 < 0 || i3 > bArr.length - i4) {
            return false;
        }
        int iQ = q(i2);
        while (i4 > 0) {
            int i5 = iQ == 0 ? 0 : this.f7543h[iQ - 1];
            int iMin = Math.min(i4, ((this.f7543h[iQ] - i5) + i5) - i2);
            int[] iArr = this.f7543h;
            byte[][] bArr2 = this.f7542g;
            if (!b.a(bArr2[iQ], (i2 - i5) + iArr[bArr2.length + iQ], bArr, i3, iMin)) {
                return false;
            }
            i2 += iMin;
            i3 += iMin;
            i4 -= iMin;
            iQ++;
        }
        return true;
    }

    @Override // h.d
    public String o() {
        return s().o();
    }

    public boolean p(int i2, d dVar, int i3, int i4) {
        i.g(dVar, "other");
        if (i2 < 0 || i2 > n() - i4) {
            return false;
        }
        int iQ = q(i2);
        while (i4 > 0) {
            int i5 = iQ == 0 ? 0 : this.f7543h[iQ - 1];
            int iMin = Math.min(i4, ((this.f7543h[iQ] - i5) + i5) - i2);
            int[] iArr = this.f7543h;
            byte[][] bArr = this.f7542g;
            if (!dVar.k(i3, bArr[iQ], (i2 - i5) + iArr[bArr.length + iQ], iMin)) {
                return false;
            }
            i2 += iMin;
            i3 += iMin;
            i4 -= iMin;
            iQ++;
        }
        return true;
    }

    public byte[] r() {
        int[] iArr = this.f7543h;
        byte[][] bArr = this.f7542g;
        byte[] bArr2 = new byte[iArr[bArr.length - 1]];
        int length = bArr.length;
        int i2 = 0;
        int i3 = 0;
        while (i2 < length) {
            int[] iArr2 = this.f7543h;
            int i4 = iArr2[length + i2];
            int i5 = iArr2[i2];
            a.a(this.f7542g[i2], i4, bArr2, i3, i5 - i3);
            i2++;
            i3 = i5;
        }
        return bArr2;
    }

    @Override // h.d
    public String toString() {
        return s().toString();
    }
}
