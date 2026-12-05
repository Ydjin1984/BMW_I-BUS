package com.e39.ak.e39ibus.app.d3.a;

/* JADX INFO: compiled from: CP210xIds.java */
/* JADX INFO: loaded from: classes.dex */
public class b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final a[] f4984a = {new a(1115, 83), new a(1137, 1642), new a(1161, 57344), new a(1161, 57347), new a(1861, 4096), new a(2118, 4352), new a(2278, 21761), new a(2301, 10), new a(3053, 4352), new a(3053, 4353), new a(4047, 4099), new a(4047, 4100), new a(4047, 4102), new a(4062, 51717), new a(4262, 43558), new a(4267, 4293), new a(4277, 44144), new a(4292, 3985), new a(4292, 4353), new a(4292, 5633), new a(4292, 32778), new a(4292, 32827), new a(4292, 32836), new a(4292, 32846), new a(4292, 32851), new a(4292, 32852), new a(4292, 32870), new a(4292, 32879), new a(4292, 32890), new a(4292, 32964), new a(4292, 32970), new a(4292, 32989), new a(4292, 33014), new a(4292, 33045), new a(4292, 33085), new a(4292, 33087), new a(4292, 33098), new a(4292, 33099), new a(9221, 3), new a(4292, 33110), new a(4292, 33118), new a(4292, 33119), new a(4292, 33163), new a(4292, 33183), new a(4292, 33190), new a(4292, 33193), new a(4292, 33196), new a(4292, 33197), new a(4292, 33224), new a(4292, 33250), new a(4292, 33255), new a(4292, 33256), new a(4292, 33266), new a(4292, 33304), new a(4292, 33323), new a(4292, 33387), new a(4292, 33409), new a(4292, 33427), new a(4292, 33529), new a(4292, 33601), new a(4292, 33666), new a(4292, 33704), new a(4292, 33752), new a(4292, 33809), new a(4292, 33816), new a(4292, 33902), new a(4292, 33911), new a(4292, 34180), new a(4292, 34282), new a(4292, 34283), new a(4292, 34296), new a(4292, 34404), new a(4292, 34405), new a(4292, 34652), new a(4292, 34980), new a(4292, 34981), new a(4292, 60000), new a(4292, 60001), new a(4292, 60003), new a(4292, 60016), new a(4292, 60017), new a(4292, 60026), new a(4292, 60027), new a(4292, 60032), new a(4292, 61441), new a(4292, 61442), new a(4292, 61443), new a(4292, 61444), new a(4293, 60001), new a(4302, 60010), new a(5037, 39321), new a(5461, 4), new a(5738, 513), new a(5738, 769), new a(5738, 771), new a(5738, 772), new a(5738, 773), new a(5738, 1025), new a(5738, 257), new a(5846, 1), new a(5852, 16), new a(5852, 17), new a(5852, 18), new a(5852, 21), new a(6056, 1), new a(6056, 5), new a(6132, 43690), new a(6211, 512), new a(6383, 57359), new a(6875, 1), new a(7139, 1958), new a(7721, 258), new a(7721, 1281), new a(8121, 256), new a(8121, 512), new a(8121, 513), new a(8121, 514), new a(8121, 515), new a(8121, 768), new a(8121, 769), new a(8121, 770), new a(8121, 771), new a(8121, 1024), new a(8121, 1025), new a(8121, 1026), new a(8121, 1027), new a(8121, 1028), new a(8121, 1536), new a(8121, 1537), new a(8121, 1538), new a(8121, 1792), new a(8121, 1793), new a(12693, 61840), new a(12693, 62080), new a(12693, 62081), new a(16700, 38144)};

    /* JADX INFO: compiled from: CP210xIds.java */
    private static class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public int f4985a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public int f4986b;

        public a(int i2, int i3) {
            this.f4985a = i2;
            this.f4986b = i3;
        }
    }

    public static boolean a(int i2, int i3) {
        int i4 = 0;
        while (true) {
            a[] aVarArr = f4984a;
            if (i4 > aVarArr.length - 1) {
                return false;
            }
            if (aVarArr[i4].f4985a == i2 && aVarArr[i4].f4986b == i3) {
                return true;
            }
            i4++;
        }
    }
}
