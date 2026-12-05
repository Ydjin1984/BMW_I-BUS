package c.a.a.a.c;

import android.graphics.DashPathEffect;
import android.graphics.Paint;

/* JADX INFO: compiled from: LimitLine.java */
/* JADX INFO: loaded from: classes.dex */
public class g extends b {

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private float f3730g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private float f3731h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private int f3732i;
    private Paint.Style j;
    private String k;
    private DashPathEffect l;
    private a m;

    /* JADX INFO: compiled from: LimitLine.java */
    public enum a {
        LEFT_TOP,
        LEFT_BOTTOM,
        RIGHT_TOP,
        RIGHT_BOTTOM
    }

    public DashPathEffect i() {
        return this.l;
    }

    public String j() {
        return this.k;
    }

    public a k() {
        return this.m;
    }

    public float l() {
        return this.f3730g;
    }

    public int m() {
        return this.f3732i;
    }

    public float n() {
        return this.f3731h;
    }

    public Paint.Style o() {
        return this.j;
    }
}
