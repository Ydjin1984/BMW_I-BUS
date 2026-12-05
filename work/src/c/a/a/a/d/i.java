package c.a.a.a.d;

import c.a.a.a.d.j;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: compiled from: DataSet.java */
/* JADX INFO: loaded from: classes.dex */
public abstract class i<T extends j> extends f<T> {
    protected List<T> s;
    protected float t;
    protected float u;
    protected float v;
    protected float w;

    /* JADX INFO: compiled from: DataSet.java */
    public enum a {
        UP,
        DOWN,
        CLOSEST
    }

    public i(List<T> list, String str) {
        super(str);
        this.s = null;
        this.t = -3.4028235E38f;
        this.u = Float.MAX_VALUE;
        this.v = -3.4028235E38f;
        this.w = Float.MAX_VALUE;
        this.s = list;
        if (list == null) {
            this.s = new ArrayList();
        }
        U();
    }

    @Override // c.a.a.a.g.b.d
    public float C() {
        return this.t;
    }

    @Override // c.a.a.a.g.b.d
    public T E(int i2) {
        return this.s.get(i2);
    }

    @Override // c.a.a.a.g.b.d
    public int F(j jVar) {
        return this.s.indexOf(jVar);
    }

    @Override // c.a.a.a.g.b.d
    public T M(float f2, float f3) {
        return (T) z(f2, f3, a.CLOSEST);
    }

    @Override // c.a.a.a.g.b.d
    public void N(float f2, float f3) {
        List<T> list = this.s;
        if (list == null || list.isEmpty()) {
            return;
        }
        this.t = -3.4028235E38f;
        this.u = Float.MAX_VALUE;
        int iY = Y(f3, Float.NaN, a.UP);
        for (int iY2 = Y(f2, Float.NaN, a.DOWN); iY2 <= iY; iY2++) {
            X(this.s.get(iY2));
        }
    }

    public void U() {
        List<T> list = this.s;
        if (list == null || list.isEmpty()) {
            return;
        }
        this.t = -3.4028235E38f;
        this.u = Float.MAX_VALUE;
        this.v = -3.4028235E38f;
        this.w = Float.MAX_VALUE;
        Iterator<T> it = this.s.iterator();
        while (it.hasNext()) {
            V(it.next());
        }
    }

    protected abstract void V(T t);

    protected void W(T t) {
        if (t.o() < this.w) {
            this.w = t.o();
        }
        if (t.o() > this.v) {
            this.v = t.o();
        }
    }

    protected void X(T t) {
        if (t.l() < this.u) {
            this.u = t.l();
        }
        if (t.l() > this.t) {
            this.t = t.l();
        }
    }

    public int Y(float f2, float f3, a aVar) {
        int i2;
        T t;
        List<T> list = this.s;
        if (list == null || list.isEmpty()) {
            return -1;
        }
        int i3 = 0;
        int size = this.s.size() - 1;
        while (i3 < size) {
            int i4 = (i3 + size) / 2;
            float fO = this.s.get(i4).o() - f2;
            int i5 = i4 + 1;
            float fO2 = this.s.get(i5).o() - f2;
            float fAbs = Math.abs(fO);
            float fAbs2 = Math.abs(fO2);
            if (fAbs2 >= fAbs) {
                if (fAbs >= fAbs2) {
                    double d2 = fO;
                    if (d2 < 0.0d) {
                        if (d2 < 0.0d) {
                        }
                    }
                }
                size = i4;
            }
            i3 = i5;
        }
        if (size == -1) {
            return size;
        }
        float fO3 = this.s.get(size).o();
        if (aVar == a.UP) {
            if (fO3 < f2 && size < this.s.size() - 1) {
                size++;
            }
        } else if (aVar == a.DOWN && fO3 > f2 && size > 0) {
            size--;
        }
        if (Float.isNaN(f3)) {
            return size;
        }
        while (size > 0 && this.s.get(size - 1).o() == fO3) {
            size--;
        }
        float fL = this.s.get(size).l();
        loop2: while (true) {
            i2 = size;
            do {
                size++;
                if (size >= this.s.size()) {
                    break loop2;
                }
                t = this.s.get(size);
                if (t.o() != fO3) {
                    break loop2;
                }
            } while (Math.abs(t.l() - f3) >= Math.abs(fL - f3));
            fL = f3;
        }
        return i2;
    }

    public String Z() {
        StringBuffer stringBuffer = new StringBuffer();
        StringBuilder sb = new StringBuilder();
        sb.append("DataSet, label: ");
        sb.append(i() == null ? "" : i());
        sb.append(", entries: ");
        sb.append(this.s.size());
        sb.append("\n");
        stringBuffer.append(sb.toString());
        return stringBuffer.toString();
    }

    @Override // c.a.a.a.g.b.d
    public List<T> b(float f2) {
        ArrayList arrayList = new ArrayList();
        int size = this.s.size() - 1;
        int i2 = 0;
        while (i2 <= size) {
            int i3 = (size + i2) / 2;
            T t = this.s.get(i3);
            if (f2 == t.o()) {
                while (i3 > 0 && this.s.get(i3 - 1).o() == f2) {
                    i3--;
                }
                int size2 = this.s.size();
                while (i3 < size2) {
                    T t2 = this.s.get(i3);
                    if (t2.o() != f2) {
                        break;
                    }
                    arrayList.add(t2);
                    i3++;
                }
                break;
            }
            if (f2 > t.o()) {
                i2 = i3 + 1;
            } else {
                size = i3 - 1;
            }
        }
        return arrayList;
    }

    @Override // c.a.a.a.g.b.d
    public float j() {
        return this.v;
    }

    @Override // c.a.a.a.g.b.d
    public float k() {
        return this.u;
    }

    public String toString() {
        StringBuffer stringBuffer = new StringBuffer();
        stringBuffer.append(Z());
        for (int i2 = 0; i2 < this.s.size(); i2++) {
            stringBuffer.append(this.s.get(i2).toString() + " ");
        }
        return stringBuffer.toString();
    }

    @Override // c.a.a.a.g.b.d
    public int u() {
        return this.s.size();
    }

    @Override // c.a.a.a.g.b.d
    public float w() {
        return this.w;
    }

    @Override // c.a.a.a.g.b.d
    public T z(float f2, float f3, a aVar) {
        int iY = Y(f2, f3, aVar);
        if (iY > -1) {
            return this.s.get(iY);
        }
        return null;
    }
}
