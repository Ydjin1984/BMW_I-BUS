package androidx.constraintlayout.widget;

import android.content.Context;
import android.content.res.TypedArray;
import android.content.res.XmlResourceParser;
import android.os.Build;
import android.util.AttributeSet;
import android.util.Log;
import android.util.SparseIntArray;
import android.util.Xml;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import java.io.IOException;
import java.util.Arrays;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Locale;
import org.xmlpull.v1.XmlPullParser;
import org.xmlpull.v1.XmlPullParserException;

/* JADX INFO: compiled from: ConstraintSet.java */
/* JADX INFO: loaded from: classes.dex */
public class d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final int[] f964a = {0, 4, 8};

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static SparseIntArray f965b = new SparseIntArray();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static SparseIntArray f966c = new SparseIntArray();

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public String f967d = "";

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f968e = 0;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private HashMap<String, androidx.constraintlayout.widget.a> f969f = new HashMap<>();

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private boolean f970g = true;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private HashMap<Integer, a> f971h = new HashMap<>();

    /* JADX INFO: compiled from: ConstraintSet.java */
    public static class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        int f972a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        String f973b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final C0017d f974c = new C0017d();

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final c f975d = new c();

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final b f976e = new b();

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public final e f977f = new e();

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public HashMap<String, androidx.constraintlayout.widget.a> f978g = new HashMap<>();

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        C0016a f979h;

        /* JADX INFO: renamed from: androidx.constraintlayout.widget.d$a$a, reason: collision with other inner class name */
        /* JADX INFO: compiled from: ConstraintSet.java */
        static class C0016a {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            int[] f980a = new int[10];

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            int[] f981b = new int[10];

            /* JADX INFO: renamed from: c, reason: collision with root package name */
            int f982c = 0;

            /* JADX INFO: renamed from: d, reason: collision with root package name */
            int[] f983d = new int[10];

            /* JADX INFO: renamed from: e, reason: collision with root package name */
            float[] f984e = new float[10];

            /* JADX INFO: renamed from: f, reason: collision with root package name */
            int f985f = 0;

            /* JADX INFO: renamed from: g, reason: collision with root package name */
            int[] f986g = new int[5];

            /* JADX INFO: renamed from: h, reason: collision with root package name */
            String[] f987h = new String[5];

            /* JADX INFO: renamed from: i, reason: collision with root package name */
            int f988i = 0;
            int[] j = new int[4];
            boolean[] k = new boolean[4];
            int l = 0;

            C0016a() {
            }

            void a(int i2, float f2) {
                int i3 = this.f985f;
                int[] iArr = this.f983d;
                if (i3 >= iArr.length) {
                    this.f983d = Arrays.copyOf(iArr, iArr.length * 2);
                    float[] fArr = this.f984e;
                    this.f984e = Arrays.copyOf(fArr, fArr.length * 2);
                }
                int[] iArr2 = this.f983d;
                int i4 = this.f985f;
                iArr2[i4] = i2;
                float[] fArr2 = this.f984e;
                this.f985f = i4 + 1;
                fArr2[i4] = f2;
            }

            void b(int i2, int i3) {
                int i4 = this.f982c;
                int[] iArr = this.f980a;
                if (i4 >= iArr.length) {
                    this.f980a = Arrays.copyOf(iArr, iArr.length * 2);
                    int[] iArr2 = this.f981b;
                    this.f981b = Arrays.copyOf(iArr2, iArr2.length * 2);
                }
                int[] iArr3 = this.f980a;
                int i5 = this.f982c;
                iArr3[i5] = i2;
                int[] iArr4 = this.f981b;
                this.f982c = i5 + 1;
                iArr4[i5] = i3;
            }

            void c(int i2, String str) {
                int i3 = this.f988i;
                int[] iArr = this.f986g;
                if (i3 >= iArr.length) {
                    this.f986g = Arrays.copyOf(iArr, iArr.length * 2);
                    String[] strArr = this.f987h;
                    this.f987h = (String[]) Arrays.copyOf(strArr, strArr.length * 2);
                }
                int[] iArr2 = this.f986g;
                int i4 = this.f988i;
                iArr2[i4] = i2;
                String[] strArr2 = this.f987h;
                this.f988i = i4 + 1;
                strArr2[i4] = str;
            }

            void d(int i2, boolean z) {
                int i3 = this.l;
                int[] iArr = this.j;
                if (i3 >= iArr.length) {
                    this.j = Arrays.copyOf(iArr, iArr.length * 2);
                    boolean[] zArr = this.k;
                    this.k = Arrays.copyOf(zArr, zArr.length * 2);
                }
                int[] iArr2 = this.j;
                int i4 = this.l;
                iArr2[i4] = i2;
                boolean[] zArr2 = this.k;
                this.l = i4 + 1;
                zArr2[i4] = z;
            }
        }

        /* JADX INFO: Access modifiers changed from: private */
        public void f(int i2, ConstraintLayout.b bVar) {
            this.f972a = i2;
            b bVar2 = this.f976e;
            bVar2.j = bVar.f907d;
            bVar2.k = bVar.f908e;
            bVar2.l = bVar.f909f;
            bVar2.m = bVar.f910g;
            bVar2.n = bVar.f911h;
            bVar2.o = bVar.f912i;
            bVar2.p = bVar.j;
            bVar2.q = bVar.k;
            bVar2.r = bVar.l;
            bVar2.s = bVar.m;
            bVar2.t = bVar.n;
            bVar2.u = bVar.r;
            bVar2.v = bVar.s;
            bVar2.w = bVar.t;
            bVar2.x = bVar.u;
            bVar2.y = bVar.F;
            bVar2.z = bVar.G;
            bVar2.A = bVar.H;
            bVar2.B = bVar.o;
            bVar2.C = bVar.p;
            bVar2.D = bVar.q;
            bVar2.E = bVar.W;
            bVar2.F = bVar.X;
            bVar2.G = bVar.Y;
            bVar2.f997i = bVar.f906c;
            b bVar3 = this.f976e;
            bVar3.f995g = bVar.f904a;
            bVar3.f996h = bVar.f905b;
            bVar3.f993e = ((ViewGroup.MarginLayoutParams) bVar).width;
            bVar3.f994f = ((ViewGroup.MarginLayoutParams) bVar).height;
            bVar3.H = ((ViewGroup.MarginLayoutParams) bVar).leftMargin;
            bVar3.I = ((ViewGroup.MarginLayoutParams) bVar).rightMargin;
            bVar3.J = ((ViewGroup.MarginLayoutParams) bVar).topMargin;
            bVar3.K = ((ViewGroup.MarginLayoutParams) bVar).bottomMargin;
            bVar3.N = bVar.C;
            bVar3.V = bVar.L;
            bVar3.W = bVar.K;
            bVar3.Y = bVar.N;
            bVar3.X = bVar.M;
            bVar3.n0 = bVar.Z;
            bVar3.o0 = bVar.a0;
            bVar3.Z = bVar.O;
            bVar3.a0 = bVar.P;
            bVar3.b0 = bVar.S;
            bVar3.c0 = bVar.T;
            bVar3.d0 = bVar.Q;
            bVar3.e0 = bVar.R;
            bVar3.f0 = bVar.U;
            bVar3.g0 = bVar.V;
            bVar3.m0 = bVar.b0;
            bVar3.P = bVar.w;
            b bVar4 = this.f976e;
            bVar4.R = bVar.y;
            bVar4.O = bVar.v;
            bVar4.Q = bVar.x;
            bVar4.T = bVar.z;
            bVar4.S = bVar.A;
            bVar4.U = bVar.B;
            bVar4.q0 = bVar.c0;
            if (Build.VERSION.SDK_INT >= 17) {
                bVar4.L = bVar.getMarginEnd();
                this.f976e.M = bVar.getMarginStart();
            }
        }

        /* JADX INFO: Access modifiers changed from: private */
        public void g(int i2, androidx.constraintlayout.widget.e.a aVar) {
            f(i2, aVar);
            this.f974c.f1010d = aVar.w0;
            e eVar = this.f977f;
            eVar.f1014c = aVar.z0;
            eVar.f1015d = aVar.A0;
            eVar.f1016e = aVar.B0;
            eVar.f1017f = aVar.C0;
            eVar.f1018g = aVar.D0;
            eVar.f1019h = aVar.E0;
            eVar.f1020i = aVar.F0;
            eVar.k = aVar.G0;
            eVar.l = aVar.H0;
            eVar.m = aVar.I0;
            eVar.o = aVar.y0;
            eVar.n = aVar.x0;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public void h(androidx.constraintlayout.widget.b bVar, int i2, androidx.constraintlayout.widget.e.a aVar) {
            g(i2, aVar);
            if (bVar instanceof Barrier) {
                b bVar2 = this.f976e;
                bVar2.j0 = 1;
                Barrier barrier = (Barrier) bVar;
                bVar2.h0 = barrier.getType();
                this.f976e.k0 = barrier.getReferencedIds();
                this.f976e.i0 = barrier.getMargin();
            }
        }

        public void d(ConstraintLayout.b bVar) {
            b bVar2 = this.f976e;
            bVar.f907d = bVar2.j;
            bVar.f908e = bVar2.k;
            bVar.f909f = bVar2.l;
            bVar.f910g = bVar2.m;
            bVar.f911h = bVar2.n;
            bVar.f912i = bVar2.o;
            bVar.j = bVar2.p;
            bVar.k = bVar2.q;
            bVar.l = bVar2.r;
            bVar.m = bVar2.s;
            bVar.n = bVar2.t;
            bVar.r = bVar2.u;
            bVar.s = bVar2.v;
            bVar.t = bVar2.w;
            bVar.u = bVar2.x;
            ((ViewGroup.MarginLayoutParams) bVar).leftMargin = bVar2.H;
            ((ViewGroup.MarginLayoutParams) bVar).rightMargin = bVar2.I;
            ((ViewGroup.MarginLayoutParams) bVar).topMargin = bVar2.J;
            ((ViewGroup.MarginLayoutParams) bVar).bottomMargin = bVar2.K;
            bVar.z = bVar2.T;
            bVar.A = bVar2.S;
            bVar.w = bVar2.P;
            bVar.y = bVar2.R;
            bVar.F = bVar2.y;
            bVar.G = bVar2.z;
            b bVar3 = this.f976e;
            bVar.o = bVar3.B;
            bVar.p = bVar3.C;
            bVar.q = bVar3.D;
            bVar.H = bVar3.A;
            bVar.W = bVar3.E;
            bVar.X = bVar3.F;
            bVar.L = bVar3.V;
            bVar.K = bVar3.W;
            bVar.N = bVar3.Y;
            bVar.M = bVar3.X;
            bVar.Z = bVar3.n0;
            bVar.a0 = bVar3.o0;
            bVar.O = bVar3.Z;
            bVar.P = bVar3.a0;
            bVar.S = bVar3.b0;
            bVar.T = bVar3.c0;
            bVar.Q = bVar3.d0;
            bVar.R = bVar3.e0;
            bVar.U = bVar3.f0;
            bVar.V = bVar3.g0;
            bVar.Y = bVar3.G;
            bVar.f906c = bVar3.f997i;
            bVar.f904a = bVar3.f995g;
            bVar.f905b = bVar3.f996h;
            ((ViewGroup.MarginLayoutParams) bVar).width = bVar3.f993e;
            b bVar4 = this.f976e;
            ((ViewGroup.MarginLayoutParams) bVar).height = bVar4.f994f;
            String str = bVar4.m0;
            if (str != null) {
                bVar.b0 = str;
            }
            bVar.c0 = bVar4.q0;
            if (Build.VERSION.SDK_INT >= 17) {
                bVar.setMarginStart(bVar4.M);
                bVar.setMarginEnd(this.f976e.L);
            }
            bVar.a();
        }

        /* JADX INFO: renamed from: e, reason: merged with bridge method [inline-methods] */
        public a clone() {
            a aVar = new a();
            aVar.f976e.a(this.f976e);
            aVar.f975d.a(this.f975d);
            aVar.f974c.a(this.f974c);
            aVar.f977f.a(this.f977f);
            aVar.f972a = this.f972a;
            aVar.f979h = this.f979h;
            return aVar;
        }
    }

    /* JADX INFO: compiled from: ConstraintSet.java */
    public static class b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private static SparseIntArray f989a;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public int f993e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public int f994f;
        public int[] k0;
        public String l0;
        public String m0;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public boolean f990b = false;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public boolean f991c = false;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public boolean f992d = false;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public int f995g = -1;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public int f996h = -1;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public float f997i = -1.0f;
        public int j = -1;
        public int k = -1;
        public int l = -1;
        public int m = -1;
        public int n = -1;
        public int o = -1;
        public int p = -1;
        public int q = -1;
        public int r = -1;
        public int s = -1;
        public int t = -1;
        public int u = -1;
        public int v = -1;
        public int w = -1;
        public int x = -1;
        public float y = 0.5f;
        public float z = 0.5f;
        public String A = null;
        public int B = -1;
        public int C = 0;
        public float D = 0.0f;
        public int E = -1;
        public int F = -1;
        public int G = -1;
        public int H = 0;
        public int I = 0;
        public int J = 0;
        public int K = 0;
        public int L = 0;
        public int M = 0;
        public int N = 0;
        public int O = Integer.MIN_VALUE;
        public int P = Integer.MIN_VALUE;
        public int Q = Integer.MIN_VALUE;
        public int R = Integer.MIN_VALUE;
        public int S = Integer.MIN_VALUE;
        public int T = Integer.MIN_VALUE;
        public int U = Integer.MIN_VALUE;
        public float V = -1.0f;
        public float W = -1.0f;
        public int X = 0;
        public int Y = 0;
        public int Z = 0;
        public int a0 = 0;
        public int b0 = 0;
        public int c0 = 0;
        public int d0 = 0;
        public int e0 = 0;
        public float f0 = 1.0f;
        public float g0 = 1.0f;
        public int h0 = -1;
        public int i0 = 0;
        public int j0 = -1;
        public boolean n0 = false;
        public boolean o0 = false;
        public boolean p0 = true;
        public int q0 = 0;

        static {
            SparseIntArray sparseIntArray = new SparseIntArray();
            f989a = sparseIntArray;
            sparseIntArray.append(i.H5, 24);
            f989a.append(i.I5, 25);
            f989a.append(i.K5, 28);
            f989a.append(i.L5, 29);
            f989a.append(i.Q5, 35);
            f989a.append(i.P5, 34);
            f989a.append(i.r5, 4);
            f989a.append(i.q5, 3);
            f989a.append(i.o5, 1);
            f989a.append(i.W5, 6);
            f989a.append(i.X5, 7);
            f989a.append(i.y5, 17);
            f989a.append(i.z5, 18);
            f989a.append(i.A5, 19);
            f989a.append(i.X4, 26);
            f989a.append(i.M5, 31);
            f989a.append(i.N5, 32);
            f989a.append(i.x5, 10);
            f989a.append(i.w5, 9);
            f989a.append(i.a6, 13);
            f989a.append(i.d6, 16);
            f989a.append(i.b6, 14);
            f989a.append(i.Y5, 11);
            f989a.append(i.c6, 15);
            f989a.append(i.Z5, 12);
            f989a.append(i.T5, 38);
            f989a.append(i.F5, 37);
            f989a.append(i.E5, 39);
            f989a.append(i.S5, 40);
            f989a.append(i.D5, 20);
            f989a.append(i.R5, 36);
            f989a.append(i.v5, 5);
            f989a.append(i.G5, 76);
            f989a.append(i.O5, 76);
            f989a.append(i.J5, 76);
            f989a.append(i.p5, 76);
            f989a.append(i.n5, 76);
            f989a.append(i.a5, 23);
            f989a.append(i.c5, 27);
            f989a.append(i.e5, 30);
            f989a.append(i.f5, 8);
            f989a.append(i.b5, 33);
            f989a.append(i.d5, 2);
            f989a.append(i.Y4, 22);
            f989a.append(i.Z4, 21);
            f989a.append(i.U5, 41);
            f989a.append(i.B5, 42);
            f989a.append(i.m5, 41);
            f989a.append(i.l5, 42);
            f989a.append(i.e6, 97);
            f989a.append(i.s5, 61);
            f989a.append(i.u5, 62);
            f989a.append(i.t5, 63);
            f989a.append(i.V5, 69);
            f989a.append(i.C5, 70);
            f989a.append(i.j5, 71);
            f989a.append(i.h5, 72);
            f989a.append(i.i5, 73);
            f989a.append(i.k5, 74);
            f989a.append(i.g5, 75);
        }

        public void a(b bVar) {
            this.f990b = bVar.f990b;
            this.f993e = bVar.f993e;
            this.f991c = bVar.f991c;
            this.f994f = bVar.f994f;
            this.f995g = bVar.f995g;
            this.f996h = bVar.f996h;
            this.f997i = bVar.f997i;
            this.j = bVar.j;
            this.k = bVar.k;
            this.l = bVar.l;
            this.m = bVar.m;
            this.n = bVar.n;
            this.o = bVar.o;
            this.p = bVar.p;
            this.q = bVar.q;
            this.r = bVar.r;
            this.s = bVar.s;
            this.t = bVar.t;
            this.u = bVar.u;
            this.v = bVar.v;
            this.w = bVar.w;
            this.x = bVar.x;
            this.y = bVar.y;
            this.z = bVar.z;
            this.A = bVar.A;
            this.B = bVar.B;
            this.C = bVar.C;
            this.D = bVar.D;
            this.E = bVar.E;
            this.F = bVar.F;
            this.G = bVar.G;
            this.H = bVar.H;
            this.I = bVar.I;
            this.J = bVar.J;
            this.K = bVar.K;
            this.L = bVar.L;
            this.M = bVar.M;
            this.N = bVar.N;
            this.O = bVar.O;
            this.P = bVar.P;
            this.Q = bVar.Q;
            this.R = bVar.R;
            this.S = bVar.S;
            this.T = bVar.T;
            this.U = bVar.U;
            this.V = bVar.V;
            this.W = bVar.W;
            this.X = bVar.X;
            this.Y = bVar.Y;
            this.Z = bVar.Z;
            this.a0 = bVar.a0;
            this.b0 = bVar.b0;
            this.c0 = bVar.c0;
            this.d0 = bVar.d0;
            this.e0 = bVar.e0;
            this.f0 = bVar.f0;
            this.g0 = bVar.g0;
            this.h0 = bVar.h0;
            this.i0 = bVar.i0;
            this.j0 = bVar.j0;
            this.m0 = bVar.m0;
            int[] iArr = bVar.k0;
            if (iArr == null || bVar.l0 != null) {
                this.k0 = null;
            } else {
                this.k0 = Arrays.copyOf(iArr, iArr.length);
            }
            this.l0 = bVar.l0;
            this.n0 = bVar.n0;
            this.o0 = bVar.o0;
            this.p0 = bVar.p0;
            this.q0 = bVar.q0;
        }

        void b(Context context, AttributeSet attributeSet) {
            TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, i.W4);
            this.f991c = true;
            int indexCount = typedArrayObtainStyledAttributes.getIndexCount();
            for (int i2 = 0; i2 < indexCount; i2++) {
                int index = typedArrayObtainStyledAttributes.getIndex(i2);
                int i3 = f989a.get(index);
                if (i3 == 80) {
                    this.n0 = typedArrayObtainStyledAttributes.getBoolean(index, this.n0);
                } else if (i3 == 81) {
                    this.o0 = typedArrayObtainStyledAttributes.getBoolean(index, this.o0);
                } else if (i3 != 97) {
                    switch (i3) {
                        case 1:
                            this.r = d.o(typedArrayObtainStyledAttributes, index, this.r);
                            break;
                        case 2:
                            this.K = typedArrayObtainStyledAttributes.getDimensionPixelSize(index, this.K);
                            break;
                        case 3:
                            this.q = d.o(typedArrayObtainStyledAttributes, index, this.q);
                            break;
                        case 4:
                            this.p = d.o(typedArrayObtainStyledAttributes, index, this.p);
                            break;
                        case 5:
                            this.A = typedArrayObtainStyledAttributes.getString(index);
                            break;
                        case 6:
                            this.E = typedArrayObtainStyledAttributes.getDimensionPixelOffset(index, this.E);
                            break;
                        case 7:
                            this.F = typedArrayObtainStyledAttributes.getDimensionPixelOffset(index, this.F);
                            break;
                        case 8:
                            if (Build.VERSION.SDK_INT >= 17) {
                                this.L = typedArrayObtainStyledAttributes.getDimensionPixelSize(index, this.L);
                            }
                            break;
                        case 9:
                            this.x = d.o(typedArrayObtainStyledAttributes, index, this.x);
                            break;
                        case 10:
                            this.w = d.o(typedArrayObtainStyledAttributes, index, this.w);
                            break;
                        case 11:
                            this.R = typedArrayObtainStyledAttributes.getDimensionPixelSize(index, this.R);
                            break;
                        case 12:
                            this.S = typedArrayObtainStyledAttributes.getDimensionPixelSize(index, this.S);
                            break;
                        case 13:
                            this.O = typedArrayObtainStyledAttributes.getDimensionPixelSize(index, this.O);
                            break;
                        case 14:
                            this.Q = typedArrayObtainStyledAttributes.getDimensionPixelSize(index, this.Q);
                            break;
                        case 15:
                            this.T = typedArrayObtainStyledAttributes.getDimensionPixelSize(index, this.T);
                            break;
                        case 16:
                            this.P = typedArrayObtainStyledAttributes.getDimensionPixelSize(index, this.P);
                            break;
                        case 17:
                            this.f995g = typedArrayObtainStyledAttributes.getDimensionPixelOffset(index, this.f995g);
                            break;
                        case 18:
                            this.f996h = typedArrayObtainStyledAttributes.getDimensionPixelOffset(index, this.f996h);
                            break;
                        case 19:
                            this.f997i = typedArrayObtainStyledAttributes.getFloat(index, this.f997i);
                            break;
                        case 20:
                            this.y = typedArrayObtainStyledAttributes.getFloat(index, this.y);
                            break;
                        case 21:
                            this.f994f = typedArrayObtainStyledAttributes.getLayoutDimension(index, this.f994f);
                            break;
                        case 22:
                            this.f993e = typedArrayObtainStyledAttributes.getLayoutDimension(index, this.f993e);
                            break;
                        case 23:
                            this.H = typedArrayObtainStyledAttributes.getDimensionPixelSize(index, this.H);
                            break;
                        case 24:
                            this.j = d.o(typedArrayObtainStyledAttributes, index, this.j);
                            break;
                        case 25:
                            this.k = d.o(typedArrayObtainStyledAttributes, index, this.k);
                            break;
                        case 26:
                            this.G = typedArrayObtainStyledAttributes.getInt(index, this.G);
                            break;
                        case 27:
                            this.I = typedArrayObtainStyledAttributes.getDimensionPixelSize(index, this.I);
                            break;
                        case 28:
                            this.l = d.o(typedArrayObtainStyledAttributes, index, this.l);
                            break;
                        case 29:
                            this.m = d.o(typedArrayObtainStyledAttributes, index, this.m);
                            break;
                        case 30:
                            if (Build.VERSION.SDK_INT >= 17) {
                                this.M = typedArrayObtainStyledAttributes.getDimensionPixelSize(index, this.M);
                            }
                            break;
                        case 31:
                            this.u = d.o(typedArrayObtainStyledAttributes, index, this.u);
                            break;
                        case 32:
                            this.v = d.o(typedArrayObtainStyledAttributes, index, this.v);
                            break;
                        case 33:
                            this.J = typedArrayObtainStyledAttributes.getDimensionPixelSize(index, this.J);
                            break;
                        case 34:
                            this.o = d.o(typedArrayObtainStyledAttributes, index, this.o);
                            break;
                        case 35:
                            this.n = d.o(typedArrayObtainStyledAttributes, index, this.n);
                            break;
                        case 36:
                            this.z = typedArrayObtainStyledAttributes.getFloat(index, this.z);
                            break;
                        case 37:
                            this.W = typedArrayObtainStyledAttributes.getFloat(index, this.W);
                            break;
                        case 38:
                            this.V = typedArrayObtainStyledAttributes.getFloat(index, this.V);
                            break;
                        case 39:
                            this.X = typedArrayObtainStyledAttributes.getInt(index, this.X);
                            break;
                        case 40:
                            this.Y = typedArrayObtainStyledAttributes.getInt(index, this.Y);
                            break;
                        case 41:
                            d.p(this, typedArrayObtainStyledAttributes, index, 0);
                            break;
                        case 42:
                            d.p(this, typedArrayObtainStyledAttributes, index, 1);
                            break;
                        default:
                            switch (i3) {
                                case 54:
                                    this.Z = typedArrayObtainStyledAttributes.getInt(index, this.Z);
                                    break;
                                case 55:
                                    this.a0 = typedArrayObtainStyledAttributes.getInt(index, this.a0);
                                    break;
                                case 56:
                                    this.b0 = typedArrayObtainStyledAttributes.getDimensionPixelSize(index, this.b0);
                                    break;
                                case 57:
                                    this.c0 = typedArrayObtainStyledAttributes.getDimensionPixelSize(index, this.c0);
                                    break;
                                case 58:
                                    this.d0 = typedArrayObtainStyledAttributes.getDimensionPixelSize(index, this.d0);
                                    break;
                                case 59:
                                    this.e0 = typedArrayObtainStyledAttributes.getDimensionPixelSize(index, this.e0);
                                    break;
                                default:
                                    switch (i3) {
                                        case 61:
                                            this.B = d.o(typedArrayObtainStyledAttributes, index, this.B);
                                            break;
                                        case 62:
                                            this.C = typedArrayObtainStyledAttributes.getDimensionPixelSize(index, this.C);
                                            break;
                                        case 63:
                                            this.D = typedArrayObtainStyledAttributes.getFloat(index, this.D);
                                            break;
                                        default:
                                            switch (i3) {
                                                case 69:
                                                    this.f0 = typedArrayObtainStyledAttributes.getFloat(index, 1.0f);
                                                    break;
                                                case 70:
                                                    this.g0 = typedArrayObtainStyledAttributes.getFloat(index, 1.0f);
                                                    break;
                                                case 71:
                                                    Log.e("ConstraintSet", "CURRENTLY UNSUPPORTED");
                                                    break;
                                                case 72:
                                                    this.h0 = typedArrayObtainStyledAttributes.getInt(index, this.h0);
                                                    break;
                                                case 73:
                                                    this.i0 = typedArrayObtainStyledAttributes.getDimensionPixelSize(index, this.i0);
                                                    break;
                                                case 74:
                                                    this.l0 = typedArrayObtainStyledAttributes.getString(index);
                                                    break;
                                                case 75:
                                                    this.p0 = typedArrayObtainStyledAttributes.getBoolean(index, this.p0);
                                                    break;
                                                case 76:
                                                    String hexString = Integer.toHexString(index);
                                                    int i4 = f989a.get(index);
                                                    StringBuilder sb = new StringBuilder(String.valueOf(hexString).length() + 33);
                                                    sb.append("unused attribute 0x");
                                                    sb.append(hexString);
                                                    sb.append("   ");
                                                    sb.append(i4);
                                                    Log.w("ConstraintSet", sb.toString());
                                                    break;
                                                case 77:
                                                    this.m0 = typedArrayObtainStyledAttributes.getString(index);
                                                    break;
                                                default:
                                                    switch (i3) {
                                                        case 91:
                                                            this.s = d.o(typedArrayObtainStyledAttributes, index, this.s);
                                                            break;
                                                        case 92:
                                                            this.t = d.o(typedArrayObtainStyledAttributes, index, this.t);
                                                            break;
                                                        case 93:
                                                            this.N = typedArrayObtainStyledAttributes.getDimensionPixelSize(index, this.N);
                                                            break;
                                                        case 94:
                                                            this.U = typedArrayObtainStyledAttributes.getDimensionPixelSize(index, this.U);
                                                            break;
                                                        default:
                                                            String hexString2 = Integer.toHexString(index);
                                                            int i5 = f989a.get(index);
                                                            StringBuilder sb2 = new StringBuilder(String.valueOf(hexString2).length() + 34);
                                                            sb2.append("Unknown attribute 0x");
                                                            sb2.append(hexString2);
                                                            sb2.append("   ");
                                                            sb2.append(i5);
                                                            Log.w("ConstraintSet", sb2.toString());
                                                            break;
                                                    }
                                                    break;
                                            }
                                            break;
                                    }
                                    break;
                            }
                            break;
                    }
                } else {
                    this.q0 = typedArrayObtainStyledAttributes.getInt(index, this.q0);
                }
            }
            typedArrayObtainStyledAttributes.recycle();
        }
    }

    /* JADX INFO: compiled from: ConstraintSet.java */
    public static class c {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private static SparseIntArray f998a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public boolean f999b = false;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public int f1000c = -1;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public int f1001d = 0;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public String f1002e = null;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public int f1003f = -1;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public int f1004g = 0;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public float f1005h = Float.NaN;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public int f1006i = -1;
        public float j = Float.NaN;
        public float k = Float.NaN;
        public int l = -1;
        public String m = null;
        public int n = -3;
        public int o = -1;

        static {
            SparseIntArray sparseIntArray = new SparseIntArray();
            f998a = sparseIntArray;
            sparseIntArray.append(i.q6, 1);
            f998a.append(i.s6, 2);
            f998a.append(i.w6, 3);
            f998a.append(i.p6, 4);
            f998a.append(i.o6, 5);
            f998a.append(i.n6, 6);
            f998a.append(i.r6, 7);
            f998a.append(i.v6, 8);
            f998a.append(i.u6, 9);
            f998a.append(i.t6, 10);
        }

        public void a(c cVar) {
            this.f999b = cVar.f999b;
            this.f1000c = cVar.f1000c;
            this.f1002e = cVar.f1002e;
            this.f1003f = cVar.f1003f;
            this.f1004g = cVar.f1004g;
            this.j = cVar.j;
            this.f1005h = cVar.f1005h;
            this.f1006i = cVar.f1006i;
        }

        void b(Context context, AttributeSet attributeSet) {
            TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, i.m6);
            this.f999b = true;
            int indexCount = typedArrayObtainStyledAttributes.getIndexCount();
            for (int i2 = 0; i2 < indexCount; i2++) {
                int index = typedArrayObtainStyledAttributes.getIndex(i2);
                switch (f998a.get(index)) {
                    case 1:
                        this.j = typedArrayObtainStyledAttributes.getFloat(index, this.j);
                        break;
                    case 2:
                        this.f1003f = typedArrayObtainStyledAttributes.getInt(index, this.f1003f);
                        break;
                    case 3:
                        if (typedArrayObtainStyledAttributes.peekValue(index).type == 3) {
                            this.f1002e = typedArrayObtainStyledAttributes.getString(index);
                        } else {
                            this.f1002e = b.e.a.k.a.b.f2759b[typedArrayObtainStyledAttributes.getInteger(index, 0)];
                        }
                        break;
                    case 4:
                        this.f1004g = typedArrayObtainStyledAttributes.getInt(index, 0);
                        break;
                    case 5:
                        this.f1000c = d.o(typedArrayObtainStyledAttributes, index, this.f1000c);
                        break;
                    case 6:
                        this.f1001d = typedArrayObtainStyledAttributes.getInteger(index, this.f1001d);
                        break;
                    case 7:
                        this.f1005h = typedArrayObtainStyledAttributes.getFloat(index, this.f1005h);
                        break;
                    case 8:
                        this.l = typedArrayObtainStyledAttributes.getInteger(index, this.l);
                        break;
                    case 9:
                        this.k = typedArrayObtainStyledAttributes.getFloat(index, this.k);
                        break;
                    case 10:
                        int i3 = typedArrayObtainStyledAttributes.peekValue(index).type;
                        if (i3 == 1) {
                            int resourceId = typedArrayObtainStyledAttributes.getResourceId(index, -1);
                            this.o = resourceId;
                            if (resourceId != -1) {
                                this.n = -2;
                            }
                        } else if (i3 == 3) {
                            String string = typedArrayObtainStyledAttributes.getString(index);
                            this.m = string;
                            if (string.indexOf("/") > 0) {
                                this.o = typedArrayObtainStyledAttributes.getResourceId(index, -1);
                                this.n = -2;
                            } else {
                                this.n = -1;
                            }
                        } else {
                            this.n = typedArrayObtainStyledAttributes.getInteger(index, this.o);
                        }
                        break;
                }
            }
            typedArrayObtainStyledAttributes.recycle();
        }
    }

    /* JADX INFO: renamed from: androidx.constraintlayout.widget.d$d, reason: collision with other inner class name */
    /* JADX INFO: compiled from: ConstraintSet.java */
    public static class C0017d {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public boolean f1007a = false;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public int f1008b = 0;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public int f1009c = 0;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public float f1010d = 1.0f;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public float f1011e = Float.NaN;

        public void a(C0017d c0017d) {
            this.f1007a = c0017d.f1007a;
            this.f1008b = c0017d.f1008b;
            this.f1010d = c0017d.f1010d;
            this.f1011e = c0017d.f1011e;
            this.f1009c = c0017d.f1009c;
        }

        void b(Context context, AttributeSet attributeSet) {
            TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, i.J6);
            this.f1007a = true;
            int indexCount = typedArrayObtainStyledAttributes.getIndexCount();
            for (int i2 = 0; i2 < indexCount; i2++) {
                int index = typedArrayObtainStyledAttributes.getIndex(i2);
                if (index == i.L6) {
                    this.f1010d = typedArrayObtainStyledAttributes.getFloat(index, this.f1010d);
                } else if (index == i.K6) {
                    this.f1008b = typedArrayObtainStyledAttributes.getInt(index, this.f1008b);
                    this.f1008b = d.f964a[this.f1008b];
                } else if (index == i.N6) {
                    this.f1009c = typedArrayObtainStyledAttributes.getInt(index, this.f1009c);
                } else if (index == i.M6) {
                    this.f1011e = typedArrayObtainStyledAttributes.getFloat(index, this.f1011e);
                }
            }
            typedArrayObtainStyledAttributes.recycle();
        }
    }

    /* JADX INFO: compiled from: ConstraintSet.java */
    public static class e {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private static SparseIntArray f1012a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public boolean f1013b = false;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public float f1014c = 0.0f;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public float f1015d = 0.0f;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public float f1016e = 0.0f;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public float f1017f = 1.0f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public float f1018g = 1.0f;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public float f1019h = Float.NaN;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public float f1020i = Float.NaN;
        public int j = -1;
        public float k = 0.0f;
        public float l = 0.0f;
        public float m = 0.0f;
        public boolean n = false;
        public float o = 0.0f;

        static {
            SparseIntArray sparseIntArray = new SparseIntArray();
            f1012a = sparseIntArray;
            sparseIntArray.append(i.i7, 1);
            f1012a.append(i.j7, 2);
            f1012a.append(i.k7, 3);
            f1012a.append(i.g7, 4);
            f1012a.append(i.h7, 5);
            f1012a.append(i.c7, 6);
            f1012a.append(i.d7, 7);
            f1012a.append(i.e7, 8);
            f1012a.append(i.f7, 9);
            f1012a.append(i.l7, 10);
            f1012a.append(i.m7, 11);
            f1012a.append(i.n7, 12);
        }

        public void a(e eVar) {
            this.f1013b = eVar.f1013b;
            this.f1014c = eVar.f1014c;
            this.f1015d = eVar.f1015d;
            this.f1016e = eVar.f1016e;
            this.f1017f = eVar.f1017f;
            this.f1018g = eVar.f1018g;
            this.f1019h = eVar.f1019h;
            this.f1020i = eVar.f1020i;
            this.j = eVar.j;
            this.k = eVar.k;
            this.l = eVar.l;
            this.m = eVar.m;
            this.n = eVar.n;
            this.o = eVar.o;
        }

        void b(Context context, AttributeSet attributeSet) {
            TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, i.b7);
            this.f1013b = true;
            int indexCount = typedArrayObtainStyledAttributes.getIndexCount();
            for (int i2 = 0; i2 < indexCount; i2++) {
                int index = typedArrayObtainStyledAttributes.getIndex(i2);
                switch (f1012a.get(index)) {
                    case 1:
                        this.f1014c = typedArrayObtainStyledAttributes.getFloat(index, this.f1014c);
                        break;
                    case 2:
                        this.f1015d = typedArrayObtainStyledAttributes.getFloat(index, this.f1015d);
                        break;
                    case 3:
                        this.f1016e = typedArrayObtainStyledAttributes.getFloat(index, this.f1016e);
                        break;
                    case 4:
                        this.f1017f = typedArrayObtainStyledAttributes.getFloat(index, this.f1017f);
                        break;
                    case 5:
                        this.f1018g = typedArrayObtainStyledAttributes.getFloat(index, this.f1018g);
                        break;
                    case 6:
                        this.f1019h = typedArrayObtainStyledAttributes.getDimension(index, this.f1019h);
                        break;
                    case 7:
                        this.f1020i = typedArrayObtainStyledAttributes.getDimension(index, this.f1020i);
                        break;
                    case 8:
                        this.k = typedArrayObtainStyledAttributes.getDimension(index, this.k);
                        break;
                    case 9:
                        this.l = typedArrayObtainStyledAttributes.getDimension(index, this.l);
                        break;
                    case 10:
                        if (Build.VERSION.SDK_INT >= 21) {
                            this.m = typedArrayObtainStyledAttributes.getDimension(index, this.m);
                        }
                        break;
                    case 11:
                        if (Build.VERSION.SDK_INT >= 21) {
                            this.n = true;
                            this.o = typedArrayObtainStyledAttributes.getDimension(index, this.o);
                        }
                        break;
                    case 12:
                        this.j = d.o(typedArrayObtainStyledAttributes, index, this.j);
                        break;
                }
            }
            typedArrayObtainStyledAttributes.recycle();
        }
    }

    static {
        f965b.append(i.z0, 25);
        f965b.append(i.A0, 26);
        f965b.append(i.C0, 29);
        f965b.append(i.D0, 30);
        f965b.append(i.J0, 36);
        f965b.append(i.I0, 35);
        f965b.append(i.g0, 4);
        f965b.append(i.f0, 3);
        f965b.append(i.b0, 1);
        f965b.append(i.d0, 91);
        f965b.append(i.c0, 92);
        f965b.append(i.S0, 6);
        f965b.append(i.T0, 7);
        f965b.append(i.n0, 17);
        f965b.append(i.o0, 18);
        f965b.append(i.p0, 19);
        f965b.append(i.u, 27);
        f965b.append(i.E0, 32);
        f965b.append(i.F0, 33);
        f965b.append(i.m0, 10);
        f965b.append(i.l0, 9);
        f965b.append(i.W0, 13);
        f965b.append(i.Z0, 16);
        f965b.append(i.X0, 14);
        f965b.append(i.U0, 11);
        f965b.append(i.Y0, 15);
        f965b.append(i.V0, 12);
        f965b.append(i.M0, 40);
        f965b.append(i.x0, 39);
        f965b.append(i.w0, 41);
        f965b.append(i.L0, 42);
        f965b.append(i.v0, 20);
        f965b.append(i.K0, 37);
        f965b.append(i.k0, 5);
        f965b.append(i.y0, 87);
        f965b.append(i.H0, 87);
        f965b.append(i.B0, 87);
        f965b.append(i.e0, 87);
        f965b.append(i.a0, 87);
        f965b.append(i.z, 24);
        f965b.append(i.B, 28);
        f965b.append(i.N, 31);
        f965b.append(i.O, 8);
        f965b.append(i.A, 34);
        f965b.append(i.C, 2);
        f965b.append(i.x, 23);
        f965b.append(i.y, 21);
        f965b.append(i.N0, 95);
        f965b.append(i.q0, 96);
        f965b.append(i.w, 22);
        f965b.append(i.D, 43);
        f965b.append(i.Q, 44);
        f965b.append(i.L, 45);
        f965b.append(i.M, 46);
        f965b.append(i.K, 60);
        f965b.append(i.I, 47);
        f965b.append(i.J, 48);
        f965b.append(i.E, 49);
        f965b.append(i.F, 50);
        f965b.append(i.G, 51);
        f965b.append(i.H, 52);
        f965b.append(i.P, 53);
        f965b.append(i.O0, 54);
        f965b.append(i.r0, 55);
        f965b.append(i.P0, 56);
        f965b.append(i.s0, 57);
        f965b.append(i.Q0, 58);
        f965b.append(i.t0, 59);
        f965b.append(i.h0, 61);
        f965b.append(i.j0, 62);
        f965b.append(i.i0, 63);
        f965b.append(i.R, 64);
        f965b.append(i.j1, 65);
        f965b.append(i.X, 66);
        f965b.append(i.k1, 67);
        f965b.append(i.c1, 79);
        f965b.append(i.v, 38);
        f965b.append(i.b1, 68);
        f965b.append(i.R0, 69);
        f965b.append(i.u0, 70);
        f965b.append(i.a1, 97);
        f965b.append(i.V, 71);
        f965b.append(i.T, 72);
        f965b.append(i.U, 73);
        f965b.append(i.W, 74);
        f965b.append(i.S, 75);
        f965b.append(i.d1, 76);
        f965b.append(i.G0, 77);
        f965b.append(i.l1, 78);
        f965b.append(i.Z, 80);
        f965b.append(i.Y, 81);
        f965b.append(i.e1, 82);
        f965b.append(i.i1, 83);
        f965b.append(i.h1, 84);
        f965b.append(i.g1, 85);
        f965b.append(i.f1, 86);
        SparseIntArray sparseIntArray = f966c;
        int i2 = i.P3;
        sparseIntArray.append(i2, 6);
        f966c.append(i2, 7);
        f966c.append(i.K2, 27);
        f966c.append(i.S3, 13);
        f966c.append(i.V3, 16);
        f966c.append(i.T3, 14);
        f966c.append(i.Q3, 11);
        f966c.append(i.U3, 15);
        f966c.append(i.R3, 12);
        f966c.append(i.J3, 40);
        f966c.append(i.C3, 39);
        f966c.append(i.B3, 41);
        f966c.append(i.I3, 42);
        f966c.append(i.A3, 20);
        f966c.append(i.H3, 37);
        f966c.append(i.u3, 5);
        f966c.append(i.D3, 87);
        f966c.append(i.G3, 87);
        f966c.append(i.E3, 87);
        f966c.append(i.r3, 87);
        f966c.append(i.q3, 87);
        f966c.append(i.P2, 24);
        f966c.append(i.R2, 28);
        f966c.append(i.d3, 31);
        f966c.append(i.e3, 8);
        f966c.append(i.Q2, 34);
        f966c.append(i.S2, 2);
        f966c.append(i.N2, 23);
        f966c.append(i.O2, 21);
        f966c.append(i.K3, 95);
        f966c.append(i.v3, 96);
        f966c.append(i.M2, 22);
        f966c.append(i.T2, 43);
        f966c.append(i.g3, 44);
        f966c.append(i.b3, 45);
        f966c.append(i.c3, 46);
        f966c.append(i.a3, 60);
        f966c.append(i.Y2, 47);
        f966c.append(i.Z2, 48);
        f966c.append(i.U2, 49);
        f966c.append(i.V2, 50);
        f966c.append(i.W2, 51);
        f966c.append(i.X2, 52);
        f966c.append(i.f3, 53);
        f966c.append(i.L3, 54);
        f966c.append(i.w3, 55);
        f966c.append(i.M3, 56);
        f966c.append(i.x3, 57);
        f966c.append(i.N3, 58);
        f966c.append(i.y3, 59);
        f966c.append(i.t3, 62);
        f966c.append(i.s3, 63);
        f966c.append(i.h3, 64);
        f966c.append(i.g4, 65);
        f966c.append(i.n3, 66);
        f966c.append(i.h4, 67);
        f966c.append(i.Y3, 79);
        f966c.append(i.L2, 38);
        f966c.append(i.Z3, 98);
        f966c.append(i.X3, 68);
        f966c.append(i.O3, 69);
        f966c.append(i.z3, 70);
        f966c.append(i.l3, 71);
        f966c.append(i.j3, 72);
        f966c.append(i.k3, 73);
        f966c.append(i.m3, 74);
        f966c.append(i.i3, 75);
        f966c.append(i.a4, 76);
        f966c.append(i.F3, 77);
        f966c.append(i.i4, 78);
        f966c.append(i.p3, 80);
        f966c.append(i.o3, 81);
        f966c.append(i.b4, 82);
        f966c.append(i.f4, 83);
        f966c.append(i.e4, 84);
        f966c.append(i.d4, 85);
        f966c.append(i.c4, 86);
        f966c.append(i.W3, 97);
    }

    private int[] j(View view, String str) {
        int iIntValue;
        Object objG;
        String[] strArrSplit = str.split(",");
        Context context = view.getContext();
        int[] iArr = new int[strArrSplit.length];
        int i2 = 0;
        int i3 = 0;
        while (i2 < strArrSplit.length) {
            String strTrim = strArrSplit[i2].trim();
            try {
                iIntValue = h.class.getField(strTrim).getInt(null);
            } catch (Exception unused) {
                iIntValue = 0;
            }
            if (iIntValue == 0) {
                iIntValue = context.getResources().getIdentifier(strTrim, "id", context.getPackageName());
            }
            if (iIntValue == 0 && view.isInEditMode() && (view.getParent() instanceof ConstraintLayout) && (objG = ((ConstraintLayout) view.getParent()).g(0, strTrim)) != null && (objG instanceof Integer)) {
                iIntValue = ((Integer) objG).intValue();
            }
            iArr[i3] = iIntValue;
            i2++;
            i3++;
        }
        return i3 != strArrSplit.length ? Arrays.copyOf(iArr, i3) : iArr;
    }

    private a k(Context context, AttributeSet attributeSet, boolean z) {
        a aVar = new a();
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, z ? i.J2 : i.t);
        s(context, aVar, typedArrayObtainStyledAttributes, z);
        typedArrayObtainStyledAttributes.recycle();
        return aVar;
    }

    private a l(int i2) {
        if (!this.f971h.containsKey(Integer.valueOf(i2))) {
            this.f971h.put(Integer.valueOf(i2), new a());
        }
        return this.f971h.get(Integer.valueOf(i2));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static int o(TypedArray typedArray, int i2, int i3) {
        int resourceId = typedArray.getResourceId(i2, i3);
        return resourceId == -1 ? typedArray.getInt(i2, -1) : resourceId;
    }

    static void p(Object obj, TypedArray typedArray, int i2, int i3) {
        if (obj == null) {
            return;
        }
        int i4 = typedArray.peekValue(i2).type;
        if (i4 == 3) {
            q(obj, typedArray.getString(i2), i3);
            return;
        }
        int dimensionPixelSize = -2;
        boolean z = false;
        if (i4 != 5) {
            int i5 = typedArray.getInt(i2, 0);
            if (i5 != -4) {
                dimensionPixelSize = (i5 == -3 || !(i5 == -2 || i5 == -1)) ? 0 : i5;
            } else {
                z = true;
            }
        } else {
            dimensionPixelSize = typedArray.getDimensionPixelSize(i2, 0);
        }
        if (obj instanceof ConstraintLayout.b) {
            ConstraintLayout.b bVar = (ConstraintLayout.b) obj;
            if (i3 == 0) {
                ((ViewGroup.MarginLayoutParams) bVar).width = dimensionPixelSize;
                bVar.Z = z;
                return;
            } else {
                ((ViewGroup.MarginLayoutParams) bVar).height = dimensionPixelSize;
                bVar.a0 = z;
                return;
            }
        }
        if (obj instanceof b) {
            b bVar2 = (b) obj;
            if (i3 == 0) {
                bVar2.f993e = dimensionPixelSize;
                bVar2.n0 = z;
                return;
            } else {
                bVar2.f994f = dimensionPixelSize;
                bVar2.o0 = z;
                return;
            }
        }
        if (obj instanceof a.C0016a) {
            a.C0016a c0016a = (a.C0016a) obj;
            if (i3 == 0) {
                c0016a.b(23, dimensionPixelSize);
                c0016a.d(80, z);
            } else {
                c0016a.b(21, dimensionPixelSize);
                c0016a.d(81, z);
            }
        }
    }

    static void q(Object obj, String str, int i2) {
        if (str == null) {
            return;
        }
        int iIndexOf = str.indexOf(61);
        int length = str.length();
        if (iIndexOf <= 0 || iIndexOf >= length - 1) {
            return;
        }
        String strSubstring = str.substring(0, iIndexOf);
        String strSubstring2 = str.substring(iIndexOf + 1);
        if (strSubstring2.length() > 0) {
            String strTrim = strSubstring.trim();
            String strTrim2 = strSubstring2.trim();
            if ("ratio".equalsIgnoreCase(strTrim)) {
                if (obj instanceof ConstraintLayout.b) {
                    ConstraintLayout.b bVar = (ConstraintLayout.b) obj;
                    if (i2 == 0) {
                        ((ViewGroup.MarginLayoutParams) bVar).width = 0;
                    } else {
                        ((ViewGroup.MarginLayoutParams) bVar).height = 0;
                    }
                    r(bVar, strTrim2);
                    return;
                }
                if (obj instanceof b) {
                    ((b) obj).A = strTrim2;
                    return;
                } else {
                    if (obj instanceof a.C0016a) {
                        ((a.C0016a) obj).c(5, strTrim2);
                        return;
                    }
                    return;
                }
            }
            try {
                if ("weight".equalsIgnoreCase(strTrim)) {
                    float f2 = Float.parseFloat(strTrim2);
                    if (obj instanceof ConstraintLayout.b) {
                        ConstraintLayout.b bVar2 = (ConstraintLayout.b) obj;
                        if (i2 == 0) {
                            ((ViewGroup.MarginLayoutParams) bVar2).width = 0;
                            bVar2.K = f2;
                        } else {
                            ((ViewGroup.MarginLayoutParams) bVar2).height = 0;
                            bVar2.L = f2;
                        }
                    } else if (obj instanceof b) {
                        b bVar3 = (b) obj;
                        if (i2 == 0) {
                            bVar3.f993e = 0;
                            bVar3.W = f2;
                        } else {
                            bVar3.f994f = 0;
                            bVar3.V = f2;
                        }
                    } else if (obj instanceof a.C0016a) {
                        a.C0016a c0016a = (a.C0016a) obj;
                        if (i2 == 0) {
                            c0016a.b(23, 0);
                            c0016a.a(39, f2);
                        } else {
                            c0016a.b(21, 0);
                            c0016a.a(40, f2);
                        }
                    }
                } else {
                    if (!"parent".equalsIgnoreCase(strTrim)) {
                        return;
                    }
                    float fMax = Math.max(0.0f, Math.min(1.0f, Float.parseFloat(strTrim2)));
                    if (obj instanceof ConstraintLayout.b) {
                        ConstraintLayout.b bVar4 = (ConstraintLayout.b) obj;
                        if (i2 == 0) {
                            ((ViewGroup.MarginLayoutParams) bVar4).width = 0;
                            bVar4.U = fMax;
                            bVar4.O = 2;
                        } else {
                            ((ViewGroup.MarginLayoutParams) bVar4).height = 0;
                            bVar4.V = fMax;
                            bVar4.P = 2;
                        }
                    } else if (obj instanceof b) {
                        b bVar5 = (b) obj;
                        if (i2 == 0) {
                            bVar5.f993e = 0;
                            bVar5.f0 = fMax;
                            bVar5.Z = 2;
                        } else {
                            bVar5.f994f = 0;
                            bVar5.g0 = fMax;
                            bVar5.a0 = 2;
                        }
                    } else if (obj instanceof a.C0016a) {
                        a.C0016a c0016a2 = (a.C0016a) obj;
                        if (i2 == 0) {
                            c0016a2.b(23, 0);
                            c0016a2.b(54, 2);
                        } else {
                            c0016a2.b(21, 0);
                            c0016a2.b(55, 2);
                        }
                    }
                }
            } catch (NumberFormatException unused) {
            }
        }
    }

    static void r(ConstraintLayout.b bVar, String str) {
        float fAbs = Float.NaN;
        int i2 = -1;
        if (str != null) {
            int length = str.length();
            int iIndexOf = str.indexOf(44);
            int i3 = 0;
            if (iIndexOf > 0 && iIndexOf < length - 1) {
                String strSubstring = str.substring(0, iIndexOf);
                if (strSubstring.equalsIgnoreCase("W")) {
                    i2 = 0;
                } else if (strSubstring.equalsIgnoreCase("H")) {
                    i2 = 1;
                }
                i3 = iIndexOf + 1;
            }
            int iIndexOf2 = str.indexOf(58);
            try {
                if (iIndexOf2 < 0 || iIndexOf2 >= length - 1) {
                    String strSubstring2 = str.substring(i3);
                    if (strSubstring2.length() > 0) {
                        fAbs = Float.parseFloat(strSubstring2);
                    }
                } else {
                    String strSubstring3 = str.substring(i3, iIndexOf2);
                    String strSubstring4 = str.substring(iIndexOf2 + 1);
                    if (strSubstring3.length() > 0 && strSubstring4.length() > 0) {
                        float f2 = Float.parseFloat(strSubstring3);
                        float f3 = Float.parseFloat(strSubstring4);
                        if (f2 > 0.0f && f3 > 0.0f) {
                            fAbs = i2 == 1 ? Math.abs(f3 / f2) : Math.abs(f2 / f3);
                        }
                    }
                }
            } catch (NumberFormatException unused) {
            }
        }
        bVar.H = str;
        bVar.I = fAbs;
        bVar.J = i2;
    }

    private void s(Context context, a aVar, TypedArray typedArray, boolean z) {
        if (z) {
            t(context, aVar, typedArray);
            return;
        }
        int indexCount = typedArray.getIndexCount();
        for (int i2 = 0; i2 < indexCount; i2++) {
            int index = typedArray.getIndex(i2);
            if (index != i.v && i.N != index && i.O != index) {
                aVar.f975d.f999b = true;
                aVar.f976e.f991c = true;
                aVar.f974c.f1007a = true;
                aVar.f977f.f1013b = true;
            }
            switch (f965b.get(index)) {
                case 1:
                    b bVar = aVar.f976e;
                    bVar.r = o(typedArray, index, bVar.r);
                    break;
                case 2:
                    b bVar2 = aVar.f976e;
                    bVar2.K = typedArray.getDimensionPixelSize(index, bVar2.K);
                    break;
                case 3:
                    b bVar3 = aVar.f976e;
                    bVar3.q = o(typedArray, index, bVar3.q);
                    break;
                case 4:
                    b bVar4 = aVar.f976e;
                    bVar4.p = o(typedArray, index, bVar4.p);
                    break;
                case 5:
                    aVar.f976e.A = typedArray.getString(index);
                    break;
                case 6:
                    b bVar5 = aVar.f976e;
                    bVar5.E = typedArray.getDimensionPixelOffset(index, bVar5.E);
                    break;
                case 7:
                    b bVar6 = aVar.f976e;
                    bVar6.F = typedArray.getDimensionPixelOffset(index, bVar6.F);
                    break;
                case 8:
                    if (Build.VERSION.SDK_INT >= 17) {
                        b bVar7 = aVar.f976e;
                        bVar7.L = typedArray.getDimensionPixelSize(index, bVar7.L);
                    }
                    break;
                case 9:
                    b bVar8 = aVar.f976e;
                    bVar8.x = o(typedArray, index, bVar8.x);
                    break;
                case 10:
                    b bVar9 = aVar.f976e;
                    bVar9.w = o(typedArray, index, bVar9.w);
                    break;
                case 11:
                    b bVar10 = aVar.f976e;
                    bVar10.R = typedArray.getDimensionPixelSize(index, bVar10.R);
                    break;
                case 12:
                    b bVar11 = aVar.f976e;
                    bVar11.S = typedArray.getDimensionPixelSize(index, bVar11.S);
                    break;
                case 13:
                    b bVar12 = aVar.f976e;
                    bVar12.O = typedArray.getDimensionPixelSize(index, bVar12.O);
                    break;
                case 14:
                    b bVar13 = aVar.f976e;
                    bVar13.Q = typedArray.getDimensionPixelSize(index, bVar13.Q);
                    break;
                case 15:
                    b bVar14 = aVar.f976e;
                    bVar14.T = typedArray.getDimensionPixelSize(index, bVar14.T);
                    break;
                case 16:
                    b bVar15 = aVar.f976e;
                    bVar15.P = typedArray.getDimensionPixelSize(index, bVar15.P);
                    break;
                case 17:
                    b bVar16 = aVar.f976e;
                    bVar16.f995g = typedArray.getDimensionPixelOffset(index, bVar16.f995g);
                    break;
                case 18:
                    b bVar17 = aVar.f976e;
                    bVar17.f996h = typedArray.getDimensionPixelOffset(index, bVar17.f996h);
                    break;
                case 19:
                    b bVar18 = aVar.f976e;
                    bVar18.f997i = typedArray.getFloat(index, bVar18.f997i);
                    break;
                case 20:
                    b bVar19 = aVar.f976e;
                    bVar19.y = typedArray.getFloat(index, bVar19.y);
                    break;
                case 21:
                    b bVar20 = aVar.f976e;
                    bVar20.f994f = typedArray.getLayoutDimension(index, bVar20.f994f);
                    break;
                case 22:
                    C0017d c0017d = aVar.f974c;
                    c0017d.f1008b = typedArray.getInt(index, c0017d.f1008b);
                    C0017d c0017d2 = aVar.f974c;
                    c0017d2.f1008b = f964a[c0017d2.f1008b];
                    break;
                case 23:
                    b bVar21 = aVar.f976e;
                    bVar21.f993e = typedArray.getLayoutDimension(index, bVar21.f993e);
                    break;
                case 24:
                    b bVar22 = aVar.f976e;
                    bVar22.H = typedArray.getDimensionPixelSize(index, bVar22.H);
                    break;
                case 25:
                    b bVar23 = aVar.f976e;
                    bVar23.j = o(typedArray, index, bVar23.j);
                    break;
                case 26:
                    b bVar24 = aVar.f976e;
                    bVar24.k = o(typedArray, index, bVar24.k);
                    break;
                case 27:
                    b bVar25 = aVar.f976e;
                    bVar25.G = typedArray.getInt(index, bVar25.G);
                    break;
                case 28:
                    b bVar26 = aVar.f976e;
                    bVar26.I = typedArray.getDimensionPixelSize(index, bVar26.I);
                    break;
                case 29:
                    b bVar27 = aVar.f976e;
                    bVar27.l = o(typedArray, index, bVar27.l);
                    break;
                case 30:
                    b bVar28 = aVar.f976e;
                    bVar28.m = o(typedArray, index, bVar28.m);
                    break;
                case 31:
                    if (Build.VERSION.SDK_INT >= 17) {
                        b bVar29 = aVar.f976e;
                        bVar29.M = typedArray.getDimensionPixelSize(index, bVar29.M);
                    }
                    break;
                case 32:
                    b bVar30 = aVar.f976e;
                    bVar30.u = o(typedArray, index, bVar30.u);
                    break;
                case 33:
                    b bVar31 = aVar.f976e;
                    bVar31.v = o(typedArray, index, bVar31.v);
                    break;
                case 34:
                    b bVar32 = aVar.f976e;
                    bVar32.J = typedArray.getDimensionPixelSize(index, bVar32.J);
                    break;
                case 35:
                    b bVar33 = aVar.f976e;
                    bVar33.o = o(typedArray, index, bVar33.o);
                    break;
                case 36:
                    b bVar34 = aVar.f976e;
                    bVar34.n = o(typedArray, index, bVar34.n);
                    break;
                case 37:
                    b bVar35 = aVar.f976e;
                    bVar35.z = typedArray.getFloat(index, bVar35.z);
                    break;
                case 38:
                    aVar.f972a = typedArray.getResourceId(index, aVar.f972a);
                    break;
                case 39:
                    b bVar36 = aVar.f976e;
                    bVar36.W = typedArray.getFloat(index, bVar36.W);
                    break;
                case 40:
                    b bVar37 = aVar.f976e;
                    bVar37.V = typedArray.getFloat(index, bVar37.V);
                    break;
                case 41:
                    b bVar38 = aVar.f976e;
                    bVar38.X = typedArray.getInt(index, bVar38.X);
                    break;
                case 42:
                    b bVar39 = aVar.f976e;
                    bVar39.Y = typedArray.getInt(index, bVar39.Y);
                    break;
                case 43:
                    C0017d c0017d3 = aVar.f974c;
                    c0017d3.f1010d = typedArray.getFloat(index, c0017d3.f1010d);
                    break;
                case 44:
                    if (Build.VERSION.SDK_INT >= 21) {
                        e eVar = aVar.f977f;
                        eVar.n = true;
                        eVar.o = typedArray.getDimension(index, eVar.o);
                    }
                    break;
                case 45:
                    e eVar2 = aVar.f977f;
                    eVar2.f1015d = typedArray.getFloat(index, eVar2.f1015d);
                    break;
                case 46:
                    e eVar3 = aVar.f977f;
                    eVar3.f1016e = typedArray.getFloat(index, eVar3.f1016e);
                    break;
                case 47:
                    e eVar4 = aVar.f977f;
                    eVar4.f1017f = typedArray.getFloat(index, eVar4.f1017f);
                    break;
                case 48:
                    e eVar5 = aVar.f977f;
                    eVar5.f1018g = typedArray.getFloat(index, eVar5.f1018g);
                    break;
                case 49:
                    e eVar6 = aVar.f977f;
                    eVar6.f1019h = typedArray.getDimension(index, eVar6.f1019h);
                    break;
                case 50:
                    e eVar7 = aVar.f977f;
                    eVar7.f1020i = typedArray.getDimension(index, eVar7.f1020i);
                    break;
                case 51:
                    e eVar8 = aVar.f977f;
                    eVar8.k = typedArray.getDimension(index, eVar8.k);
                    break;
                case 52:
                    e eVar9 = aVar.f977f;
                    eVar9.l = typedArray.getDimension(index, eVar9.l);
                    break;
                case 53:
                    if (Build.VERSION.SDK_INT >= 21) {
                        e eVar10 = aVar.f977f;
                        eVar10.m = typedArray.getDimension(index, eVar10.m);
                    }
                    break;
                case 54:
                    b bVar40 = aVar.f976e;
                    bVar40.Z = typedArray.getInt(index, bVar40.Z);
                    break;
                case 55:
                    b bVar41 = aVar.f976e;
                    bVar41.a0 = typedArray.getInt(index, bVar41.a0);
                    break;
                case 56:
                    b bVar42 = aVar.f976e;
                    bVar42.b0 = typedArray.getDimensionPixelSize(index, bVar42.b0);
                    break;
                case 57:
                    b bVar43 = aVar.f976e;
                    bVar43.c0 = typedArray.getDimensionPixelSize(index, bVar43.c0);
                    break;
                case 58:
                    b bVar44 = aVar.f976e;
                    bVar44.d0 = typedArray.getDimensionPixelSize(index, bVar44.d0);
                    break;
                case 59:
                    b bVar45 = aVar.f976e;
                    bVar45.e0 = typedArray.getDimensionPixelSize(index, bVar45.e0);
                    break;
                case 60:
                    e eVar11 = aVar.f977f;
                    eVar11.f1014c = typedArray.getFloat(index, eVar11.f1014c);
                    break;
                case 61:
                    b bVar46 = aVar.f976e;
                    bVar46.B = o(typedArray, index, bVar46.B);
                    break;
                case 62:
                    b bVar47 = aVar.f976e;
                    bVar47.C = typedArray.getDimensionPixelSize(index, bVar47.C);
                    break;
                case 63:
                    b bVar48 = aVar.f976e;
                    bVar48.D = typedArray.getFloat(index, bVar48.D);
                    break;
                case 64:
                    c cVar = aVar.f975d;
                    cVar.f1000c = o(typedArray, index, cVar.f1000c);
                    break;
                case 65:
                    if (typedArray.peekValue(index).type == 3) {
                        aVar.f975d.f1002e = typedArray.getString(index);
                    } else {
                        aVar.f975d.f1002e = b.e.a.k.a.b.f2759b[typedArray.getInteger(index, 0)];
                    }
                    break;
                case 66:
                    aVar.f975d.f1004g = typedArray.getInt(index, 0);
                    break;
                case 67:
                    c cVar2 = aVar.f975d;
                    cVar2.j = typedArray.getFloat(index, cVar2.j);
                    break;
                case 68:
                    C0017d c0017d4 = aVar.f974c;
                    c0017d4.f1011e = typedArray.getFloat(index, c0017d4.f1011e);
                    break;
                case 69:
                    aVar.f976e.f0 = typedArray.getFloat(index, 1.0f);
                    break;
                case 70:
                    aVar.f976e.g0 = typedArray.getFloat(index, 1.0f);
                    break;
                case 71:
                    Log.e("ConstraintSet", "CURRENTLY UNSUPPORTED");
                    break;
                case 72:
                    b bVar49 = aVar.f976e;
                    bVar49.h0 = typedArray.getInt(index, bVar49.h0);
                    break;
                case 73:
                    b bVar50 = aVar.f976e;
                    bVar50.i0 = typedArray.getDimensionPixelSize(index, bVar50.i0);
                    break;
                case 74:
                    aVar.f976e.l0 = typedArray.getString(index);
                    break;
                case 75:
                    b bVar51 = aVar.f976e;
                    bVar51.p0 = typedArray.getBoolean(index, bVar51.p0);
                    break;
                case 76:
                    c cVar3 = aVar.f975d;
                    cVar3.f1003f = typedArray.getInt(index, cVar3.f1003f);
                    break;
                case 77:
                    aVar.f976e.m0 = typedArray.getString(index);
                    break;
                case 78:
                    C0017d c0017d5 = aVar.f974c;
                    c0017d5.f1009c = typedArray.getInt(index, c0017d5.f1009c);
                    break;
                case 79:
                    c cVar4 = aVar.f975d;
                    cVar4.f1005h = typedArray.getFloat(index, cVar4.f1005h);
                    break;
                case 80:
                    b bVar52 = aVar.f976e;
                    bVar52.n0 = typedArray.getBoolean(index, bVar52.n0);
                    break;
                case 81:
                    b bVar53 = aVar.f976e;
                    bVar53.o0 = typedArray.getBoolean(index, bVar53.o0);
                    break;
                case 82:
                    c cVar5 = aVar.f975d;
                    cVar5.f1001d = typedArray.getInteger(index, cVar5.f1001d);
                    break;
                case 83:
                    e eVar12 = aVar.f977f;
                    eVar12.j = o(typedArray, index, eVar12.j);
                    break;
                case 84:
                    c cVar6 = aVar.f975d;
                    cVar6.l = typedArray.getInteger(index, cVar6.l);
                    break;
                case 85:
                    c cVar7 = aVar.f975d;
                    cVar7.k = typedArray.getFloat(index, cVar7.k);
                    break;
                case 86:
                    int i3 = typedArray.peekValue(index).type;
                    if (i3 == 1) {
                        aVar.f975d.o = typedArray.getResourceId(index, -1);
                        c cVar8 = aVar.f975d;
                        if (cVar8.o != -1) {
                            cVar8.n = -2;
                        }
                    } else if (i3 == 3) {
                        aVar.f975d.m = typedArray.getString(index);
                        if (aVar.f975d.m.indexOf("/") > 0) {
                            aVar.f975d.o = typedArray.getResourceId(index, -1);
                            aVar.f975d.n = -2;
                        } else {
                            aVar.f975d.n = -1;
                        }
                    } else {
                        c cVar9 = aVar.f975d;
                        cVar9.n = typedArray.getInteger(index, cVar9.o);
                    }
                    break;
                case 87:
                    String hexString = Integer.toHexString(index);
                    int i4 = f965b.get(index);
                    StringBuilder sb = new StringBuilder(String.valueOf(hexString).length() + 33);
                    sb.append("unused attribute 0x");
                    sb.append(hexString);
                    sb.append("   ");
                    sb.append(i4);
                    Log.w("ConstraintSet", sb.toString());
                    break;
                case 88:
                case 89:
                case 90:
                default:
                    String hexString2 = Integer.toHexString(index);
                    int i5 = f965b.get(index);
                    StringBuilder sb2 = new StringBuilder(String.valueOf(hexString2).length() + 34);
                    sb2.append("Unknown attribute 0x");
                    sb2.append(hexString2);
                    sb2.append("   ");
                    sb2.append(i5);
                    Log.w("ConstraintSet", sb2.toString());
                    break;
                case 91:
                    b bVar54 = aVar.f976e;
                    bVar54.s = o(typedArray, index, bVar54.s);
                    break;
                case 92:
                    b bVar55 = aVar.f976e;
                    bVar55.t = o(typedArray, index, bVar55.t);
                    break;
                case 93:
                    b bVar56 = aVar.f976e;
                    bVar56.N = typedArray.getDimensionPixelSize(index, bVar56.N);
                    break;
                case 94:
                    b bVar57 = aVar.f976e;
                    bVar57.U = typedArray.getDimensionPixelSize(index, bVar57.U);
                    break;
                case 95:
                    p(aVar.f976e, typedArray, index, 0);
                    break;
                case 96:
                    p(aVar.f976e, typedArray, index, 1);
                    break;
                case 97:
                    b bVar58 = aVar.f976e;
                    bVar58.q0 = typedArray.getInt(index, bVar58.q0);
                    break;
            }
        }
        b bVar59 = aVar.f976e;
        if (bVar59.l0 != null) {
            bVar59.k0 = null;
        }
    }

    private static void t(Context context, a aVar, TypedArray typedArray) {
        int indexCount = typedArray.getIndexCount();
        a.C0016a c0016a = new a.C0016a();
        aVar.f979h = c0016a;
        aVar.f975d.f999b = false;
        aVar.f976e.f991c = false;
        aVar.f974c.f1007a = false;
        aVar.f977f.f1013b = false;
        for (int i2 = 0; i2 < indexCount; i2++) {
            int index = typedArray.getIndex(i2);
            switch (f966c.get(index)) {
                case 2:
                    c0016a.b(2, typedArray.getDimensionPixelSize(index, aVar.f976e.K));
                    break;
                case 3:
                case 4:
                case 9:
                case 10:
                case 25:
                case 26:
                case 29:
                case 30:
                case 32:
                case 33:
                case 35:
                case 36:
                case 61:
                case 88:
                case 89:
                case 90:
                case 91:
                case 92:
                default:
                    String hexString = Integer.toHexString(index);
                    int i3 = f965b.get(index);
                    StringBuilder sb = new StringBuilder(String.valueOf(hexString).length() + 34);
                    sb.append("Unknown attribute 0x");
                    sb.append(hexString);
                    sb.append("   ");
                    sb.append(i3);
                    Log.w("ConstraintSet", sb.toString());
                    break;
                case 5:
                    c0016a.c(5, typedArray.getString(index));
                    break;
                case 6:
                    c0016a.b(6, typedArray.getDimensionPixelOffset(index, aVar.f976e.E));
                    break;
                case 7:
                    c0016a.b(7, typedArray.getDimensionPixelOffset(index, aVar.f976e.F));
                    break;
                case 8:
                    if (Build.VERSION.SDK_INT >= 17) {
                        c0016a.b(8, typedArray.getDimensionPixelSize(index, aVar.f976e.L));
                    }
                    break;
                case 11:
                    c0016a.b(11, typedArray.getDimensionPixelSize(index, aVar.f976e.R));
                    break;
                case 12:
                    c0016a.b(12, typedArray.getDimensionPixelSize(index, aVar.f976e.S));
                    break;
                case 13:
                    c0016a.b(13, typedArray.getDimensionPixelSize(index, aVar.f976e.O));
                    break;
                case 14:
                    c0016a.b(14, typedArray.getDimensionPixelSize(index, aVar.f976e.Q));
                    break;
                case 15:
                    c0016a.b(15, typedArray.getDimensionPixelSize(index, aVar.f976e.T));
                    break;
                case 16:
                    c0016a.b(16, typedArray.getDimensionPixelSize(index, aVar.f976e.P));
                    break;
                case 17:
                    c0016a.b(17, typedArray.getDimensionPixelOffset(index, aVar.f976e.f995g));
                    break;
                case 18:
                    c0016a.b(18, typedArray.getDimensionPixelOffset(index, aVar.f976e.f996h));
                    break;
                case 19:
                    c0016a.a(19, typedArray.getFloat(index, aVar.f976e.f997i));
                    break;
                case 20:
                    c0016a.a(20, typedArray.getFloat(index, aVar.f976e.y));
                    break;
                case 21:
                    c0016a.b(21, typedArray.getLayoutDimension(index, aVar.f976e.f994f));
                    break;
                case 22:
                    c0016a.b(22, f964a[typedArray.getInt(index, aVar.f974c.f1008b)]);
                    break;
                case 23:
                    c0016a.b(23, typedArray.getLayoutDimension(index, aVar.f976e.f993e));
                    break;
                case 24:
                    c0016a.b(24, typedArray.getDimensionPixelSize(index, aVar.f976e.H));
                    break;
                case 27:
                    c0016a.b(27, typedArray.getInt(index, aVar.f976e.G));
                    break;
                case 28:
                    c0016a.b(28, typedArray.getDimensionPixelSize(index, aVar.f976e.I));
                    break;
                case 31:
                    if (Build.VERSION.SDK_INT >= 17) {
                        c0016a.b(31, typedArray.getDimensionPixelSize(index, aVar.f976e.M));
                    }
                    break;
                case 34:
                    c0016a.b(34, typedArray.getDimensionPixelSize(index, aVar.f976e.J));
                    break;
                case 37:
                    c0016a.a(37, typedArray.getFloat(index, aVar.f976e.z));
                    break;
                case 38:
                    int resourceId = typedArray.getResourceId(index, aVar.f972a);
                    aVar.f972a = resourceId;
                    c0016a.b(38, resourceId);
                    break;
                case 39:
                    c0016a.a(39, typedArray.getFloat(index, aVar.f976e.W));
                    break;
                case 40:
                    c0016a.a(40, typedArray.getFloat(index, aVar.f976e.V));
                    break;
                case 41:
                    c0016a.b(41, typedArray.getInt(index, aVar.f976e.X));
                    break;
                case 42:
                    c0016a.b(42, typedArray.getInt(index, aVar.f976e.Y));
                    break;
                case 43:
                    c0016a.a(43, typedArray.getFloat(index, aVar.f974c.f1010d));
                    break;
                case 44:
                    if (Build.VERSION.SDK_INT >= 21) {
                        c0016a.d(44, true);
                        c0016a.a(44, typedArray.getDimension(index, aVar.f977f.o));
                    }
                    break;
                case 45:
                    c0016a.a(45, typedArray.getFloat(index, aVar.f977f.f1015d));
                    break;
                case 46:
                    c0016a.a(46, typedArray.getFloat(index, aVar.f977f.f1016e));
                    break;
                case 47:
                    c0016a.a(47, typedArray.getFloat(index, aVar.f977f.f1017f));
                    break;
                case 48:
                    c0016a.a(48, typedArray.getFloat(index, aVar.f977f.f1018g));
                    break;
                case 49:
                    c0016a.a(49, typedArray.getDimension(index, aVar.f977f.f1019h));
                    break;
                case 50:
                    c0016a.a(50, typedArray.getDimension(index, aVar.f977f.f1020i));
                    break;
                case 51:
                    c0016a.a(51, typedArray.getDimension(index, aVar.f977f.k));
                    break;
                case 52:
                    c0016a.a(52, typedArray.getDimension(index, aVar.f977f.l));
                    break;
                case 53:
                    if (Build.VERSION.SDK_INT >= 21) {
                        c0016a.a(53, typedArray.getDimension(index, aVar.f977f.m));
                    }
                    break;
                case 54:
                    c0016a.b(54, typedArray.getInt(index, aVar.f976e.Z));
                    break;
                case 55:
                    c0016a.b(55, typedArray.getInt(index, aVar.f976e.a0));
                    break;
                case 56:
                    c0016a.b(56, typedArray.getDimensionPixelSize(index, aVar.f976e.b0));
                    break;
                case 57:
                    c0016a.b(57, typedArray.getDimensionPixelSize(index, aVar.f976e.c0));
                    break;
                case 58:
                    c0016a.b(58, typedArray.getDimensionPixelSize(index, aVar.f976e.d0));
                    break;
                case 59:
                    c0016a.b(59, typedArray.getDimensionPixelSize(index, aVar.f976e.e0));
                    break;
                case 60:
                    c0016a.a(60, typedArray.getFloat(index, aVar.f977f.f1014c));
                    break;
                case 62:
                    c0016a.b(62, typedArray.getDimensionPixelSize(index, aVar.f976e.C));
                    break;
                case 63:
                    c0016a.a(63, typedArray.getFloat(index, aVar.f976e.D));
                    break;
                case 64:
                    c0016a.b(64, o(typedArray, index, aVar.f975d.f1000c));
                    break;
                case 65:
                    if (typedArray.peekValue(index).type == 3) {
                        c0016a.c(65, typedArray.getString(index));
                    } else {
                        c0016a.c(65, b.e.a.k.a.b.f2759b[typedArray.getInteger(index, 0)]);
                    }
                    break;
                case 66:
                    c0016a.b(66, typedArray.getInt(index, 0));
                    break;
                case 67:
                    c0016a.a(67, typedArray.getFloat(index, aVar.f975d.j));
                    break;
                case 68:
                    c0016a.a(68, typedArray.getFloat(index, aVar.f974c.f1011e));
                    break;
                case 69:
                    c0016a.a(69, typedArray.getFloat(index, 1.0f));
                    break;
                case 70:
                    c0016a.a(70, typedArray.getFloat(index, 1.0f));
                    break;
                case 71:
                    Log.e("ConstraintSet", "CURRENTLY UNSUPPORTED");
                    break;
                case 72:
                    c0016a.b(72, typedArray.getInt(index, aVar.f976e.h0));
                    break;
                case 73:
                    c0016a.b(73, typedArray.getDimensionPixelSize(index, aVar.f976e.i0));
                    break;
                case 74:
                    c0016a.c(74, typedArray.getString(index));
                    break;
                case 75:
                    c0016a.d(75, typedArray.getBoolean(index, aVar.f976e.p0));
                    break;
                case 76:
                    c0016a.b(76, typedArray.getInt(index, aVar.f975d.f1003f));
                    break;
                case 77:
                    c0016a.c(77, typedArray.getString(index));
                    break;
                case 78:
                    c0016a.b(78, typedArray.getInt(index, aVar.f974c.f1009c));
                    break;
                case 79:
                    c0016a.a(79, typedArray.getFloat(index, aVar.f975d.f1005h));
                    break;
                case 80:
                    c0016a.d(80, typedArray.getBoolean(index, aVar.f976e.n0));
                    break;
                case 81:
                    c0016a.d(81, typedArray.getBoolean(index, aVar.f976e.o0));
                    break;
                case 82:
                    c0016a.b(82, typedArray.getInteger(index, aVar.f975d.f1001d));
                    break;
                case 83:
                    c0016a.b(83, o(typedArray, index, aVar.f977f.j));
                    break;
                case 84:
                    c0016a.b(84, typedArray.getInteger(index, aVar.f975d.l));
                    break;
                case 85:
                    c0016a.a(85, typedArray.getFloat(index, aVar.f975d.k));
                    break;
                case 86:
                    int i4 = typedArray.peekValue(index).type;
                    if (i4 == 1) {
                        aVar.f975d.o = typedArray.getResourceId(index, -1);
                        c0016a.b(89, aVar.f975d.o);
                        c cVar = aVar.f975d;
                        if (cVar.o != -1) {
                            cVar.n = -2;
                            c0016a.b(88, -2);
                        }
                    } else if (i4 == 3) {
                        aVar.f975d.m = typedArray.getString(index);
                        c0016a.c(90, aVar.f975d.m);
                        if (aVar.f975d.m.indexOf("/") > 0) {
                            aVar.f975d.o = typedArray.getResourceId(index, -1);
                            c0016a.b(89, aVar.f975d.o);
                            aVar.f975d.n = -2;
                            c0016a.b(88, -2);
                        } else {
                            aVar.f975d.n = -1;
                            c0016a.b(88, -1);
                        }
                    } else {
                        c cVar2 = aVar.f975d;
                        cVar2.n = typedArray.getInteger(index, cVar2.o);
                        c0016a.b(88, aVar.f975d.n);
                    }
                    break;
                case 87:
                    String hexString2 = Integer.toHexString(index);
                    int i5 = f965b.get(index);
                    StringBuilder sb2 = new StringBuilder(String.valueOf(hexString2).length() + 33);
                    sb2.append("unused attribute 0x");
                    sb2.append(hexString2);
                    sb2.append("   ");
                    sb2.append(i5);
                    Log.w("ConstraintSet", sb2.toString());
                    break;
                case 93:
                    c0016a.b(93, typedArray.getDimensionPixelSize(index, aVar.f976e.N));
                    break;
                case 94:
                    c0016a.b(94, typedArray.getDimensionPixelSize(index, aVar.f976e.U));
                    break;
                case 95:
                    p(c0016a, typedArray, index, 0);
                    break;
                case 96:
                    p(c0016a, typedArray, index, 1);
                    break;
                case 97:
                    c0016a.b(97, typedArray.getInt(index, aVar.f976e.q0));
                    break;
                case 98:
                    if (b.e.b.b.j.z) {
                        int resourceId2 = typedArray.getResourceId(index, aVar.f972a);
                        aVar.f972a = resourceId2;
                        if (resourceId2 == -1) {
                            aVar.f973b = typedArray.getString(index);
                        }
                    } else if (typedArray.peekValue(index).type == 3) {
                        aVar.f973b = typedArray.getString(index);
                    } else {
                        aVar.f972a = typedArray.getResourceId(index, aVar.f972a);
                    }
                    break;
            }
        }
    }

    public void c(ConstraintLayout constraintLayout) {
        d(constraintLayout, true);
        constraintLayout.setConstraintSet(null);
        constraintLayout.requestLayout();
    }

    void d(ConstraintLayout constraintLayout, boolean z) {
        int childCount = constraintLayout.getChildCount();
        HashSet<Integer> hashSet = new HashSet(this.f971h.keySet());
        for (int i2 = 0; i2 < childCount; i2++) {
            View childAt = constraintLayout.getChildAt(i2);
            int id = childAt.getId();
            if (!this.f971h.containsKey(Integer.valueOf(id))) {
                String strValueOf = String.valueOf(b.e.b.b.a.b(childAt));
                Log.w("ConstraintSet", strValueOf.length() != 0 ? "id unknown ".concat(strValueOf) : new String("id unknown "));
            } else {
                if (this.f970g && id == -1) {
                    throw new RuntimeException("All children of ConstraintLayout must have ids to use ConstraintSet");
                }
                if (id != -1) {
                    if (this.f971h.containsKey(Integer.valueOf(id))) {
                        hashSet.remove(Integer.valueOf(id));
                        a aVar = this.f971h.get(Integer.valueOf(id));
                        if (aVar != null) {
                            if (childAt instanceof Barrier) {
                                aVar.f976e.j0 = 1;
                                Barrier barrier = (Barrier) childAt;
                                barrier.setId(id);
                                barrier.setType(aVar.f976e.h0);
                                barrier.setMargin(aVar.f976e.i0);
                                barrier.setAllowsGoneWidget(aVar.f976e.p0);
                                b bVar = aVar.f976e;
                                int[] iArr = bVar.k0;
                                if (iArr != null) {
                                    barrier.setReferencedIds(iArr);
                                } else {
                                    String str = bVar.l0;
                                    if (str != null) {
                                        bVar.k0 = j(barrier, str);
                                        barrier.setReferencedIds(aVar.f976e.k0);
                                    }
                                }
                            }
                            ConstraintLayout.b bVar2 = (ConstraintLayout.b) childAt.getLayoutParams();
                            bVar2.a();
                            aVar.d(bVar2);
                            if (z) {
                                androidx.constraintlayout.widget.a.d(childAt, aVar.f978g);
                            }
                            childAt.setLayoutParams(bVar2);
                            C0017d c0017d = aVar.f974c;
                            if (c0017d.f1009c == 0) {
                                childAt.setVisibility(c0017d.f1008b);
                            }
                            int i3 = Build.VERSION.SDK_INT;
                            if (i3 >= 17) {
                                childAt.setAlpha(aVar.f974c.f1010d);
                                childAt.setRotation(aVar.f977f.f1014c);
                                childAt.setRotationX(aVar.f977f.f1015d);
                                childAt.setRotationY(aVar.f977f.f1016e);
                                childAt.setScaleX(aVar.f977f.f1017f);
                                childAt.setScaleY(aVar.f977f.f1018g);
                                e eVar = aVar.f977f;
                                if (eVar.j != -1) {
                                    View viewFindViewById = ((View) childAt.getParent()).findViewById(aVar.f977f.j);
                                    if (viewFindViewById != null) {
                                        float top = (viewFindViewById.getTop() + viewFindViewById.getBottom()) / 2.0f;
                                        float left = (viewFindViewById.getLeft() + viewFindViewById.getRight()) / 2.0f;
                                        if (childAt.getRight() - childAt.getLeft() > 0 && childAt.getBottom() - childAt.getTop() > 0) {
                                            float left2 = left - childAt.getLeft();
                                            float top2 = top - childAt.getTop();
                                            childAt.setPivotX(left2);
                                            childAt.setPivotY(top2);
                                        }
                                    }
                                } else {
                                    if (!Float.isNaN(eVar.f1019h)) {
                                        childAt.setPivotX(aVar.f977f.f1019h);
                                    }
                                    if (!Float.isNaN(aVar.f977f.f1020i)) {
                                        childAt.setPivotY(aVar.f977f.f1020i);
                                    }
                                }
                                childAt.setTranslationX(aVar.f977f.k);
                                childAt.setTranslationY(aVar.f977f.l);
                                if (i3 >= 21) {
                                    childAt.setTranslationZ(aVar.f977f.m);
                                    e eVar2 = aVar.f977f;
                                    if (eVar2.n) {
                                        childAt.setElevation(eVar2.o);
                                    }
                                }
                            }
                        }
                    } else {
                        StringBuilder sb = new StringBuilder(43);
                        sb.append("WARNING NO CONSTRAINTS for view ");
                        sb.append(id);
                        Log.v("ConstraintSet", sb.toString());
                    }
                }
            }
        }
        for (Integer num : hashSet) {
            a aVar2 = this.f971h.get(num);
            if (aVar2 != null) {
                if (aVar2.f976e.j0 == 1) {
                    Barrier barrier2 = new Barrier(constraintLayout.getContext());
                    barrier2.setId(num.intValue());
                    b bVar3 = aVar2.f976e;
                    int[] iArr2 = bVar3.k0;
                    if (iArr2 != null) {
                        barrier2.setReferencedIds(iArr2);
                    } else {
                        String str2 = bVar3.l0;
                        if (str2 != null) {
                            bVar3.k0 = j(barrier2, str2);
                            barrier2.setReferencedIds(aVar2.f976e.k0);
                        }
                    }
                    barrier2.setType(aVar2.f976e.h0);
                    barrier2.setMargin(aVar2.f976e.i0);
                    ConstraintLayout.b bVarGenerateDefaultLayoutParams = constraintLayout.generateDefaultLayoutParams();
                    barrier2.s();
                    aVar2.d(bVarGenerateDefaultLayoutParams);
                    constraintLayout.addView(barrier2, bVarGenerateDefaultLayoutParams);
                }
                if (aVar2.f976e.f990b) {
                    View guideline = new Guideline(constraintLayout.getContext());
                    guideline.setId(num.intValue());
                    ConstraintLayout.b bVarGenerateDefaultLayoutParams2 = constraintLayout.generateDefaultLayoutParams();
                    aVar2.d(bVarGenerateDefaultLayoutParams2);
                    constraintLayout.addView(guideline, bVarGenerateDefaultLayoutParams2);
                }
            }
        }
        for (int i4 = 0; i4 < childCount; i4++) {
            View childAt2 = constraintLayout.getChildAt(i4);
            if (childAt2 instanceof androidx.constraintlayout.widget.b) {
                ((androidx.constraintlayout.widget.b) childAt2).i(constraintLayout);
            }
        }
    }

    public void e(int i2, int i3) {
        a aVar;
        if (!this.f971h.containsKey(Integer.valueOf(i2)) || (aVar = this.f971h.get(Integer.valueOf(i2))) == null) {
            return;
        }
        switch (i3) {
            case 1:
                b bVar = aVar.f976e;
                bVar.k = -1;
                bVar.j = -1;
                bVar.H = -1;
                bVar.O = Integer.MIN_VALUE;
                return;
            case 2:
                b bVar2 = aVar.f976e;
                bVar2.m = -1;
                bVar2.l = -1;
                bVar2.I = -1;
                bVar2.Q = Integer.MIN_VALUE;
                return;
            case 3:
                b bVar3 = aVar.f976e;
                bVar3.o = -1;
                bVar3.n = -1;
                bVar3.J = 0;
                bVar3.P = Integer.MIN_VALUE;
                return;
            case 4:
                b bVar4 = aVar.f976e;
                bVar4.p = -1;
                bVar4.q = -1;
                bVar4.K = 0;
                bVar4.R = Integer.MIN_VALUE;
                return;
            case 5:
                b bVar5 = aVar.f976e;
                bVar5.r = -1;
                bVar5.s = -1;
                bVar5.t = -1;
                bVar5.N = 0;
                bVar5.U = Integer.MIN_VALUE;
                return;
            case 6:
                b bVar6 = aVar.f976e;
                bVar6.u = -1;
                bVar6.v = -1;
                bVar6.M = 0;
                bVar6.T = Integer.MIN_VALUE;
                return;
            case 7:
                b bVar7 = aVar.f976e;
                bVar7.w = -1;
                bVar7.x = -1;
                bVar7.L = 0;
                bVar7.S = Integer.MIN_VALUE;
                return;
            case 8:
                b bVar8 = aVar.f976e;
                bVar8.D = -1.0f;
                bVar8.C = -1;
                bVar8.B = -1;
                return;
            default:
                throw new IllegalArgumentException("unknown constraint");
        }
    }

    public void f(Context context, int i2) {
        g((ConstraintLayout) LayoutInflater.from(context).inflate(i2, (ViewGroup) null));
    }

    public void g(ConstraintLayout constraintLayout) {
        int childCount = constraintLayout.getChildCount();
        this.f971h.clear();
        for (int i2 = 0; i2 < childCount; i2++) {
            View childAt = constraintLayout.getChildAt(i2);
            ConstraintLayout.b bVar = (ConstraintLayout.b) childAt.getLayoutParams();
            int id = childAt.getId();
            if (this.f970g && id == -1) {
                throw new RuntimeException("All children of ConstraintLayout must have ids to use ConstraintSet");
            }
            if (!this.f971h.containsKey(Integer.valueOf(id))) {
                this.f971h.put(Integer.valueOf(id), new a());
            }
            a aVar = this.f971h.get(Integer.valueOf(id));
            if (aVar != null) {
                aVar.f978g = androidx.constraintlayout.widget.a.b(this.f969f, childAt);
                aVar.f(id, bVar);
                aVar.f974c.f1008b = childAt.getVisibility();
                int i3 = Build.VERSION.SDK_INT;
                if (i3 >= 17) {
                    aVar.f974c.f1010d = childAt.getAlpha();
                    aVar.f977f.f1014c = childAt.getRotation();
                    aVar.f977f.f1015d = childAt.getRotationX();
                    aVar.f977f.f1016e = childAt.getRotationY();
                    aVar.f977f.f1017f = childAt.getScaleX();
                    aVar.f977f.f1018g = childAt.getScaleY();
                    float pivotX = childAt.getPivotX();
                    float pivotY = childAt.getPivotY();
                    if (pivotX != 0.0d || pivotY != 0.0d) {
                        e eVar = aVar.f977f;
                        eVar.f1019h = pivotX;
                        eVar.f1020i = pivotY;
                    }
                    aVar.f977f.k = childAt.getTranslationX();
                    aVar.f977f.l = childAt.getTranslationY();
                    if (i3 >= 21) {
                        aVar.f977f.m = childAt.getTranslationZ();
                        e eVar2 = aVar.f977f;
                        if (eVar2.n) {
                            eVar2.o = childAt.getElevation();
                        }
                    }
                }
                if (childAt instanceof Barrier) {
                    Barrier barrier = (Barrier) childAt;
                    aVar.f976e.p0 = barrier.getAllowsGoneWidget();
                    aVar.f976e.k0 = barrier.getReferencedIds();
                    aVar.f976e.h0 = barrier.getType();
                    aVar.f976e.i0 = barrier.getMargin();
                }
            }
        }
    }

    public void h(androidx.constraintlayout.widget.e eVar) {
        int childCount = eVar.getChildCount();
        this.f971h.clear();
        for (int i2 = 0; i2 < childCount; i2++) {
            View childAt = eVar.getChildAt(i2);
            androidx.constraintlayout.widget.e.a aVar = (androidx.constraintlayout.widget.e.a) childAt.getLayoutParams();
            int id = childAt.getId();
            if (this.f970g && id == -1) {
                throw new RuntimeException("All children of ConstraintLayout must have ids to use ConstraintSet");
            }
            if (!this.f971h.containsKey(Integer.valueOf(id))) {
                this.f971h.put(Integer.valueOf(id), new a());
            }
            a aVar2 = this.f971h.get(Integer.valueOf(id));
            if (aVar2 != null) {
                if (childAt instanceof androidx.constraintlayout.widget.b) {
                    aVar2.h((androidx.constraintlayout.widget.b) childAt, id, aVar);
                }
                aVar2.g(id, aVar);
            }
        }
    }

    public void i(int i2, int i3, int i4, float f2) {
        b bVar = l(i2).f976e;
        bVar.B = i3;
        bVar.C = i4;
        bVar.D = f2;
    }

    public void m(Context context, int i2) {
        XmlResourceParser xml = context.getResources().getXml(i2);
        try {
            for (int eventType = xml.getEventType(); eventType != 1; eventType = xml.next()) {
                if (eventType == 0) {
                    xml.getName();
                } else if (eventType == 2) {
                    String name = xml.getName();
                    a aVarK = k(context, Xml.asAttributeSet(xml), false);
                    if (name.equalsIgnoreCase("Guideline")) {
                        aVarK.f976e.f990b = true;
                    }
                    this.f971h.put(Integer.valueOf(aVarK.f972a), aVarK);
                }
            }
        } catch (IOException e2) {
            e2.printStackTrace();
        } catch (XmlPullParserException e3) {
            e3.printStackTrace();
        }
    }

    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    public void n(Context context, XmlPullParser xmlPullParser) {
        a aVarK;
        try {
            int eventType = xmlPullParser.getEventType();
            a aVar = null;
            while (eventType != 1) {
                if (eventType == 0) {
                    xmlPullParser.getName();
                } else if (eventType == 2) {
                    switch (xmlPullParser.getName()) {
                        case "Constraint":
                            aVarK = k(context, Xml.asAttributeSet(xmlPullParser), false);
                            break;
                        case "ConstraintOverride":
                            aVarK = k(context, Xml.asAttributeSet(xmlPullParser), true);
                            break;
                        case "Guideline":
                            aVarK = k(context, Xml.asAttributeSet(xmlPullParser), false);
                            b bVar = aVarK.f976e;
                            bVar.f990b = true;
                            bVar.f991c = true;
                            break;
                        case "Barrier":
                            aVarK = k(context, Xml.asAttributeSet(xmlPullParser), false);
                            aVarK.f976e.j0 = 1;
                            break;
                        case "PropertySet":
                            if (aVar == null) {
                                int lineNumber = xmlPullParser.getLineNumber();
                                StringBuilder sb = new StringBuilder(56);
                                sb.append("XML parser error must be within a Constraint ");
                                sb.append(lineNumber);
                                throw new RuntimeException(sb.toString());
                            }
                            aVar.f974c.b(context, Xml.asAttributeSet(xmlPullParser));
                            continue;
                            break;
                            break;
                        case "Transform":
                            if (aVar == null) {
                                int lineNumber2 = xmlPullParser.getLineNumber();
                                StringBuilder sb2 = new StringBuilder(56);
                                sb2.append("XML parser error must be within a Constraint ");
                                sb2.append(lineNumber2);
                                throw new RuntimeException(sb2.toString());
                            }
                            aVar.f977f.b(context, Xml.asAttributeSet(xmlPullParser));
                            continue;
                            break;
                            break;
                        case "Layout":
                            if (aVar == null) {
                                int lineNumber3 = xmlPullParser.getLineNumber();
                                StringBuilder sb3 = new StringBuilder(56);
                                sb3.append("XML parser error must be within a Constraint ");
                                sb3.append(lineNumber3);
                                throw new RuntimeException(sb3.toString());
                            }
                            aVar.f976e.b(context, Xml.asAttributeSet(xmlPullParser));
                            continue;
                            break;
                            break;
                        case "Motion":
                            if (aVar == null) {
                                int lineNumber4 = xmlPullParser.getLineNumber();
                                StringBuilder sb4 = new StringBuilder(56);
                                sb4.append("XML parser error must be within a Constraint ");
                                sb4.append(lineNumber4);
                                throw new RuntimeException(sb4.toString());
                            }
                            aVar.f975d.b(context, Xml.asAttributeSet(xmlPullParser));
                            continue;
                            break;
                            break;
                        case "CustomAttribute":
                        case "CustomMethod":
                            if (aVar == null) {
                                int lineNumber5 = xmlPullParser.getLineNumber();
                                StringBuilder sb5 = new StringBuilder(56);
                                sb5.append("XML parser error must be within a Constraint ");
                                sb5.append(lineNumber5);
                                throw new RuntimeException(sb5.toString());
                            }
                            androidx.constraintlayout.widget.a.c(context, xmlPullParser, aVar.f978g);
                            continue;
                            break;
                            break;
                        default:
                            continue;
                            break;
                    }
                    aVar = aVarK;
                } else if (eventType == 3) {
                    String lowerCase = xmlPullParser.getName().toLowerCase(Locale.ROOT);
                    switch (lowerCase.hashCode()) {
                        case -2075718416:
                            if (lowerCase.equals("guideline")) {
                            }
                            break;
                        case -190376483:
                            if (lowerCase.equals("constraint")) {
                            }
                            break;
                        case 426575017:
                            if (lowerCase.equals("constraintoverride")) {
                            }
                            break;
                        case 2146106725:
                            if (lowerCase.equals("constraintset")) {
                            }
                            break;
                    }
                    if (r4 == 0) {
                        return;
                    }
                    if (r4 == 1 || r4 == 2 || r4 == 3) {
                        this.f971h.put(Integer.valueOf(aVar.f972a), aVar);
                        aVar = null;
                    }
                }
                eventType = xmlPullParser.next();
            }
        } catch (IOException e2) {
            e2.printStackTrace();
        } catch (XmlPullParserException e3) {
            e3.printStackTrace();
        }
    }
}
