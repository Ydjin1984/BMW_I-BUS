package b.g.l.k0;

import android.os.Bundle;
import android.text.style.ClickableSpan;
import android.view.View;

/* JADX INFO: compiled from: AccessibilityClickableSpanCompat.java */
/* JADX INFO: loaded from: classes.dex */
public final class a extends ClickableSpan {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final int f3231b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final c f3232c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private final int f3233d;

    public a(int i2, c cVar, int i3) {
        this.f3231b = i2;
        this.f3232c = cVar;
        this.f3233d = i3;
    }

    @Override // android.text.style.ClickableSpan
    public void onClick(View view) {
        Bundle bundle = new Bundle();
        bundle.putInt("ACCESSIBILITY_CLICKABLE_SPAN_ID", this.f3231b);
        this.f3232c.R(this.f3233d, bundle);
    }
}
