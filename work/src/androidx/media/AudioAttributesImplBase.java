package androidx.media;

import java.util.Arrays;

/* JADX INFO: loaded from: classes.dex */
class AudioAttributesImplBase implements AudioAttributesImpl {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    int f1786a = 0;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    int f1787b = 0;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    int f1788c = 0;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    int f1789d = -1;

    AudioAttributesImplBase() {
    }

    public int a() {
        return this.f1787b;
    }

    public int b() {
        int i2 = this.f1788c;
        int iC = c();
        if (iC == 6) {
            i2 |= 4;
        } else if (iC == 7) {
            i2 |= 1;
        }
        return i2 & 273;
    }

    public int c() {
        int i2 = this.f1789d;
        return i2 != -1 ? i2 : AudioAttributesCompat.a(false, this.f1788c, this.f1786a);
    }

    public int d() {
        return this.f1786a;
    }

    public boolean equals(Object obj) {
        if (!(obj instanceof AudioAttributesImplBase)) {
            return false;
        }
        AudioAttributesImplBase audioAttributesImplBase = (AudioAttributesImplBase) obj;
        return this.f1787b == audioAttributesImplBase.a() && this.f1788c == audioAttributesImplBase.b() && this.f1786a == audioAttributesImplBase.d() && this.f1789d == audioAttributesImplBase.f1789d;
    }

    public int hashCode() {
        return Arrays.hashCode(new Object[]{Integer.valueOf(this.f1787b), Integer.valueOf(this.f1788c), Integer.valueOf(this.f1786a), Integer.valueOf(this.f1789d)});
    }

    public String toString() {
        StringBuilder sb = new StringBuilder("AudioAttributesCompat:");
        if (this.f1789d != -1) {
            sb.append(" stream=");
            sb.append(this.f1789d);
            sb.append(" derived");
        }
        sb.append(" usage=");
        sb.append(AudioAttributesCompat.b(this.f1786a));
        sb.append(" content=");
        sb.append(this.f1787b);
        sb.append(" flags=0x");
        sb.append(Integer.toHexString(this.f1788c).toUpperCase());
        return sb.toString();
    }
}
