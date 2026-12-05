package com.google.android.gms.oss.licenses;

import android.content.Context;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
final class e extends b.n.b.a<List<c.b.a.a.a.a.a>> {
    private List<c.b.a.a.a.a.a> p;

    e(Context context) {
        super(context.getApplicationContext());
    }

    /* JADX INFO: Access modifiers changed from: private */
    @Override // b.n.b.b
    /* JADX INFO: renamed from: E, reason: merged with bridge method [inline-methods] */
    public final void f(List<c.b.a.a.a.a.a> list) {
        this.p = list;
        super.f(list);
    }

    @Override // b.n.b.a
    public final /* synthetic */ List<c.b.a.a.a.a.a> B() {
        return c.b.a.a.a.a.c.e(i());
    }

    @Override // b.n.b.b
    protected final void p() {
        List<c.b.a.a.a.a.a> list = this.p;
        if (list != null) {
            f(list);
        } else {
            h();
        }
    }

    @Override // b.n.b.b
    protected final void q() {
        b();
    }
}
