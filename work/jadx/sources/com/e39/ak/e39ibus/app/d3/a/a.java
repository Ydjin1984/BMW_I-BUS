package com.e39.ak.e39ibus.app.d3.a;

/* JADX INFO: compiled from: CH34xIds.java */
/* JADX INFO: loaded from: classes.dex */
public class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final C0100a[] f4981a = {new C0100a(17224, 21795), new C0100a(6790, 29987), new C0100a(6790, 21795), new C0100a(6790, 1093)};

    /* JADX INFO: renamed from: com.e39.ak.e39ibus.app.d3.a.a$a, reason: collision with other inner class name */
    /* JADX INFO: compiled from: CH34xIds.java */
    private static class C0100a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public int f4982a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public int f4983b;

        public C0100a(int i2, int i3) {
            this.f4982a = i2;
            this.f4983b = i3;
        }
    }

    public static boolean a(int i2, int i3) {
        int i4 = 0;
        while (true) {
            C0100a[] c0100aArr = f4981a;
            if (i4 > c0100aArr.length - 1) {
                return false;
            }
            if (c0100aArr[i4].f4982a == i2 && c0100aArr[i4].f4983b == i3) {
                return true;
            }
            i4++;
        }
    }
}
