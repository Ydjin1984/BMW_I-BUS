package b.e.b.b;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.DashPathEffect;
import android.graphics.Paint;
import android.graphics.Rect;
import android.os.Build;
import android.os.Bundle;
import android.util.Log;
import android.view.Display;
import android.view.MotionEvent;
import android.view.View;
import android.view.animation.Interpolator;
import androidx.constraintlayout.widget.ConstraintLayout;
import b.g.l.s;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.concurrent.CopyOnWriteArrayList;

/* JADX INFO: compiled from: MotionLayout.java */
/* JADX INFO: loaded from: classes.dex */
public class j extends ConstraintLayout implements s {
    public static boolean z;
    l A;
    private d A0;
    Interpolator B;
    private Runnable B0;
    Interpolator C;
    private int[] C0;
    float D;
    int D0;
    private int E;
    private int E0;
    int F;
    private boolean F0;
    private int G;
    f G0;
    private int H;
    private boolean H0;
    private int I;
    ArrayList<Integer> I0;
    private boolean J;
    HashMap<View, g> K;
    private long L;
    private float M;
    float N;
    float O;
    private long P;
    float Q;
    private boolean R;
    boolean S;
    private e T;
    int U;
    c V;
    private boolean W;
    private b.e.b.a.a a0;
    private b.e.b.b.b b0;
    int c0;
    int d0;
    int e0;
    int f0;
    boolean g0;
    float h0;
    float i0;
    long j0;
    float k0;
    private boolean l0;
    private ArrayList<h> m0;
    private ArrayList<h> n0;
    private ArrayList<h> o0;
    private CopyOnWriteArrayList<e> p0;
    private int q0;
    private long r0;
    private float s0;
    private int t0;
    private float u0;
    boolean v0;
    protected boolean w0;
    float x0;
    private b.e.a.k.a.c y0;
    private boolean z0;

    /* JADX INFO: compiled from: MotionLayout.java */
    class a implements Runnable {
        a() {
        }

        @Override // java.lang.Runnable
        public void run() {
            j.this.A0.a();
        }
    }

    /* JADX INFO: compiled from: MotionLayout.java */
    static /* synthetic */ class b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        static final /* synthetic */ int[] f2938a;

