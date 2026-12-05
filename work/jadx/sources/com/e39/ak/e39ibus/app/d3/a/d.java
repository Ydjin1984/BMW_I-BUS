package com.e39.ak.e39ibus.app.d3.a;

/* JADX INFO: compiled from: PL2303Ids.java */
/* JADX INFO: loaded from: classes.dex */
public class d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final a[] f4990a = {new a(1189, 16423), new a(1659, 8963), new a(1659, 1211), new a(1659, 4660), new a(1659, 43680), new a(1659, 43682), new a(1659, 1553), new a(1659, 1554), new a(1659, 1545), new a(1659, 13082), new a(1659, 775), new a(1659, 1123), new a(1367, 8200), new a(1351, 8200), new a(1211, 2563), new a(1211, 2574), new a(1390, 20483), new a(1390, 20484), new a(3770, 4224), new a(3770, 8320), new a(3575, 1568), new a(1412, 45056), new a(9336, 8200), new a(5203, 16422), new a(1841, 1320), new a(24969, 8296), new a(4599, 735), new a(1256, 32769), new a(4597, 1), new a(4597, 3), new a(4597, 4), new a(4597, 5), new a(1861, 1), new a(1931, 4660), new a(4277, 44144), new a(1947, 39), new a(1043, 8449), new a(3669, 4363), new a(1841, 8195), new a(1293, 599), new a(1423, 38688), new a(4598, 8193), new a(1962, 42), new a(1453, 4026), new a(21362, 8963), new a(1008, 2873), new a(1008, 12601), new a(1008, 12857), new a(1008, 13604), new a(1208, 1313), new a(1208, 1314), new a(1356, 1079), new a(4525, 1), new a(2915, 25904), new a(2956, 8963), new a(4362, 4432), new a(1367, 8200)};

    /* JADX INFO: compiled from: PL2303Ids.java */
    private static class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public int f4991a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public int f4992b;

        public a(int i2, int i3) {
            this.f4991a = i2;
            this.f4992b = i3;
        }
    }

    public static boolean a(int i2, int i3) {
        int i4 = 0;
        while (true) {
            a[] aVarArr = f4990a;
            if (i4 > aVarArr.length - 1) {
                return false;
            }
            if (aVarArr[i4].f4991a == i2 && aVarArr[i4].f4992b == i3) {
                return true;
            }
            i4++;
        }
    }
}
