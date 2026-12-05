package androidx.media;

import androidx.versionedparcelable.a;

/* JADX INFO: loaded from: classes.dex */
public final class AudioAttributesImplBaseParcelizer {
    public static AudioAttributesImplBase read(a aVar) {
        AudioAttributesImplBase audioAttributesImplBase = new AudioAttributesImplBase();
        audioAttributesImplBase.f1786a = aVar.p(audioAttributesImplBase.f1786a, 1);
        audioAttributesImplBase.f1787b = aVar.p(audioAttributesImplBase.f1787b, 2);
        audioAttributesImplBase.f1788c = aVar.p(audioAttributesImplBase.f1788c, 3);
        audioAttributesImplBase.f1789d = aVar.p(audioAttributesImplBase.f1789d, 4);
        return audioAttributesImplBase;
    }

    public static void write(AudioAttributesImplBase audioAttributesImplBase, a aVar) {
        aVar.x(false, false);
        aVar.F(audioAttributesImplBase.f1786a, 1);
        aVar.F(audioAttributesImplBase.f1787b, 2);
        aVar.F(audioAttributesImplBase.f1788c, 3);
        aVar.F(audioAttributesImplBase.f1789d, 4);
    }
}
