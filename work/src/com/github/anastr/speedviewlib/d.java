package com.github.anastr.speedviewlib;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final /* synthetic */ int[] f6362a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final /* synthetic */ int[] f6363b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final /* synthetic */ int[] f6364c;

    static {
        int[] iArr = new int[c.a.values().length];
        f6362a = iArr;
        iArr[c.a.LEFT.ordinal()] = 1;
        c.a aVar = c.a.TOP_LEFT;
        iArr[aVar.ordinal()] = 2;
        c.a aVar2 = c.a.BOTTOM_LEFT;
        iArr[aVar2.ordinal()] = 3;
        iArr[c.a.RIGHT.ordinal()] = 4;
        c.a aVar3 = c.a.TOP_RIGHT;
        iArr[aVar3.ordinal()] = 5;
        c.a aVar4 = c.a.BOTTOM_RIGHT;
        iArr[aVar4.ordinal()] = 6;
        int[] iArr2 = new int[c.a.values().length];
        f6363b = iArr2;
        iArr2[c.a.TOP.ordinal()] = 1;
        iArr2[aVar.ordinal()] = 2;
        iArr2[aVar3.ordinal()] = 3;
        iArr2[c.a.BOTTOM.ordinal()] = 4;
        iArr2[aVar2.ordinal()] = 5;
        iArr2[aVar4.ordinal()] = 6;
        int[] iArr3 = new int[com.github.anastr.speedviewlib.e.d.a.c.values().length];
        f6364c = iArr3;
        iArr3[com.github.anastr.speedviewlib.e.d.a.c.TopIndicator.ordinal()] = 1;
        iArr3[com.github.anastr.speedviewlib.e.d.a.c.CenterIndicator.ordinal()] = 2;
        iArr3[com.github.anastr.speedviewlib.e.d.a.c.BottomIndicator.ordinal()] = 3;
        iArr3[com.github.anastr.speedviewlib.e.d.a.c.TopSpeedometer.ordinal()] = 4;
        iArr3[com.github.anastr.speedviewlib.e.d.a.c.QuarterSpeedometer.ordinal()] = 5;
        iArr3[com.github.anastr.speedviewlib.e.d.a.c.CenterSpeedometer.ordinal()] = 6;
    }
}
