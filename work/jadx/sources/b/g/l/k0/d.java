package b.g.l.k0;

import android.os.Build;
import android.os.Bundle;
import android.view.accessibility.AccessibilityNodeInfo;
import android.view.accessibility.AccessibilityNodeProvider;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: compiled from: AccessibilityNodeProviderCompat.java */
/* JADX INFO: loaded from: classes.dex */
public class d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final Object f3249a;

    /* JADX INFO: compiled from: AccessibilityNodeProviderCompat.java */
    static class a extends AccessibilityNodeProvider {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        final d f3250a;

        a(d dVar) {
            this.f3250a = dVar;
        }

        @Override // android.view.accessibility.AccessibilityNodeProvider
        public AccessibilityNodeInfo createAccessibilityNodeInfo(int i2) {
            b.g.l.k0.c cVarB = this.f3250a.b(i2);
            if (cVarB == null) {
                return null;
            }
            return cVarB.C0();
        }

        @Override // android.view.accessibility.AccessibilityNodeProvider
        public List<AccessibilityNodeInfo> findAccessibilityNodeInfosByText(String str, int i2) {
            List<b.g.l.k0.c> listC = this.f3250a.c(str, i2);
            if (listC == null) {
                return null;
            }
            ArrayList arrayList = new ArrayList();
            int size = listC.size();
            for (int i3 = 0; i3 < size; i3++) {
                arrayList.add(listC.get(i3).C0());
            }
            return arrayList;
        }

        @Override // android.view.accessibility.AccessibilityNodeProvider
        public boolean performAction(int i2, int i3, Bundle bundle) {
            return this.f3250a.f(i2, i3, bundle);
        }
    }

    /* JADX INFO: compiled from: AccessibilityNodeProviderCompat.java */
    static class b extends a {
        b(d dVar) {
            super(dVar);
        }

        @Override // android.view.accessibility.AccessibilityNodeProvider
        public AccessibilityNodeInfo findFocus(int i2) {
            b.g.l.k0.c cVarD = this.f3250a.d(i2);
            if (cVarD == null) {
                return null;
            }
            return cVarD.C0();
        }
    }

    /* JADX INFO: compiled from: AccessibilityNodeProviderCompat.java */
    static class c extends b {
        c(d dVar) {
            super(dVar);
        }

        @Override // android.view.accessibility.AccessibilityNodeProvider
        public void addExtraDataToAccessibilityNodeInfo(int i2, AccessibilityNodeInfo accessibilityNodeInfo, String str, Bundle bundle) {
            this.f3250a.a(i2, b.g.l.k0.c.D0(accessibilityNodeInfo), str, bundle);
        }
    }

    public d() {
        int i2 = Build.VERSION.SDK_INT;
        if (i2 >= 26) {
            this.f3249a = new c(this);
            return;
        }
        if (i2 >= 19) {
            this.f3249a = new b(this);
        } else if (i2 >= 16) {
            this.f3249a = new a(this);
        } else {
            this.f3249a = null;
        }
    }

    public void a(int i2, b.g.l.k0.c cVar, String str, Bundle bundle) {
    }

    public b.g.l.k0.c b(int i2) {
        return null;
    }

    public List<b.g.l.k0.c> c(String str, int i2) {
        return null;
    }

    public b.g.l.k0.c d(int i2) {
        return null;
    }

    public Object e() {
        return this.f3249a;
    }

    public boolean f(int i2, int i3, Bundle bundle) {
        return false;
    }

    public d(Object obj) {
        this.f3249a = obj;
    }
}
