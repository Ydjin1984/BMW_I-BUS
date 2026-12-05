package c.b.a.b.z;

import android.graphics.Typeface;

/* JADX INFO: compiled from: CancelableFontCallback.java */
/* JADX INFO: loaded from: classes.dex */
public final class a extends f {
    private final Typeface f4167a;
    private final InterfaceC0088a f4168b;
    private boolean f4169c;
    /* JADX INFO: compiled from: CancelableFontCallback.java */
    public interface InterfaceC0088a {
        void a(Typeface typeface);
    }

    public a(InterfaceC0088a interfaceC0088a, Typeface typeface) {
        this.f4167a = typeface;
        this.f4168b = interfaceC0088a;
    }

    private void d(Typeface typeface) {
        if (this.f4169c) {
            return;
        }
        this.f4168b.a(typeface);
    }

    @Override // c.b.a.b.z.f
    public void a(int i2) {
        d(this.f4167a);
    }

    @Override // c.b.a.b.z.f
    public void b(Typeface typeface, boolean z) {
        d(typeface);
    }

    public void c() {
        this.f4169c = true;
    }
}
