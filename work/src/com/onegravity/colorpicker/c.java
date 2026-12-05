package com.onegravity.colorpicker;

import android.annotation.SuppressLint;
import android.content.Context;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;

/* JADX INFO: compiled from: ColorWheelComponent.java */
/* JADX INFO: loaded from: classes.dex */
public class c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final e f7176a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final int f7177b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final boolean f7178c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private final int f7179d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private ColorWheelView f7180e;

    c(int i2, int i3, boolean z, e eVar) {
        this.f7177b = i2;
        this.f7179d = i3;
        this.f7178c = z;
        this.f7176a = eVar;
    }

    void a(int i2) {
        this.f7180e.setColor(i2);
    }

    @SuppressLint({"InflateParams"})
    View b(Context context) {
        View viewInflate = LayoutInflater.from(context).inflate(i.f7212c, (ViewGroup) null);
        this.f7180e = (ColorWheelView) viewInflate.findViewById(h.f7207g);
        ValueBar valueBar = (ValueBar) viewInflate.findViewById(h.j);
        if (valueBar != null) {
            this.f7180e.c(valueBar);
        }
        SaturationBar saturationBar = (SaturationBar) viewInflate.findViewById(h.f7209i);
        if (saturationBar != null) {
            this.f7180e.b(saturationBar);
        }
        OpacityBar opacityBar = (OpacityBar) viewInflate.findViewById(h.f7206f);
        if (opacityBar != null) {
            if (this.f7178c) {
                this.f7180e.a(opacityBar);
            }
            opacityBar.setVisibility(this.f7178c ? 0 : 8);
        }
        this.f7180e.setOldCenterColor(this.f7177b);
        this.f7180e.setColor(this.f7179d);
        this.f7180e.setOnColorChangedListener(this.f7176a);
        return viewInflate;
    }

    void c() {
    }
}
