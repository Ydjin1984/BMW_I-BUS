package com.github.anastr.speedviewlib.e.c;

import android.content.Context;
import android.content.res.Resources;
import android.graphics.Canvas;
import android.graphics.Paint;
import com.github.anastr.speedviewlib.e.c.c;
import java.util.Observable;

/* JADX INFO: compiled from: Indicator.kt */
/* JADX INFO: loaded from: classes.dex */
public abstract class c<I extends c<? extends I>> extends Observable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final a f6378a = new a(null);

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private Paint f6379b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final float f6380c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private com.github.anastr.speedviewlib.c f6381d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private float f6382e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private int f6383f;

    /* JADX INFO: compiled from: Indicator.kt */
    public static final class a {
        private a() {
        }

        public final c<?> a(Context context, com.github.anastr.speedviewlib.c cVar, b bVar) {
            c gVar;
            e.t.d.i.g(context, "context");
            e.t.d.i.g(cVar, "speedometer");
            e.t.d.i.g(bVar, "indicator");
            switch (com.github.anastr.speedviewlib.e.c.b.f6377a[bVar.ordinal()]) {
                case 1:
                    gVar = new g(context);
                    break;
                case 2:
                    gVar = new h(context);
                    break;
                case 3:
                    gVar = new i(context);
                    break;
                case 4:
                    gVar = new k(context);
                    break;
                case 5:
                    gVar = new j(context);
                    break;
                case 6:
                    gVar = new e(context, 1.0f);
                    break;
                case 7:
                    gVar = new e(context, 0.5f);
                    break;
                case 8:
                    gVar = new e(context, 0.25f);
                    break;
                case 9:
                    gVar = new d(context);
                    break;
                case 10:
                    gVar = new f(context);
                    break;
                default:
                    throw new e.h();
            }
            return gVar.n(cVar);
        }

        public /* synthetic */ a(e.t.d.g gVar) {
            this();
        }
    }

    /* JADX INFO: compiled from: Indicator.kt */
    public enum b {
        NoIndicator,
        NormalIndicator,
        NormalSmallIndicator,
        TriangleIndicator,
        SpindleIndicator,
        LineIndicator,
        HalfLineIndicator,
        QuarterLineIndicator,
        KiteIndicator,
        NeedleIndicator
    }

    public c(Context context) {
        e.t.d.i.g(context, "context");
        this.f6379b = new Paint(1);
        Resources resources = context.getResources();
        e.t.d.i.b(resources, "context.resources");
        this.f6380c = resources.getDisplayMetrics().density;
        int i2 = (int) 4280391411L;
        this.f6383f = i2;
        this.f6379b.setColor(i2);
    }

    public final float a(float f2) {
        return f2 * this.f6380c;
    }

    public abstract void b(Canvas canvas, float f2);

    public float c() {
        return e();
    }

    public final float d() {
        com.github.anastr.speedviewlib.c cVar = this.f6381d;
        if (cVar == null) {
            return 0.0f;
        }
        if (cVar == null) {
            e.t.d.i.n();
        }
        return cVar.getSize() / 2.0f;
    }

    public final float e() {
        com.github.anastr.speedviewlib.c cVar = this.f6381d;
        if (cVar == null) {
            return 0.0f;
        }
        if (cVar == null) {
            e.t.d.i.n();
        }
        return cVar.getSize() / 2.0f;
    }

    public final int f() {
        return this.f6383f;
    }

    protected final Paint g() {
        return this.f6379b;
    }

    public final float h() {
        return e() > c() ? c() : e();
    }

    protected final com.github.anastr.speedviewlib.c i() {
        return this.f6381d;
    }

    public float j() {
        com.github.anastr.speedviewlib.c cVar = this.f6381d;
        if (cVar == null) {
            return 0.0f;
        }
        if (cVar == null) {
            e.t.d.i.n();
        }
        return cVar.getPadding();
    }

    public final float k() {
        com.github.anastr.speedviewlib.c cVar = this.f6381d;
        if (cVar != null) {
            return cVar.getSize() - (cVar.getPadding() * 2.0f);
        }
        return 0.0f;
    }

    public final float l() {
        return this.f6382e;
    }

    public final void m(int i2) {
        this.f6383f = i2;
        if (this.f6381d != null) {
            p();
        }
        setChanged();
        notifyObservers(null);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final I n(com.github.anastr.speedviewlib.c cVar) {
        e.t.d.i.g(cVar, "speedometer");
        deleteObservers();
        addObserver(cVar);
        this.f6381d = cVar;
        p();
        return this;
    }

    public final void o(float f2) {
        this.f6382e = f2;
        if (this.f6381d != null) {
            p();
        }
        setChanged();
        notifyObservers(null);
    }

    public abstract void p();
}
