package com.e39.ak.e39ibus.app.gl;

/* JADX INFO: compiled from: cameraCB.java */
/* JADX INFO: loaded from: classes.dex */
class c implements com.e39.ak.e39ibus.app.f3.e.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    final GLFrameSurface f5159a;

    c(GLFrameSurface gLFrameSurface) {
        this.f5159a = gLFrameSurface;
    }

    @Override // com.e39.ak.e39ibus.app.f3.e.a
    public void a(boolean z) {
        GLFrameSurface gLFrameSurface = this.f5159a;
        gLFrameSurface.f5142b = true;
        gLFrameSurface.f5143c = 0;
        gLFrameSurface.b();
        this.f5159a.requestRender();
        b bVar = this.f5159a.f5145e;
        if (bVar != null) {
            bVar.a(z);
        }
    }

    @Override // com.e39.ak.e39ibus.app.f3.e.a
    public void b() {
        GLFrameSurface gLFrameSurface = this.f5159a;
        gLFrameSurface.f5142b = false;
        gLFrameSurface.f5143c = 0;
        gLFrameSurface.requestRender();
    }
}
