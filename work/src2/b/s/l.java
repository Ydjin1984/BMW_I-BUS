package b.s;

import android.view.ViewGroup;

/* JADX INFO: compiled from: Scene.java */
/* JADX INFO: loaded from: classes.dex */
public class l {
    private ViewGroup f3542a;
    private Runnable f3543b;

    public static l b(ViewGroup viewGroup) {
        return (l) viewGroup.getTag(j.f3522c);
    }

    static void c(ViewGroup viewGroup, l lVar) {
        viewGroup.setTag(j.f3522c, lVar);
    }

    public void a() {
        Runnable runnable;
        if (b(this.f3542a) != this || (runnable = this.f3543b) == null) {
            return;
        }
        runnable.run();
    }
}
