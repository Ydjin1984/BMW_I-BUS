package c.a.a.a.e;

import java.text.DecimalFormat;

/* JADX INFO: compiled from: DefaultAxisValueFormatter.java */
/* JADX INFO: loaded from: classes.dex */
public class a extends c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    protected DecimalFormat f3781a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    protected int f3782b;

    public a(int i2) {
        this.f3782b = i2;
        StringBuffer stringBuffer = new StringBuffer();
        for (int i3 = 0; i3 < i2; i3++) {
            if (i3 == 0) {
                stringBuffer.append(".");
            }
            stringBuffer.append("0");
        }
        this.f3781a = new DecimalFormat("###,###,###,##0" + stringBuffer.toString());
    }

    @Override // c.a.a.a.e.c
    public String d(float f2) {
        return this.f3781a.format(f2);
    }

    public int e() {
        return this.f3782b;
    }
}
