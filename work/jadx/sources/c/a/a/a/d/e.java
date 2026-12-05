package c.a.a.a.d;

import android.graphics.Color;
import c.a.a.a.d.j;
import java.util.List;

/* JADX INFO: compiled from: BarLineScatterCandleBubbleDataSet.java */
/* JADX INFO: loaded from: classes.dex */
public abstract class e<T extends j> extends i<T> implements c.a.a.a.g.b.b<T> {
    protected int x;

    public e(List<T> list, String str) {
        super(list, str);
        this.x = Color.rgb(255, 187, 115);
    }

    @Override // c.a.a.a.g.b.b
    public int p() {
        return this.x;
    }
}
