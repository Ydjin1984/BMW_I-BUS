package b.g.l;

import android.os.Build;
import android.os.Bundle;
import android.text.style.ClickableSpan;
import android.util.SparseArray;
import android.view.View;
import android.view.ViewGroup;
import android.view.accessibility.AccessibilityEvent;
import android.view.accessibility.AccessibilityNodeInfo;
import android.view.accessibility.AccessibilityNodeProvider;
import java.lang.ref.WeakReference;
import java.util.Collections;
import java.util.List;

/* JADX INFO: compiled from: AccessibilityDelegateCompat.java */
/* JADX INFO: loaded from: classes.dex */
public class d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final View.AccessibilityDelegate f3169a = new View.AccessibilityDelegate();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final View.AccessibilityDelegate f3170b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final View.AccessibilityDelegate f3171c;

    /* JADX INFO: compiled from: AccessibilityDelegateCompat.java */
    static final class a extends View.AccessibilityDelegate {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        final d f3172a;

        a(d dVar) {
            this.f3172a = dVar;
        }

        @Override // android.view.View.AccessibilityDelegate
        public boolean dispatchPopulateAccessibilityEvent(View view, AccessibilityEvent accessibilityEvent) {
            return this.f3172a.a(view, accessibilityEvent);
        }

        @Override // android.view.View.AccessibilityDelegate
        public AccessibilityNodeProvider getAccessibilityNodeProvider(View view) {
            b.g.l.k0.d dVarB = this.f3172a.b(view);
            if (dVarB != null) {
                return (AccessibilityNodeProvider) dVarB.e();
            }
            return null;
        }

        @Override // android.view.View.AccessibilityDelegate
        public void onInitializeAccessibilityEvent(View view, AccessibilityEvent accessibilityEvent) {
            this.f3172a.f(view, accessibilityEvent);
        }

        @Override // android.view.View.AccessibilityDelegate
        public void onInitializeAccessibilityNodeInfo(View view, AccessibilityNodeInfo accessibilityNodeInfo) {
            b.g.l.k0.c cVarD0 = b.g.l.k0.c.D0(accessibilityNodeInfo);
            cVarD0.s0(b0.X(view));
            cVarD0.k0(b0.S(view));
            cVarD0.o0(b0.q(view));
            cVarD0.y0(b0.L(view));
            this.f3172a.g(view, cVarD0);
            cVarD0.f(accessibilityNodeInfo.getText(), view);
            List<b.g.l.k0.c.a> listC = d.c(view);
            for (int i2 = 0; i2 < listC.size(); i2++) {
                cVarD0.b(listC.get(i2));
            }
        }

        @Override // android.view.View.AccessibilityDelegate
        public void onPopulateAccessibilityEvent(View view, AccessibilityEvent accessibilityEvent) {
            this.f3172a.h(view, accessibilityEvent);
        }

        @Override // android.view.View.AccessibilityDelegate
        public boolean onRequestSendAccessibilityEvent(ViewGroup viewGroup, View view, AccessibilityEvent accessibilityEvent) {
            return this.f3172a.i(viewGroup, view, accessibilityEvent);
        }

        @Override // android.view.View.AccessibilityDelegate
        public boolean performAccessibilityAction(View view, int i2, Bundle bundle) {
            return this.f3172a.j(view, i2, bundle);
        }

        @Override // android.view.View.AccessibilityDelegate
        public void sendAccessibilityEvent(View view, int i2) {
            this.f3172a.l(view, i2);
        }

        @Override // android.view.View.AccessibilityDelegate
        public void sendAccessibilityEventUnchecked(View view, AccessibilityEvent accessibilityEvent) {
            this.f3172a.m(view, accessibilityEvent);
        }
    }

    /* JADX INFO: compiled from: AccessibilityDelegateCompat.java */
    static class b {
        static AccessibilityNodeProvider a(View.AccessibilityDelegate accessibilityDelegate, View view) {
            return accessibilityDelegate.getAccessibilityNodeProvider(view);
        }

        static boolean b(View.AccessibilityDelegate accessibilityDelegate, View view, int i2, Bundle bundle) {
            return accessibilityDelegate.performAccessibilityAction(view, i2, bundle);
        }
    }

    public d() {
        this(f3169a);
    }

    static List<b.g.l.k0.c.a> c(View view) {
        List<b.g.l.k0.c.a> list = (List) view.getTag(b.g.c.H);
        return list == null ? Collections.emptyList() : list;
    }

    private boolean e(ClickableSpan clickableSpan, View view) {
        if (clickableSpan != null) {
            ClickableSpan[] clickableSpanArrQ = b.g.l.k0.c.q(view.createAccessibilityNodeInfo().getText());
            for (int i2 = 0; clickableSpanArrQ != null && i2 < clickableSpanArrQ.length; i2++) {
                if (clickableSpan.equals(clickableSpanArrQ[i2])) {
                    return true;
                }
            }
        }
        return false;
    }

    private boolean k(int i2, View view) {
        WeakReference weakReference;
        SparseArray sparseArray = (SparseArray) view.getTag(b.g.c.I);
        if (sparseArray == null || (weakReference = (WeakReference) sparseArray.get(i2)) == null) {
            return false;
        }
        ClickableSpan clickableSpan = (ClickableSpan) weakReference.get();
        if (!e(clickableSpan, view)) {
            return false;
        }
        clickableSpan.onClick(view);
        return true;
    }

    public boolean a(View view, AccessibilityEvent accessibilityEvent) {
        return this.f3170b.dispatchPopulateAccessibilityEvent(view, accessibilityEvent);
    }

    public b.g.l.k0.d b(View view) {
        AccessibilityNodeProvider accessibilityNodeProviderA;
        if (Build.VERSION.SDK_INT < 16 || (accessibilityNodeProviderA = b.a(this.f3170b, view)) == null) {
            return null;
        }
        return new b.g.l.k0.d(accessibilityNodeProviderA);
    }

    View.AccessibilityDelegate d() {
        return this.f3171c;
    }

    public void f(View view, AccessibilityEvent accessibilityEvent) {
        this.f3170b.onInitializeAccessibilityEvent(view, accessibilityEvent);
    }

    public void g(View view, b.g.l.k0.c cVar) {
        this.f3170b.onInitializeAccessibilityNodeInfo(view, cVar.C0());
    }

    public void h(View view, AccessibilityEvent accessibilityEvent) {
        this.f3170b.onPopulateAccessibilityEvent(view, accessibilityEvent);
    }

    public boolean i(ViewGroup viewGroup, View view, AccessibilityEvent accessibilityEvent) {
        return this.f3170b.onRequestSendAccessibilityEvent(viewGroup, view, accessibilityEvent);
    }

    public boolean j(View view, int i2, Bundle bundle) {
        List<b.g.l.k0.c.a> listC = c(view);
        boolean zB = false;
        for (int i3 = 0; i3 < listC.size(); i3++) {
            b.g.l.k0.c.a aVar = listC.get(i3);
            if (aVar.b() == i2) {
                zB = aVar.d(view, bundle);
                break;
            }
        }
        if (!zB && Build.VERSION.SDK_INT >= 16) {
            zB = b.b(this.f3170b, view, i2, bundle);
        }
        return (zB || i2 != b.g.c.f2986a || bundle == null) ? zB : k(bundle.getInt("ACCESSIBILITY_CLICKABLE_SPAN_ID", -1), view);
    }

    public void l(View view, int i2) {
        this.f3170b.sendAccessibilityEvent(view, i2);
    }

    public void m(View view, AccessibilityEvent accessibilityEvent) {
        this.f3170b.sendAccessibilityEventUnchecked(view, accessibilityEvent);
    }

    public d(View.AccessibilityDelegate accessibilityDelegate) {
        this.f3170b = accessibilityDelegate;
        this.f3171c = new a(this);
    }
}