        static {
            int[] iArr = new int[f.values().length];
            f2938a = iArr;
            try {
                iArr[f.UNDEFINED.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                f2938a[f.SETUP.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                f2938a[f.MOVING.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                f2938a[f.FINISHED.ordinal()] = 4;
            } catch (NoSuchFieldError unused4) {
            }
        }
    }

    /* JADX INFO: compiled from: MotionLayout.java */
    private class c {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        int[] f2939a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        float[] f2940b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        Paint f2941c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        Paint f2942d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        Paint f2943e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        Paint f2944f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        Paint f2945g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        private float[] f2946h;
        DashPathEffect n;
        int q;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        final int f2947i = -21965;
        final int j = -2067046;
        final int k = -13391360;
        final int l = 1996488704;
        final int m = 10;
        Rect o = new Rect();
        boolean p = false;

        public c() {
            this.q = 1;
            Paint paint = new Paint();
            this.f2941c = paint;
            paint.setAntiAlias(true);
            this.f2941c.setColor(-21965);
            this.f2941c.setStrokeWidth(2.0f);
            this.f2941c.setStyle(Paint.Style.STROKE);
            Paint paint2 = new Paint();
            this.f2942d = paint2;
            paint2.setAntiAlias(true);
            this.f2942d.setColor(-2067046);
            this.f2942d.setStrokeWidth(2.0f);
            this.f2942d.setStyle(Paint.Style.STROKE);
            Paint paint3 = new Paint();
            this.f2943e = paint3;
            paint3.setAntiAlias(true);
            this.f2943e.setColor(-13391360);
            this.f2943e.setStrokeWidth(2.0f);
            this.f2943e.setStyle(Paint.Style.STROKE);
            Paint paint4 = new Paint();
            this.f2944f = paint4;
            paint4.setAntiAlias(true);
            this.f2944f.setColor(-13391360);
            this.f2944f.setTextSize(j.this.getContext().getResources().getDisplayMetrics().density * 12.0f);
            this.f2946h = new float[8];
            Paint paint5 = new Paint();
            this.f2945g = paint5;
            paint5.setAntiAlias(true);
            DashPathEffect dashPathEffect = new DashPathEffect(new float[]{4.0f, 8.0f}, 0.0f);
            this.n = dashPathEffect;
            this.f2943e.setPathEffect(dashPathEffect);
            this.f2940b = new float[100];
            this.f2939a = new int[50];
            if (this.p) {
                this.f2941c.setStrokeWidth(8.0f);
                this.f2945g.setStrokeWidth(8.0f);
                this.f2942d.setStrokeWidth(8.0f);
                this.q = 4;
            }
        }
    }

    /* JADX INFO: compiled from: MotionLayout.java */
    class d {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        float f2948a = Float.NaN;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        float f2949b = Float.NaN;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        int f2950c = -1;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        int f2951d = -1;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        final String f2952e = "motion.progress";

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        final String f2953f = "motion.velocity";

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        final String f2954g = "motion.StartState";

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        final String f2955h = "motion.EndState";

        d() {
        }

        void a() {
            int i2 = this.f2950c;
            if (i2 != -1 || this.f2951d != -1) {
                if (i2 == -1) {
                    j.this.Q(this.f2951d);
                } else {
                    int i3 = this.f2951d;
                    if (i3 == -1) {
                        j.this.N(i2, -1, -1);
                    } else {
                        j.this.O(i2, i3);
                    }
                }
                j.this.setState(f.SETUP);
            }
            if (Float.isNaN(this.f2949b)) {
                if (Float.isNaN(this.f2948a)) {
                    return;
                }
                j.this.setProgress(this.f2948a);
            } else {
                j.this.M(this.f2948a, this.f2949b);
                this.f2948a = Float.NaN;
                this.f2949b = Float.NaN;
                this.f2950c = -1;
                this.f2951d = -1;
            }
        }

        public Bundle b() {
            Bundle bundle = new Bundle();
            bundle.putFloat("motion.progress", this.f2948a);
            bundle.putFloat("motion.velocity", this.f2949b);
            bundle.putInt("motion.StartState", this.f2950c);
            bundle.putInt("motion.EndState", this.f2951d);
            return bundle;
        }

        public void c() {
            this.f2951d = j.this.G;
            this.f2950c = j.this.E;
            this.f2949b = j.this.getVelocity();
            this.f2948a = j.this.getProgress();
        }

        public void d(int i2) {
            this.f2951d = i2;
        }

        public void e(float f2) {
            this.f2948a = f2;
        }

        public void f(int i2) {
            this.f2950c = i2;
        }

        public void g(Bundle bundle) {
            this.f2948a = bundle.getFloat("motion.progress");
            this.f2949b = bundle.getFloat("motion.velocity");
            this.f2950c = bundle.getInt("motion.StartState");
            this.f2951d = bundle.getInt("motion.EndState");
        }

        public void h(float f2) {
            this.f2949b = f2;
        }
    }

    /* JADX INFO: compiled from: MotionLayout.java */
    public interface e {
        void a(j jVar, int i2, int i3);

        void b(j jVar, int i2, int i3, float f2);

        void c(j jVar, int i2);
    }

    /* JADX INFO: compiled from: MotionLayout.java */
    enum f {
        UNDEFINED,
        SETUP,
        MOVING,
        FINISHED
    }

    private void G() {
        CopyOnWriteArrayList<e> copyOnWriteArrayList;
        if ((this.T == null && ((copyOnWriteArrayList = this.p0) == null || copyOnWriteArrayList.isEmpty())) || this.u0 == this.N) {
            return;
        }
        if (this.t0 != -1) {
            e eVar = this.T;
            if (eVar != null) {
                eVar.a(this, this.E, this.G);
            }
            CopyOnWriteArrayList<e> copyOnWriteArrayList2 = this.p0;
            if (copyOnWriteArrayList2 != null) {
                Iterator<e> it = copyOnWriteArrayList2.iterator();
                while (it.hasNext()) {
                    it.next().a(this, this.E, this.G);
                }
            }
            this.v0 = true;
        }
        this.t0 = -1;
        float f2 = this.N;
        this.u0 = f2;
        e eVar2 = this.T;
        if (eVar2 != null) {
            eVar2.b(this, this.E, this.G, f2);
        }
        CopyOnWriteArrayList<e> copyOnWriteArrayList3 = this.p0;
        if (copyOnWriteArrayList3 != null) {
            Iterator<e> it2 = copyOnWriteArrayList3.iterator();
            while (it2.hasNext()) {
                it2.next().b(this, this.E, this.G, this.N);
            }
        }
        this.v0 = true;
    }

    private void K() {
        CopyOnWriteArrayList<e> copyOnWriteArrayList;
        if (this.T == null && ((copyOnWriteArrayList = this.p0) == null || copyOnWriteArrayList.isEmpty())) {
            return;
        }
        this.v0 = false;
        for (Integer num : this.I0) {
            e eVar = this.T;
            if (eVar != null) {
                eVar.c(this, num.intValue());
            }
            CopyOnWriteArrayList<e> copyOnWriteArrayList2 = this.p0;
            if (copyOnWriteArrayList2 != null) {
                Iterator<e> it = copyOnWriteArrayList2.iterator();
                while (it.hasNext()) {
                    it.next().c(this, num.intValue());
                }
            }
        }
        this.I0.clear();
    }

    void E(float f2) {
        if (this.A == null) {
            return;
        }
        float f3 = this.O;
        float f4 = this.N;
        if (f3 != f4 && this.R) {
            this.O = f4;
        }
        if (this.O == f2) {
            return;
        }
        this.W = false;
        this.Q = f2;
        throw null;
    }

    void F(boolean z2) {
        boolean z3;
        int i2;
        float interpolation;
        boolean z4;
        boolean z5;
        if (this.P == -1) {
            this.P = getNanoTime();
        }
        float f2 = this.O;
        if (f2 > 0.0f && f2 < 1.0f) {
            this.F = -1;
        }
        if (this.l0 || (this.S && (z2 || this.Q != f2))) {
            float fSignum = Math.signum(this.Q - f2);
            long nanoTime = getNanoTime();
            Interpolator interpolator = this.B;
            float f3 = !(interpolator instanceof i) ? (((nanoTime - this.P) * fSignum) * 1.0E-9f) / this.M : 0.0f;
            float f4 = this.O + f3;
            if (this.R) {
                f4 = this.Q;
            }
            if ((fSignum <= 0.0f || f4 < this.Q) && (fSignum > 0.0f || f4 > this.Q)) {
                z3 = false;
            } else {
                f4 = this.Q;
                this.S = false;
                z3 = true;
            }
            this.O = f4;
            this.N = f4;
            this.P = nanoTime;
            if (interpolator == null || z3) {
                this.D = f3;
            } else {
                if (this.W) {
                    interpolation = interpolator.getInterpolation((nanoTime - this.L) * 1.0E-9f);
                    Interpolator interpolator2 = this.B;
                    if (interpolator2 == this.a0) {
                        throw null;
                    }
                    this.O = interpolation;
                    this.P = nanoTime;
                    if (interpolator2 instanceof i) {
                        float fA = ((i) interpolator2).a();
                        this.D = fA;
                        int i3 = ((Math.abs(fA) * this.M) > 1.0E-5f ? 1 : ((Math.abs(fA) * this.M) == 1.0E-5f ? 0 : -1));
                        if (fA > 0.0f && interpolation >= 1.0f) {
                            this.O = 1.0f;
                            this.S = false;
                            interpolation = 1.0f;
                        }
                        if (fA < 0.0f && interpolation <= 0.0f) {
                            this.O = 0.0f;
                            this.S = false;
                            f4 = 0.0f;
                        }
                    }
                } else {
                    interpolation = interpolator.getInterpolation(f4);
                    Interpolator interpolator3 = this.B;
                    if (interpolator3 instanceof i) {
                        this.D = ((i) interpolator3).a();
                    } else {
                        this.D = ((interpolator3.getInterpolation(f4 + f3) - interpolation) * fSignum) / f3;
                    }
                }
                f4 = interpolation;
            }
            if (Math.abs(this.D) > 1.0E-5f) {
                setState(f.MOVING);
            }
            if ((fSignum > 0.0f && f4 >= this.Q) || (fSignum <= 0.0f && f4 <= this.Q)) {
                f4 = this.Q;
                this.S = false;
            }
            if (f4 >= 1.0f || f4 <= 0.0f) {
                this.S = false;
                setState(f.FINISHED);
            }
            int childCount = getChildCount();
            this.l0 = false;
            long nanoTime2 = getNanoTime();
            this.x0 = f4;
            Interpolator interpolator4 = this.C;
            float interpolation2 = interpolator4 == null ? f4 : interpolator4.getInterpolation(f4);
            Interpolator interpolator5 = this.C;
            if (interpolator5 != null) {
                float interpolation3 = interpolator5.getInterpolation((fSignum / this.M) + f4);
                this.D = interpolation3;
                this.D = interpolation3 - this.C.getInterpolation(f4);
            }
            for (int i4 = 0; i4 < childCount; i4++) {
                View childAt = getChildAt(i4);
                g gVar = this.K.get(childAt);
                if (gVar != null) {
                    this.l0 = gVar.c(childAt, interpolation2, nanoTime2, this.y0) | this.l0;
                }
            }
            boolean z6 = (fSignum > 0.0f && f4 >= this.Q) || (fSignum <= 0.0f && f4 <= this.Q);
            if (!this.l0 && !this.S && z6) {
                setState(f.FINISHED);
            }
            if (this.w0) {
                requestLayout();
            }
            boolean z7 = (!z6) | this.l0;
            this.l0 = z7;
            if (f4 <= 0.0f && (i2 = this.E) != -1 && this.F != i2) {
                this.F = i2;
                throw null;
            }
            if (f4 >= 1.0d) {
                int i5 = this.F;
                int i6 = this.G;
                if (i5 != i6) {
                    this.F = i6;
                    throw null;
                }
            }
            if (z7 || this.S) {
                invalidate();
            } else if ((fSignum > 0.0f && f4 == 1.0f) || (fSignum < 0.0f && f4 == 0.0f)) {
                setState(f.FINISHED);
            }
            if (!this.l0 && !this.S && ((fSignum > 0.0f && f4 == 1.0f) || (fSignum < 0.0f && f4 == 0.0f))) {
                J();
            }
        }
        float f5 = this.O;
        if (f5 < 1.0f) {
            if (f5 <= 0.0f) {
                int i7 = this.F;
                int i8 = this.E;
                z5 = i7 != i8;
                this.F = i8;
            } else {
                z4 = false;
            }
            this.H0 |= z4;
            if (z4 && !this.z0) {
                requestLayout();
            }
            this.N = this.O;
        }
        int i9 = this.F;
        int i10 = this.G;
        z5 = i9 != i10;
        this.F = i10;
        z4 = z5;
        this.H0 |= z4;
        if (z4) {
            requestLayout();
        }
        this.N = this.O;
    }

    protected void H() {
        int iIntValue;
        CopyOnWriteArrayList<e> copyOnWriteArrayList;
        if ((this.T != null || ((copyOnWriteArrayList = this.p0) != null && !copyOnWriteArrayList.isEmpty())) && this.t0 == -1) {
            this.t0 = this.F;
            if (this.I0.isEmpty()) {
                iIntValue = -1;
            } else {
                ArrayList<Integer> arrayList = this.I0;
                iIntValue = arrayList.get(arrayList.size() - 1).intValue();
            }
            int i2 = this.F;
            if (iIntValue != i2 && i2 != -1) {
                this.I0.add(Integer.valueOf(i2));
            }
        }
        K();
        Runnable runnable = this.B0;
        if (runnable != null) {
            runnable.run();
        }
        int[] iArr = this.C0;
        if (iArr == null || this.D0 <= 0) {
            return;
        }
        Q(iArr[0]);
        int[] iArr2 = this.C0;
        System.arraycopy(iArr2, 1, iArr2, 0, iArr2.length - 1);
        this.D0--;
    }

    public l.a I(int i2) {
        throw null;
    }

    void J() {
        if (this.A != null) {
            throw null;
        }
    }

    public void L() {
        throw null;
    }

    public void M(float f2, float f3) {
        if (!isAttachedToWindow()) {
            if (this.A0 == null) {
                this.A0 = new d();
            }
            this.A0.e(f2);
            this.A0.h(f3);
            return;
        }
        setProgress(f2);
        setState(f.MOVING);
        this.D = f3;
        if (f3 != 0.0f) {
            E(f3 <= 0.0f ? 0.0f : 1.0f);
        } else {
            if (f2 == 0.0f || f2 == 1.0f) {
                return;
            }
            E(f2 <= 0.5f ? 0.0f : 1.0f);
        }
    }

    public void N(int i2, int i3, int i4) {
        setState(f.SETUP);
        this.F = i2;
        this.E = -1;
        this.G = -1;
        androidx.constraintlayout.widget.c cVar = this.m;
        if (cVar != null) {
            cVar.d(i2, i3, i4);
        } else if (this.A != null) {
            throw null;
        }
    }

    public void O(int i2, int i3) {
        if (isAttachedToWindow()) {
            if (this.A == null) {
                return;
            }
            this.E = i2;
            this.G = i3;
            throw null;
        }
        if (this.A0 == null) {
            this.A0 = new d();
        }
        this.A0.f(i2);
        this.A0.d(i3);
    }

    public void P() {
        E(1.0f);
        this.B0 = null;
    }

    public void Q(int i2) {
        if (isAttachedToWindow()) {
            R(i2, -1, -1);
            return;
        }
        if (this.A0 == null) {
            this.A0 = new d();
        }
        this.A0.d(i2);
    }

    public void R(int i2, int i3, int i4) {
        S(i2, i3, i4, -1);
    }

    public void S(int i2, int i3, int i4, int i5) {
        if (this.A != null) {
            throw null;
        }
        int i6 = this.F;
        if (i6 == i2) {
            return;
        }
        if (this.E == i2) {
            E(0.0f);
            if (i5 > 0) {
                this.M = i5 / 1000.0f;
                return;
            }
            return;
        }
        if (this.G == i2) {
            E(1.0f);
            if (i5 > 0) {
                this.M = i5 / 1000.0f;
                return;
            }
            return;
        }
        this.G = i2;
        if (i6 != -1) {
            O(i6, i2);
            E(1.0f);
            this.O = 0.0f;
            P();
            if (i5 > 0) {
                this.M = i5 / 1000.0f;
                return;
            }
            return;
        }
        this.W = false;
        this.Q = 1.0f;
        this.N = 0.0f;
        this.O = 0.0f;
        this.P = getNanoTime();
        this.L = getNanoTime();
        this.R = false;
        this.B = null;
        if (i5 == -1) {
            throw null;
        }
        this.E = -1;
        throw null;
    }

    @Override // androidx.constraintlayout.widget.ConstraintLayout, android.view.ViewGroup, android.view.View
    protected void dispatchDraw(Canvas canvas) {
        ArrayList<h> arrayList = this.o0;
        if (arrayList != null) {
            Iterator<h> it = arrayList.iterator();
            while (it.hasNext()) {
                it.next().x(canvas);
            }
        }
        F(false);
        if (this.A != null) {
            throw null;
        }
        super.dispatchDraw(canvas);
        if (this.A == null) {
            return;
        }
        if ((this.U & 1) == 1 && !isInEditMode()) {
            this.q0++;
            long nanoTime = getNanoTime();
            long j = this.r0;
            if (j != -1) {
                long j2 = nanoTime - j;
                if (j2 > 200000000) {
                    this.s0 = ((int) ((this.q0 / (j2 * 1.0E-9f)) * 100.0f)) / 100.0f;
                    this.q0 = 0;
                    this.r0 = nanoTime;
                }
            } else {
                this.r0 = nanoTime;
            }
            Paint paint = new Paint();
            paint.setTextSize(42.0f);
            float progress = ((int) (getProgress() * 1000.0f)) / 10.0f;
            float f2 = this.s0;
            String strC = b.e.b.b.a.c(this, this.E);
            StringBuilder sb = new StringBuilder(String.valueOf(strC).length() + 24);
            sb.append(f2);
            sb.append(" fps ");
            sb.append(strC);
            sb.append(" -> ");
            String strValueOf = String.valueOf(sb.toString());
            String strC2 = b.e.b.b.a.c(this, this.G);
            int i2 = this.F;
            String strC3 = i2 == -1 ? "undefined" : b.e.b.b.a.c(this, i2);
            StringBuilder sb2 = new StringBuilder(strValueOf.length() + 36 + String.valueOf(strC2).length() + String.valueOf(strC3).length());
            sb2.append(strValueOf);
            sb2.append(strC2);
            sb2.append(" (progress: ");
            sb2.append(progress);
            sb2.append(" ) state=");
            sb2.append(strC3);
            String string = sb2.toString();
            paint.setColor(-16777216);
            canvas.drawText(string, 11.0f, getHeight() - 29, paint);
            paint.setColor(-7864184);
            canvas.drawText(string, 10.0f, getHeight() - 30, paint);
        }
        if (this.U > 1) {
            if (this.V != null) {
                throw null;
            }
            this.V = new c();
            throw null;
        }
        ArrayList<h> arrayList2 = this.o0;
        if (arrayList2 != null) {
            Iterator<h> it2 = arrayList2.iterator();
            while (it2.hasNext()) {
                it2.next().w(canvas);
            }
        }
    }

    public int[] getConstraintSetIds() {
        if (this.A == null) {
            return null;
        }
        throw null;
    }

    public int getCurrentState() {
        return this.F;
    }

    public ArrayList<l.a> getDefinedTransitions() {
        if (this.A == null) {
            return null;
        }
        throw null;
    }

    public b.e.b.b.b getDesignTool() {
        if (this.b0 == null) {
            this.b0 = new b.e.b.b.b(this);
        }
        return this.b0;
    }

    public int getEndState() {
        return this.G;
    }

    protected long getNanoTime() {
        return System.nanoTime();
    }

    public float getProgress() {
        return this.O;
    }

    public l getScene() {
        return this.A;
    }

    public int getStartState() {
        return this.E;
    }

    public float getTargetPosition() {
        return this.Q;
    }

    public Bundle getTransitionState() {
        if (this.A0 == null) {
            this.A0 = new d();
        }
        this.A0.c();
        return this.A0.b();
    }

    public long getTransitionTimeMs() {
        if (this.A == null) {
            return (long) (this.M * 1000.0f);
        }
        throw null;
    }

    public float getVelocity() {
        return this.D;
    }

    @Override // b.g.l.r
    public void h(View view, View view2, int i2, int i3) {
        this.j0 = getNanoTime();
        this.k0 = 0.0f;
        this.h0 = 0.0f;
        this.i0 = 0.0f;
    }

    @Override // b.g.l.r
    public void i(View view, int i2) {
        if (this.A != null && this.k0 != 0.0f) {
            throw null;
        }
    }

    @Override // android.view.View
    public boolean isAttachedToWindow() {
        if (Build.VERSION.SDK_INT >= 19) {
            return super.isAttachedToWindow();
        }
        return getWindowToken() != null;
    }

    @Override // b.g.l.r
    public void j(View view, int i2, int i3, int[] iArr, int i4) {
        if (this.A != null) {
            throw null;
        }
    }

    @Override // b.g.l.s
    public void m(View view, int i2, int i3, int i4, int i5, int i6, int[] iArr) {
        if (this.g0 || i2 != 0 || i3 != 0) {
            iArr[0] = iArr[0] + i4;
            iArr[1] = iArr[1] + i5;
        }
        this.g0 = false;
    }

    @Override // b.g.l.r
    public void n(View view, int i2, int i3, int i4, int i5, int i6) {
    }

    @Override // b.g.l.r
    public boolean o(View view, View view2, int i2, int i3) {
        if (this.A == null) {
            return false;
        }
        throw null;
    }

    @Override // android.view.ViewGroup, android.view.View
    protected void onAttachedToWindow() {
        Display display;
        super.onAttachedToWindow();
        if (Build.VERSION.SDK_INT >= 17 && (display = getDisplay()) != null) {
            this.E0 = display.getRotation();
        }
        if (this.A != null && this.F != -1) {
            throw null;
        }
        J();
        d dVar = this.A0;
        if (dVar == null) {
            if (this.A != null) {
                throw null;
            }
        } else if (this.F0) {
            post(new a());
        } else {
            dVar.a();
        }
    }

    @Override // android.view.ViewGroup
    public boolean onInterceptTouchEvent(MotionEvent motionEvent) {
        if (this.A == null || !this.J) {
            return false;
        }
        throw null;
    }

    @Override // androidx.constraintlayout.widget.ConstraintLayout, android.view.ViewGroup, android.view.View
    protected void onLayout(boolean z2, int i2, int i3, int i4, int i5) {
        this.z0 = true;
        try {
            if (this.A == null) {
                super.onLayout(z2, i2, i3, i4, i5);
                return;
            }
            int i6 = i4 - i2;
            int i7 = i5 - i3;
            if (this.e0 != i6 || this.f0 != i7) {
                L();
                F(true);
            }
            this.e0 = i6;
            this.f0 = i7;
            this.c0 = i6;
            this.d0 = i7;
        } finally {
            this.z0 = false;
        }
    }

    @Override // androidx.constraintlayout.widget.ConstraintLayout, android.view.View
    protected void onMeasure(int i2, int i3) {
        if (this.A == null) {
            super.onMeasure(i2, i3);
            return;
        }
        if (this.H == i2) {
            int i4 = this.I;
        }
        if (this.H0) {
            this.H0 = false;
            J();
            K();
        }
        boolean z2 = this.j;
        this.H = i2;
        this.I = i3;
        throw null;
    }

    @Override // android.view.ViewGroup, android.view.ViewParent, b.g.l.t
    public boolean onNestedFling(View view, float f2, float f3, boolean z2) {
        return false;
    }

    @Override // android.view.ViewGroup, android.view.ViewParent, b.g.l.t
    public boolean onNestedPreFling(View view, float f2, float f3) {
        return false;
    }

    @Override // android.view.View
    public void onRtlPropertiesChanged(int i2) {
        if (this.A == null) {
            return;
        }
        r();
        throw null;
    }

    @Override // android.view.View
    public boolean onTouchEvent(MotionEvent motionEvent) {
        if (this.A == null || !this.J) {
            return super.onTouchEvent(motionEvent);
        }
        throw null;
    }

    @Override // androidx.constraintlayout.widget.ConstraintLayout, android.view.ViewGroup
    public void onViewAdded(View view) {
        super.onViewAdded(view);
        if (view instanceof h) {
            h hVar = (h) view;
            if (this.p0 == null) {
                this.p0 = new CopyOnWriteArrayList<>();
            }
            this.p0.add(hVar);
            if (hVar.v()) {
                if (this.m0 == null) {
                    this.m0 = new ArrayList<>();
                }
                this.m0.add(hVar);
            }
            if (hVar.u()) {
                if (this.n0 == null) {
                    this.n0 = new ArrayList<>();
                }
                this.n0.add(hVar);
            }
            if (hVar.t()) {
                if (this.o0 == null) {
                    this.o0 = new ArrayList<>();
                }
                this.o0.add(hVar);
            }
        }
    }

    @Override // androidx.constraintlayout.widget.ConstraintLayout, android.view.ViewGroup
    public void onViewRemoved(View view) {
        super.onViewRemoved(view);
        ArrayList<h> arrayList = this.m0;
        if (arrayList != null) {
            arrayList.remove(view);
        }
        ArrayList<h> arrayList2 = this.n0;
        if (arrayList2 != null) {
            arrayList2.remove(view);
        }
    }

    @Override // androidx.constraintlayout.widget.ConstraintLayout, android.view.View, android.view.ViewParent
    public void requestLayout() {
        if (!this.w0 && this.F == -1 && this.A != null) {
            throw null;
        }
        super.requestLayout();
    }

    public void setDebugMode(int i2) {
        this.U = i2;
        invalidate();
    }

    public void setDelayedApplicationOfInitialState(boolean z2) {
        this.F0 = z2;
    }

    public void setInteractionEnabled(boolean z2) {
        this.J = z2;
    }

    public void setInterpolatedProgress(float f2) {
        if (this.A == null) {
            setProgress(f2);
        } else {
            setState(f.MOVING);
            throw null;
        }
    }

    public void setOnHide(float f2) {
        ArrayList<h> arrayList = this.n0;
        if (arrayList != null) {
            int size = arrayList.size();
            for (int i2 = 0; i2 < size; i2++) {
                this.n0.get(i2).setProgress(f2);
            }
        }
    }

    public void setOnShow(float f2) {
        ArrayList<h> arrayList = this.m0;
        if (arrayList != null) {
            int size = arrayList.size();
            for (int i2 = 0; i2 < size; i2++) {
                this.m0.get(i2).setProgress(f2);
            }
        }
    }

    public void setProgress(float f2) {
        if (f2 < 0.0f || f2 > 1.0f) {
            Log.w("MotionLayout", "Warning! Progress is defined for values between 0.0 and 1.0 inclusive");
        }
        if (!isAttachedToWindow()) {
            if (this.A0 == null) {
                this.A0 = new d();
            }
            this.A0.e(f2);
            return;
        }
        if (f2 <= 0.0f) {
            if (this.O == 1.0f && this.F == this.G) {
                setState(f.MOVING);
            }
            this.F = this.E;
            if (this.O == 0.0f) {
                setState(f.FINISHED);
            }
        } else if (f2 >= 1.0f) {
            if (this.O == 0.0f && this.F == this.E) {
                setState(f.MOVING);
            }
            this.F = this.G;
            if (this.O == 1.0f) {
                setState(f.FINISHED);
            }
        } else {
            this.F = -1;
            setState(f.MOVING);
        }
        if (this.A == null) {
            return;
        }
        this.R = true;
        this.Q = f2;
        this.N = f2;
        this.P = -1L;
        this.L = -1L;
        this.B = null;
        this.S = true;
        invalidate();
    }

    public void setScene(l lVar) {
        r();
        throw null;
    }

    void setStartState(int i2) {
        if (isAttachedToWindow()) {
            this.F = i2;
            return;
        }
        if (this.A0 == null) {
            this.A0 = new d();
        }
        this.A0.f(i2);
        this.A0.d(i2);
    }

    void setState(f fVar) {
        f fVar2 = f.FINISHED;
        if (fVar == fVar2 && this.F == -1) {
            return;
        }
        f fVar3 = this.G0;
        this.G0 = fVar;
        f fVar4 = f.MOVING;
        if (fVar3 == fVar4 && fVar == fVar4) {
            G();
        }
        int i2 = b.f2938a[fVar3.ordinal()];
        if (i2 != 1 && i2 != 2) {
            if (i2 == 3 && fVar == fVar2) {
                H();
                return;
            }
            return;
        }
        if (fVar == fVar4) {
            G();
        }
        if (fVar == fVar2) {
            H();
        }
    }

    public void setTransition(int i2) {
        if (this.A == null) {
            return;
        }
        I(i2);
        throw null;
    }

    public void setTransitionDuration(int i2) {
        if (this.A != null) {
            throw null;
        }
        Log.e("MotionLayout", "MotionScene not defined");
    }

    public void setTransitionListener(e eVar) {
        this.T = eVar;
    }

    public void setTransitionState(Bundle bundle) {
        if (this.A0 == null) {
            this.A0 = new d();
        }
        this.A0.g(bundle);
        if (isAttachedToWindow()) {
            this.A0.a();
        }
    }

    @Override // androidx.constraintlayout.widget.ConstraintLayout
    protected void t(int i2) {
        this.m = null;
    }

    @Override // android.view.View
    public String toString() {
        Context context = getContext();
        String strA = b.e.b.b.a.a(context, this.E);
        String strA2 = b.e.b.b.a.a(context, this.G);
        float f2 = this.O;
        float f3 = this.D;
        StringBuilder sb = new StringBuilder(String.valueOf(strA).length() + 47 + String.valueOf(strA2).length());
        sb.append(strA);
        sb.append("->");
        sb.append(strA2);
        sb.append(" (pos:");
        sb.append(f2);
        sb.append(" Dpos/Dt:");
        sb.append(f3);
        return sb.toString();
    }

    protected void setTransition(l.a aVar) {
        throw null;
    }
}
