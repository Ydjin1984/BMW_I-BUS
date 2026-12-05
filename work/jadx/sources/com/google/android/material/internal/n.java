package com.google.android.material.internal;

import android.content.Context;
import android.graphics.Typeface;
import android.text.TextPaint;
import java.lang.ref.WeakReference;

/* JADX INFO: compiled from: TextDrawableHelper.java */
/* JADX INFO: loaded from: classes.dex */
public class n {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private float f6843c;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private c.b.a.b.z.d f6846f;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final TextPaint f6841a = new TextPaint(1);

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final c.b.a.b.z.f f6842b = new a();

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private boolean f6844d = true;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private WeakReference<b> f6845e = new WeakReference<>(null);

    /* JADX INFO: compiled from: TextDrawableHelper.java */
    class a extends c.b.a.b.z.f {
        a() {
        }

        @Override // c.b.a.b.z.f
        public void a(int i2) {
            n.this.f6844d = true;
            b bVar = (b) n.this.f6845e.get();
            if (bVar != null) {
                bVar.a();
            }
        }

        @Override // c.b.a.b.z.f
        public void b(Typeface typeface, boolean z) {
            if (z) {
                return;
            }
            n.this.f6844d = true;
            b bVar = (b) n.this.f6845e.get();
            if (bVar != null) {
                bVar.a();
            }
        }
    }

    /* JADX INFO: compiled from: TextDrawableHelper.java */
    public interface b {
        void a();

        int[] getState();

        boolean onStateChange(int[] iArr);
    }

    public n(b bVar) {
        g(bVar);
    }

    private float c(CharSequence charSequence) {
        if (charSequence == null) {
            return 0.0f;
        }
        return this.f6841a.measureText(charSequence, 0, charSequence.length());
    }

    public c.b.a.b.z.d d() {
        return this.f6846f;
    }

    public TextPaint e() {
        return this.f6841a;
    }

    public float f(String str) {
        if (!this.f6844d) {
            return this.f6843c;
        }
        float fC = c(str);
        this.f6843c = fC;
        this.f6844d = false;
        return fC;
    }

    public void g(b bVar) {
        this.f6845e = new WeakReference<>(bVar);
    }

    public void h(c.b.a.b.z.d dVar, Context context) {
        if (this.f6846f != dVar) {
            this.f6846f = dVar;
            if (dVar != null) {
                dVar.k(context, this.f6841a, this.f6842b);
                b bVar = this.f6845e.get();
                if (bVar != null) {
                    this.f6841a.drawableState = bVar.getState();
                }
                dVar.j(context, this.f6841a, this.f6842b);
                this.f6844d = true;
            }
            b bVar2 = this.f6845e.get();
            if (bVar2 != null) {
                bVar2.a();
                bVar2.onStateChange(bVar2.getState());
            }
        }
    }

    public void i(boolean z) {
        this.f6844d = z;
    }

    public void j(Context context) {
        this.f6846f.j(context, this.f6841a, this.f6842b);
    }
}
