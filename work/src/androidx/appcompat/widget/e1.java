package androidx.appcompat.widget;

import android.text.TextUtils;
import android.util.Log;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.accessibility.AccessibilityManager;

/* JADX INFO: compiled from: TooltipCompatHandler.java */
/* JADX INFO: loaded from: classes.dex */
class e1 implements View.OnLongClickListener, View.OnHoverListener, View.OnAttachStateChangeListener {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static e1 f648b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static e1 f649c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private final View f650d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private final CharSequence f651e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private final int f652f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private final Runnable f653g = new a();

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private final Runnable f654h = new b();

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private int f655i;
    private int j;
    private f1 k;
    private boolean l;

    /* JADX INFO: compiled from: TooltipCompatHandler.java */
    class a implements Runnable {
        a() {
        }

        @Override // java.lang.Runnable
        public void run() {
            e1.this.g(false);
        }
    }

    /* JADX INFO: compiled from: TooltipCompatHandler.java */
    class b implements Runnable {
        b() {
        }

        @Override // java.lang.Runnable
        public void run() {
            e1.this.c();
        }
    }

    private e1(View view, CharSequence charSequence) {
        this.f650d = view;
        this.f651e = charSequence;
        this.f652f = b.g.l.c0.c(ViewConfiguration.get(view.getContext()));
        b();
        view.setOnLongClickListener(this);
        view.setOnHoverListener(this);
    }

    private void a() {
        this.f650d.removeCallbacks(this.f653g);
    }

    private void b() {
        this.f655i = Integer.MAX_VALUE;
        this.j = Integer.MAX_VALUE;
    }

    private void d() {
        this.f650d.postDelayed(this.f653g, ViewConfiguration.getLongPressTimeout());
    }

    private static void e(e1 e1Var) {
        e1 e1Var2 = f648b;
        if (e1Var2 != null) {
            e1Var2.a();
        }
        f648b = e1Var;
        if (e1Var != null) {
            e1Var.d();
        }
    }

    public static void f(View view, CharSequence charSequence) {
        e1 e1Var = f648b;
        if (e1Var != null && e1Var.f650d == view) {
            e(null);
        }
        if (!TextUtils.isEmpty(charSequence)) {
            new e1(view, charSequence);
            return;
        }
        e1 e1Var2 = f649c;
        if (e1Var2 != null && e1Var2.f650d == view) {
            e1Var2.c();
        }
        view.setOnLongClickListener(null);
        view.setLongClickable(false);
        view.setOnHoverListener(null);
    }

    private boolean h(MotionEvent motionEvent) {
        int x = (int) motionEvent.getX();
        int y = (int) motionEvent.getY();
        if (Math.abs(x - this.f655i) <= this.f652f && Math.abs(y - this.j) <= this.f652f) {
            return false;
        }
        this.f655i = x;
        this.j = y;
        return true;
    }

    void c() {
        if (f649c == this) {
            f649c = null;
            f1 f1Var = this.k;
            if (f1Var != null) {
                f1Var.c();
                this.k = null;
                b();
                this.f650d.removeOnAttachStateChangeListener(this);
            } else {
                Log.e("TooltipCompatHandler", "sActiveHandler.mPopup == null");
            }
        }
        if (f648b == this) {
            e(null);
        }
        this.f650d.removeCallbacks(this.f654h);
    }

    void g(boolean z) {
        long j;
        int longPressTimeout;
        long j2;
        if (b.g.l.b0.T(this.f650d)) {
            e(null);
            e1 e1Var = f649c;
            if (e1Var != null) {
                e1Var.c();
            }
            f649c = this;
            this.l = z;
            f1 f1Var = new f1(this.f650d.getContext());
            this.k = f1Var;
            f1Var.e(this.f650d, this.f655i, this.j, this.l, this.f651e);
            this.f650d.addOnAttachStateChangeListener(this);
            if (this.l) {
                j2 = 2500;
            } else {
                if ((b.g.l.b0.N(this.f650d) & 1) == 1) {
                    j = 3000;
                    longPressTimeout = ViewConfiguration.getLongPressTimeout();
                } else {
                    j = 15000;
                    longPressTimeout = ViewConfiguration.getLongPressTimeout();
                }
                j2 = j - ((long) longPressTimeout);
            }
            this.f650d.removeCallbacks(this.f654h);
            this.f650d.postDelayed(this.f654h, j2);
        }
    }

    @Override // android.view.View.OnHoverListener
    public boolean onHover(View view, MotionEvent motionEvent) {
        if (this.k != null && this.l) {
            return false;
        }
        AccessibilityManager accessibilityManager = (AccessibilityManager) this.f650d.getContext().getSystemService("accessibility");
        if (accessibilityManager.isEnabled() && accessibilityManager.isTouchExplorationEnabled()) {
            return false;
        }
        int action = motionEvent.getAction();
        if (action != 7) {
            if (action == 10) {
                b();
                c();
            }
        } else if (this.f650d.isEnabled() && this.k == null && h(motionEvent)) {
            e(this);
        }
        return false;
    }

    @Override // android.view.View.OnLongClickListener
    public boolean onLongClick(View view) {
        this.f655i = view.getWidth() / 2;
        this.j = view.getHeight() / 2;
        g(true);
        return true;
    }

    @Override // android.view.View.OnAttachStateChangeListener
    public void onViewAttachedToWindow(View view) {
    }

    @Override // android.view.View.OnAttachStateChangeListener
    public void onViewDetachedFromWindow(View view) {
        c();
    }
}
