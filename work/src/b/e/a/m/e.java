package b.e.a.m;

import b.e.a.m.m.n;
import b.e.a.m.m.p;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.Iterator;

/* JADX INFO: compiled from: ConstraintWidget.java */
/* JADX INFO: loaded from: classes.dex */
public class e {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static float f2819a = 0.5f;
    boolean A0;
    boolean B0;
    public float[] C0;
    protected e[] D0;
    protected e[] E0;
    e F0;
    e G0;
    public int H0;
    public int I0;
    private boolean K;
    public d V;
    public d[] W;
    protected ArrayList<d> X;
    private boolean[] Y;
    public b[] Z;
    public e a0;
    int b0;
    int c0;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public b.e.a.m.m.c f2822d;
    public float d0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public b.e.a.m.m.c f2823e;
    protected int e0;
    protected int f0;
    protected int g0;
    int h0;
    int i0;
    protected int j0;
    protected int k0;
    int l0;
    protected int m0;
    protected int n0;
    float o0;
    float p0;
    private Object q0;
    private int r0;
    private int s0;
    private String t0;
    private String u0;
    boolean v0;
    boolean w0;
    boolean x0;
    int y0;
    int z0;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public boolean f2820b = false;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public p[] f2821c = new p[2];

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public b.e.a.m.m.l f2824f = null;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public n f2825g = null;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public boolean[] f2826h = {true, true};

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    boolean f2827i = false;
    private boolean j = true;
    private boolean k = false;
    private boolean l = true;
    private int m = -1;
    private int n = -1;
    public b.e.a.l.a o = new b.e.a.l.a(this);
    private boolean p = false;
    private boolean q = false;
    private boolean r = false;
    private boolean s = false;
    public int t = -1;
    public int u = -1;
    private int v = 0;
    public int w = 0;
    public int x = 0;
    public int[] y = new int[2];
    public int z = 0;
    public int A = 0;
    public float B = 1.0f;
    public int C = 0;
    public int D = 0;
    public float E = 1.0f;
    int F = -1;
    float G = 1.0f;
    private int[] H = {Integer.MAX_VALUE, Integer.MAX_VALUE};
    private float I = 0.0f;
    private boolean J = false;
    private boolean L = false;
    private int M = 0;
    private int N = 0;
    public d O = new d(this, d.b.LEFT);
    public d P = new d(this, d.b.TOP);
    public d Q = new d(this, d.b.RIGHT);
    public d R = new d(this, d.b.BOTTOM);
    public d S = new d(this, d.b.BASELINE);
    d T = new d(this, d.b.CENTER_X);
    d U = new d(this, d.b.CENTER_Y);

    /* JADX INFO: compiled from: ConstraintWidget.java */
    static /* synthetic */ class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        static final /* synthetic */ int[] f2828a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        static final /* synthetic */ int[] f2829b;

        static {
            int[] iArr = new int[b.values().length];
            f2829b = iArr;
            try {
                iArr[b.FIXED.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                f2829b[b.WRAP_CONTENT.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                f2829b[b.MATCH_PARENT.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                f2829b[b.MATCH_CONSTRAINT.ordinal()] = 4;
            } catch (NoSuchFieldError unused4) {
            }
            int[] iArr2 = new int[d.b.values().length];
            f2828a = iArr2;
            try {
                iArr2[d.b.LEFT.ordinal()] = 1;
            } catch (NoSuchFieldError unused5) {
            }
            try {
                f2828a[d.b.TOP.ordinal()] = 2;
            } catch (NoSuchFieldError unused6) {
            }
            try {
                f2828a[d.b.RIGHT.ordinal()] = 3;
            } catch (NoSuchFieldError unused7) {
            }
            try {
                f2828a[d.b.BOTTOM.ordinal()] = 4;
            } catch (NoSuchFieldError unused8) {
            }
            try {
                f2828a[d.b.BASELINE.ordinal()] = 5;
            } catch (NoSuchFieldError unused9) {
            }
            try {
                f2828a[d.b.CENTER.ordinal()] = 6;
            } catch (NoSuchFieldError unused10) {
            }
            try {
                f2828a[d.b.CENTER_X.ordinal()] = 7;
            } catch (NoSuchFieldError unused11) {
            }
            try {
                f2828a[d.b.CENTER_Y.ordinal()] = 8;
            } catch (NoSuchFieldError unused12) {
            }
            try {
                f2828a[d.b.NONE.ordinal()] = 9;
            } catch (NoSuchFieldError unused13) {
            }
        }
    }

    /* JADX INFO: compiled from: ConstraintWidget.java */
    public enum b {
        FIXED,
        WRAP_CONTENT,
        MATCH_CONSTRAINT,
        MATCH_PARENT
    }

    public e() {
        d dVar = new d(this, d.b.CENTER);
        this.V = dVar;
        this.W = new d[]{this.O, this.Q, this.P, this.R, this.S, dVar};
        this.X = new ArrayList<>();
        this.Y = new boolean[2];
        b bVar = b.FIXED;
        this.Z = new b[]{bVar, bVar};
        this.a0 = null;
        this.b0 = 0;
        this.c0 = 0;
        this.d0 = 0.0f;
        this.e0 = -1;
        this.f0 = 0;
        this.g0 = 0;
        this.h0 = 0;
        this.i0 = 0;
        this.j0 = 0;
        this.k0 = 0;
        this.l0 = 0;
        float f2 = f2819a;
        this.o0 = f2;
        this.p0 = f2;
        this.r0 = 0;
        this.s0 = 0;
        this.t0 = null;
        this.u0 = null;
        this.x0 = false;
        this.y0 = 0;
        this.z0 = 0;
        this.C0 = new float[]{-1.0f, -1.0f};
        this.D0 = new e[]{null, null};
        this.E0 = new e[]{null, null};
        this.F0 = null;
        this.G0 = null;
        this.H0 = -1;
        this.I0 = -1;
        d();
    }

    private boolean a0(int i2) {
        int i3 = i2 * 2;
        d[] dVarArr = this.W;
        if (dVarArr[i3].f2806f != null && dVarArr[i3].f2806f.f2806f != dVarArr[i3]) {
            int i4 = i3 + 1;
            if (dVarArr[i4].f2806f != null && dVarArr[i4].f2806f.f2806f == dVarArr[i4]) {
                return true;
            }
        }
        return false;
    }

    private void d() {
        this.X.add(this.O);
        this.X.add(this.P);
        this.X.add(this.Q);
        this.X.add(this.R);
        this.X.add(this.T);
        this.X.add(this.U);
        this.X.add(this.V);
        this.X.add(this.S);
    }

    /* JADX WARN: Code duplicated, block: B:101:0x016a  */
    /* JADX WARN: Code duplicated, block: B:103:0x016d  */
    /* JADX WARN: Code duplicated, block: B:109:0x0197  */
    /* JADX WARN: Code duplicated, block: B:112:0x01ca  */
    /* JADX WARN: Code duplicated, block: B:114:0x01d5  */
    /* JADX WARN: Code duplicated, block: B:116:0x01e8 A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:121:0x01f2  */
    /* JADX WARN: Code duplicated, block: B:248:0x03f5  */
    /* JADX WARN: Code duplicated, block: B:250:0x03f9  */
    /* JADX WARN: Code duplicated, block: B:256:0x040c  */
    /* JADX WARN: Code duplicated, block: B:258:0x043d  */
    /* JADX WARN: Code duplicated, block: B:266:0x0460  */
    /* JADX WARN: Code duplicated, block: B:276:0x0477  */
    /* JADX WARN: Code duplicated, block: B:279:0x0491  */
    /* JADX WARN: Code duplicated, block: B:289:0x04ab  */
    /* JADX WARN: Code duplicated, block: B:292:0x04b3  */
    /* JADX WARN: Code duplicated, block: B:293:0x04b5 A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:313:0x04db  */
    /* JADX WARN: Code duplicated, block: B:315:0x04de  */
    /* JADX WARN: Code duplicated, block: B:317:0x04e4 A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:323:0x04fc A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:324:0x04fe  */
    /* JADX WARN: Code duplicated, block: B:325:0x0503  */
    /* JADX WARN: Code duplicated, block: B:327:0x0506  */
    /* JADX WARN: Code duplicated, block: B:328:0x050b  */
    /* JADX WARN: Code duplicated, block: B:330:0x050e A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:34:0x008b  */
    /* JADX WARN: Code duplicated, block: B:363:0x0561 A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:37:0x0095  */
    /* JADX WARN: Code duplicated, block: B:382:0x0593  */
    /* JADX WARN: Code duplicated, block: B:38:0x0099  */
    /* JADX WARN: Code duplicated, block: B:396:? A[ADDED_TO_REGION, RETURN, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:40:0x009d  */
    /* JADX WARN: Code duplicated, block: B:44:0x00a9 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:45:0x00ab A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:47:0x00b9  */
    /* JADX WARN: Code duplicated, block: B:49:0x00bf A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:50:0x00c1  */
    /* JADX WARN: Code duplicated, block: B:52:0x00ca  */
    /* JADX WARN: Code duplicated, block: B:55:0x00d2  */
    /* JADX WARN: Code duplicated, block: B:56:0x00d6  */
    /* JADX WARN: Code duplicated, block: B:59:0x00e8  */
    /* JADX WARN: Code duplicated, block: B:71:0x010e  */
    /* JADX WARN: Code duplicated, block: B:72:0x0110  */
    /* JADX WARN: Code duplicated, block: B:74:0x0113  */
    /* JADX WARN: Code duplicated, block: B:75:0x0115  */
    /* JADX WARN: Code duplicated, block: B:81:0x011e  */
    /* JADX WARN: Code duplicated, block: B:83:0x0129  */
    /* JADX WARN: Code duplicated, block: B:87:0x0130  */
    /* JADX WARN: Code duplicated, block: B:89:0x0133  */
    /* JADX WARN: Code duplicated, block: B:90:0x0139  */
    /* JADX WARN: Code duplicated, block: B:92:0x0140  */
    /* JADX WARN: Code duplicated, block: B:95:0x0145 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:96:0x0147  */
    /* JADX WARN: Code duplicated, block: B:97:0x014b A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:98:0x014d  */
    /* JADX WARN: Code duplicated, block: B:99:0x0155  */
    private void i(b.e.a.d dVar, boolean z, boolean z2, boolean z3, boolean z4, b.e.a.i iVar, b.e.a.i iVar2, b bVar, boolean z5, d dVar2, d dVar3, int i2, int i3, int i4, int i5, float f2, boolean z6, boolean z7, boolean z8, boolean z9, boolean z10, int i6, int i7, int i8, int i9, float f3, boolean z11) {
        int i10;
        boolean z12;
        int i11;
        int i12;
        int i13;
        int iMin;
        int i14;
        int i15;
        int i16;
        int i17;
        boolean z13;
        d.b bVarJ;
        d.b bVar2;
        b.e.a.i iVarQ;
        b.e.a.i iVarQ2;
        boolean z14;
        d dVar4;
        int iE;
        int i18;
        int i19;
        int i20;
        boolean z15;
        boolean z16;
        int i21;
        boolean z17;
        boolean z18;
        b.e.a.i iVar3;
        int i22;
        boolean z19;
        boolean z20;
        b.e.a.i iVar4;
        e eVar;
        e eVar2;
        b.e.a.i iVar5;
        e eVar3;
        int i23;
        int i24;
        int iE2;
        int iMin2;
        int i25;
        int i26;
        int i27;
        int i28;
        int i29;
        int i30;
        e eVar4;
        e eVar5;
        int i31 = i9;
        b.e.a.i iVarQ3 = dVar.q(dVar2);
        b.e.a.i iVarQ4 = dVar.q(dVar3);
        b.e.a.i iVarQ5 = dVar.q(dVar2.i());
        b.e.a.i iVarQ6 = dVar.q(dVar3.i());
        if (b.e.a.d.w() != null) {
            b.e.a.d.w();
            throw null;
        }
        boolean zN = dVar2.n();
        boolean zN2 = dVar3.n();
        boolean zN3 = this.V.n();
        int i32 = zN2 ? (zN ? 1 : 0) + 1 : zN ? 1 : 0;
        if (zN3) {
            i32++;
        }
        int i33 = z6 ? 3 : i6;
        int i34 = a.f2829b[bVar.ordinal()];
        if (i34 != 1 && i34 != 2 && i34 != 3 && i34 == 4) {
            i10 = i33;
            z12 = i10 != 4;
            i11 = this.m;
            if (i11 != -1 && z) {
                this.m = -1;
                i3 = i11;
                z12 = false;
            }
            i12 = this.n;
            if (i12 != -1 || z) {
                i12 = i3;
            } else {
                this.n = -1;
                z12 = false;
            }
            i13 = i12;
            if (this.s0 == 8) {
                iMin = 0;
                z12 = false;
            } else {
                iMin = i13;
            }
            if (!z11) {
                if (zN && !zN2 && !zN3) {
                    dVar.f(iVarQ3, i2);
                } else if (!zN && !zN2) {
                    dVar.e(iVarQ3, iVarQ5, dVar2.e(), 8);
                }
            }
            if (!z12) {
                if (i32 == 2 && !z6 && (i10 == 1 || i10 == 0)) {
                    int iMax = Math.max(i8, iMin);
                    if (i31 > 0) {
                        iMax = Math.min(i31, iMax);
                    }
                    dVar.e(iVarQ4, iVarQ3, iMax, 8);
                    z13 = false;
                } else {
                    if (i8 == -2) {
                        i14 = iMin;
                    } else {
                        i14 = i8;
                    }
                    if (i31 == -2) {
                        i15 = iMin;
                    } else {
                        i15 = i31;
                    }
                    if (iMin > 0 && i10 != 1) {
                        iMin = 0;
                    }
                    if (i14 > 0) {
                        dVar.h(iVarQ4, iVarQ3, i14, 8);
                        iMin = Math.max(iMin, i14);
                    }
                    if (i15 > 0) {
                        if (z2 || i10 != 1) {
                            z14 = true;
                        } else {
                            z14 = false;
                        }
                        if (z14) {
                            i16 = 8;
                            dVar.j(iVarQ4, iVarQ3, i15, 8);
                        } else {
                            i16 = 8;
                        }
                        iMin = Math.min(iMin, i15);
                    } else {
                        i16 = 8;
                    }
                    if (i10 == 1) {
                        if (z2) {
                            dVar.e(iVarQ4, iVarQ3, iMin, i16);
                        } else if (z8) {
                            dVar.e(iVarQ4, iVarQ3, iMin, 5);
                            dVar.j(iVarQ4, iVarQ3, iMin, i16);
                        } else {
                            dVar.e(iVarQ4, iVarQ3, iMin, 5);
                            dVar.j(iVarQ4, iVarQ3, iMin, i16);
                        }
                        i31 = i15;
                        i32 = i32 == true ? 1 : 0;
                        iVarQ4 = iVarQ4;
                        z13 = z12;
                        iVarQ6 = iVarQ6;
                        z4 = z4;
                        i17 = i14;
                        iVarQ5 = iVarQ5;
                    } else if (i10 == 2) {
                        bVarJ = dVar2.j();
                        bVar2 = d.b.TOP;
                        if (bVarJ != bVar2 || dVar2.j() == d.b.BOTTOM) {
                            iVarQ = dVar.q(this.a0.m(bVar2));
                            iVarQ2 = dVar.q(this.a0.m(d.b.BOTTOM));
                        } else {
                            iVarQ = dVar.q(this.a0.m(d.b.LEFT));
                            iVarQ2 = dVar.q(this.a0.m(d.b.RIGHT));
                        }
                        b.e.a.i iVar6 = iVarQ;
                        b.e.a.b bVarR = dVar.r();
                        int i35 = i15;
                        i32 = i32 == true ? 1 : 0;
                        iVarQ6 = iVarQ6;
                        int i36 = i14;
                        iVarQ5 = iVarQ5;
                        iVarQ4 = iVarQ4;
                        dVar.d(bVarR.k(iVarQ4, iVarQ3, iVarQ2, iVar6, f3));
                        if (z2) {
                            z12 = false;
                        }
                        i31 = i35;
                        i17 = i36;
                        z13 = z12;
                        z4 = z4;
                    } else {
                        int i37 = i15;
                        int i38 = i14;
                        i32 = i32 == true ? 1 : 0;
                        iVarQ5 = iVarQ5;
                        iVarQ4 = iVarQ4;
                        iVarQ6 = iVarQ6;
                        i31 = i37;
                        i17 = i38;
                        z13 = z12;
                        z4 = true;
                    }
                }
                if (z11 || z8) {
                    if (i32 >= 2 && z2 && z4) {
                        dVar.h(iVarQ3, iVar, 0, 8);
                        boolean z21 = z || this.S.f2806f == null;
                        if (!z && (dVar4 = this.S.f2806f) != null) {
                            e eVar6 = dVar4.f2804d;
                            if (eVar6.d0 != 0.0f) {
                                b[] bVarArr = eVar6.Z;
                                b bVar3 = bVarArr[0];
                                b bVar4 = b.MATCH_CONSTRAINT;
                                if (bVar3 == bVar4 && bVarArr[1] == bVar4) {
                                    z21 = true;
                                } else {
                                    z21 = false;
                                }
                            } else {
                                z21 = false;
                            }
                        }
                        if (z21) {
                            dVar.h(iVar2, iVarQ4, 0, 8);
                            return;
                        }
                        return;
                    }
                    return;
                }
                if (zN || zN2 || zN3) {
                    if (!zN || zN2) {
                        if (zN || !zN2) {
                            iE = 0;
                            if (zN && zN2) {
                                e eVar7 = dVar2.f2806f.f2804d;
                                e eVar8 = dVar3.f2806f.f2804d;
                                e eVarI = I();
                                if (z13) {
                                    if (i10 == 0) {
                                        if (i31 != 0 || i17 != 0) {
                                            i29 = 5;
                                            i30 = 5;
                                            z15 = true;
                                            z17 = false;
                                            z16 = true;
                                        } else if (iVarQ5.f2742i && iVarQ6.f2742i) {
                                            dVar.e(iVarQ3, iVarQ5, dVar2.e(), 8);
                                            dVar.e(iVarQ4, iVarQ6, -dVar3.e(), 8);
                                            return;
                                        } else {
                                            i29 = 8;
                                            i30 = 8;
                                            z15 = false;
                                            z17 = true;
                                            z16 = false;
                                        }
                                        if ((eVar7 instanceof b.e.a.m.a) || (eVar8 instanceof b.e.a.m.a)) {
                                            i19 = 6;
                                            i20 = 4;
                                        } else {
                                            i20 = i30;
                                            i19 = 6;
                                        }
                                        i21 = i29;
                                    } else if (i10 == 2) {
                                        if (!(eVar7 instanceof b.e.a.m.a) && !(eVar8 instanceof b.e.a.m.a)) {
                                            iVar2 = iVar2;
                                            i19 = 6;
                                            i20 = 5;
                                        }
                                        i21 = 5;
                                        z16 = true;
                                        z15 = true;
                                        z17 = false;
                                    } else if (i10 == 1) {
                                        iVar2 = iVar2;
                                        i19 = 6;
                                        i20 = 4;
                                        i21 = 8;
                                        z16 = true;
                                        z15 = true;
                                        z17 = false;
                                    } else if (i10 == 3) {
                                        if (this.F == -1) {
                                            if (z9) {
                                                iVar2 = iVar2;
                                                i19 = z2 ? 5 : 4;
                                            } else {
                                                iVar2 = iVar2;
                                                i19 = 8;
                                            }
                                            i20 = 5;
                                            i21 = 8;
                                        } else if (z6) {
                                            if (i7 == 2 || i7 == 1) {
                                                i27 = 5;
                                                i28 = 4;
                                            } else {
                                                i27 = 8;
                                                i28 = 5;
                                            }
                                            i21 = i27;
                                            i20 = i28;
                                            i19 = 6;
                                            z16 = true;
                                            z15 = true;
                                            z17 = true;
                                            iVar2 = iVar2;
                                        } else {
                                            if (i31 > 0) {
                                                i19 = 6;
                                                i20 = 5;
                                            } else if (i31 != 0 || i17 != 0) {
                                                i19 = 6;
                                                i20 = 4;
                                            } else if (z9) {
                                                iVar2 = iVar2;
                                                i21 = (eVar7 == eVarI || eVar8 == eVarI) ? 5 : 4;
                                                i19 = 6;
                                                i20 = 4;
                                            } else {
                                                i19 = 6;
                                                i20 = 8;
                                            }
                                            i21 = 5;
                                        }
                                        z16 = true;
                                        z15 = true;
                                        z17 = true;
                                    } else {
                                        iVar2 = iVar2;
                                        i19 = 6;
                                        i20 = 4;
                                        i21 = 5;
                                        z16 = false;
                                        z15 = false;
                                        z17 = false;
                                    }
                                    if (z16 || iVarQ5 != iVarQ6 || eVar7 == eVarI) {
                                        z18 = true;
                                    } else {
                                        z16 = false;
                                        z18 = false;
                                    }
                                    if (z15) {
                                        if (z13 && !z7 && !z9 && iVarQ5 == iVar && iVarQ6 == iVar2) {
                                            z19 = false;
                                            i21 = 8;
                                            i26 = 8;
                                            z18 = false;
                                        } else {
                                            i26 = i19;
                                            z19 = z2;
                                        }
                                        iVar3 = iVarQ5;
                                        i22 = 8;
                                        dVar.c(iVarQ3, iVar3, dVar2.e(), f2, iVarQ6, iVarQ4, dVar3.e(), i26);
                                    } else {
                                        iVar3 = iVarQ5;
                                        i22 = 8;
                                        z19 = z2;
                                    }
                                    z20 = z18;
                                    if (this.s0 != i22 && !dVar3.l()) {
                                        return;
                                    }
                                    iVar4 = iVar3;
                                    if (z16) {
                                        if (z19 || iVar4 == iVarQ6 || z13) {
                                            eVar = eVar8;
                                            eVar2 = eVar7;
                                        } else {
                                            eVar2 = eVar7;
                                            if (eVar2 instanceof b.e.a.m.a) {
                                                eVar = eVar8;
                                            } else {
                                                eVar = eVar8;
                                                if (eVar instanceof b.e.a.m.a) {
                                                }
                                                iVar5 = iVarQ3;
                                                dVar.h(iVar5, iVar4, dVar2.e(), i25);
                                                dVar.j(iVarQ4, iVarQ6, -dVar3.e(), i25);
                                                i21 = i25;
                                            }
                                            i25 = 6;
                                            iVar5 = iVarQ3;
                                            dVar.h(iVar5, iVar4, dVar2.e(), i25);
                                            dVar.j(iVarQ4, iVarQ6, -dVar3.e(), i25);
                                            i21 = i25;
                                        }
                                        i25 = i21;
                                        iVar5 = iVarQ3;
                                        dVar.h(iVar5, iVar4, dVar2.e(), i25);
                                        dVar.j(iVarQ4, iVarQ6, -dVar3.e(), i25);
                                        i21 = i25;
                                    } else {
                                        eVar = eVar8;
                                        eVar2 = eVar7;
                                        iVar5 = iVarQ3;
                                    }
                                    if (z19 || !z10 || (eVar2 instanceof b.e.a.m.a) || (eVar instanceof b.e.a.m.a)) {
                                        eVar3 = eVarI;
                                    } else {
                                        eVar3 = eVarI;
                                        if (eVar != eVar3) {
                                            z20 = true;
                                            i23 = 6;
                                            i24 = 6;
                                        }
                                        if (z20) {
                                            if (z17 || (z9 && !z3)) {
                                                iMin2 = i23;
                                            } else {
                                                int i39 = (eVar2 == eVar3 || eVar == eVar3) ? 6 : i23;
                                                if ((eVar2 instanceof g) || (eVar instanceof g)) {
                                                    i39 = 5;
                                                }
                                                if ((eVar2 instanceof b.e.a.m.a) || (eVar instanceof b.e.a.m.a)) {
                                                    i39 = 5;
                                                }
                                                if (z9) {
                                                    i39 = 5;
                                                }
                                                iMin2 = Math.max(i39, i23);
                                            }
                                            if (z19) {
                                                iMin2 = Math.min(i24, iMin2);
                                                if (z6 && !z9 && (eVar2 == eVar3 || eVar == eVar3)) {
                                                    iMin2 = 4;
                                                }
                                            }
                                            dVar.e(iVar5, iVar4, dVar2.e(), iMin2);
                                            dVar.e(iVarQ4, iVarQ6, -dVar3.e(), iMin2);
                                        }
                                        if (z19) {
                                            if (iVar == iVar4) {
                                                iE2 = dVar2.e();
                                            } else {
                                                iE2 = 0;
                                            }
                                            if (iVar4 != iVar) {
                                                i18 = 5;
                                                dVar.h(iVar5, iVar, iE2, 5);
                                            } else {
                                                i18 = 5;
                                            }
                                        } else {
                                            i18 = 5;
                                        }
                                        if (!z19 && z13) {
                                            iVarQ6 = iVarQ6;
                                            if (i4 == 0 && i17 == 0) {
                                                if (z13 && i10 == 3) {
                                                    iE = 0;
                                                    dVar.h(iVarQ4, iVar5, 0, i22);
                                                } else {
                                                    iE = 0;
                                                    dVar.h(iVarQ4, iVar5, 0, i18);
                                                }
                                            }
                                        }
                                        iE = 0;
                                    }
                                    i23 = i20;
                                    i24 = i21;
                                    if (z20) {
                                        if (z17) {
                                            iMin2 = i23;
                                        } else {
                                            iMin2 = i23;
                                        }
                                        if (z19) {
                                            iMin2 = Math.min(i24, iMin2);
                                            if (z6) {
                                                iMin2 = 4;
                                            }
                                        }
                                        dVar.e(iVar5, iVar4, dVar2.e(), iMin2);
                                        dVar.e(iVarQ4, iVarQ6, -dVar3.e(), iMin2);
                                    }
                                    if (z19) {
                                        i18 = 5;
                                    } else {
                                        if (iVar == iVar4) {
                                            iE2 = dVar2.e();
                                        } else {
                                            iE2 = 0;
                                        }
                                        if (iVar4 != iVar) {
                                            i18 = 5;
                                            dVar.h(iVar5, iVar, iE2, 5);
                                        } else {
                                            i18 = 5;
                                        }
                                    }
                                    if (!z19) {
                                    }
                                } else if (iVarQ5.f2742i && iVarQ6.f2742i) {
                                    dVar.c(iVarQ3, iVarQ5, dVar2.e(), f2, iVarQ6, iVarQ4, dVar3.e(), 8);
                                    if (z2 && z4) {
                                        int iE3 = dVar3.f2806f != null ? dVar3.e() : 0;
                                        if (iVarQ6 != iVar2) {
                                            dVar.h(iVar2, iVarQ4, iE3, 5);
                                            return;
                                        }
                                        return;
                                    }
                                    return;
                                }
                                i19 = 6;
                                i20 = 4;
                                i21 = 5;
                                z16 = true;
                                z15 = true;
                                z17 = false;
                                if (z16) {
                                    z18 = true;
                                } else {
                                    z18 = true;
                                }
                                if (z15) {
                                    if (z13) {
                                        i26 = i19;
                                        z19 = z2;
                                    } else {
                                        i26 = i19;
                                        z19 = z2;
                                    }
                                    iVar3 = iVarQ5;
                                    i22 = 8;
                                    dVar.c(iVarQ3, iVar3, dVar2.e(), f2, iVarQ6, iVarQ4, dVar3.e(), i26);
                                } else {
                                    iVar3 = iVarQ5;
                                    i22 = 8;
                                    z19 = z2;
                                }
                                z20 = z18;
                                if (this.s0 != i22) {
                                }
                                iVar4 = iVar3;
                                if (z16) {
                                    if (z19) {
                                        eVar = eVar8;
                                        eVar2 = eVar7;
                                        i25 = i21;
                                    } else {
                                        eVar = eVar8;
                                        eVar2 = eVar7;
                                        i25 = i21;
                                    }
                                    iVar5 = iVarQ3;
                                    dVar.h(iVar5, iVar4, dVar2.e(), i25);
                                    dVar.j(iVarQ4, iVarQ6, -dVar3.e(), i25);
                                    i21 = i25;
                                } else {
                                    eVar = eVar8;
                                    eVar2 = eVar7;
                                    iVar5 = iVarQ3;
                                }
                                if (z19) {
                                    eVar3 = eVarI;
                                    i23 = i20;
                                    i24 = i21;
                                } else {
                                    eVar3 = eVarI;
                                    i23 = i20;
                                    i24 = i21;
                                }
                                if (z20) {
                                    if (z17) {
                                        iMin2 = i23;
                                    } else {
                                        iMin2 = i23;
                                    }
                                    if (z19) {
                                        iMin2 = Math.min(i24, iMin2);
                                        if (z6) {
                                            iMin2 = 4;
                                        }
                                    }
                                    dVar.e(iVar5, iVar4, dVar2.e(), iMin2);
                                    dVar.e(iVarQ4, iVarQ6, -dVar3.e(), iMin2);
                                }
                                if (z19) {
                                    i18 = 5;
                                } else {
                                    if (iVar == iVar4) {
                                        iE2 = dVar2.e();
                                    } else {
                                        iE2 = 0;
                                    }
                                    if (iVar4 != iVar) {
                                        i18 = 5;
                                        dVar.h(iVar5, iVar, iE2, 5);
                                    } else {
                                        i18 = 5;
                                    }
                                }
                                if (!z19) {
                                }
                            } else {
                                i18 = 5;
                            }
                        } else {
                            dVar.e(iVarQ4, iVarQ6, -dVar3.e(), 8);
                            if (!z2) {
                                i18 = 5;
                                iE = 0;
                            } else if (this.k && iVarQ3.f2742i && (eVar4 = this.a0) != null) {
                                f fVar = (f) eVar4;
                                if (z) {
                                    fVar.q1(dVar2);
                                } else {
                                    fVar.v1(dVar2);
                                }
                                i18 = 5;
                                iE = 0;
                            } else {
                                i18 = 5;
                                iE = 0;
                                dVar.h(iVarQ3, iVar, 0, 5);
                            }
                        }
                        z19 = z2;
                    } else {
                        z19 = z2;
                        i18 = (z2 && (dVar2.f2806f.f2804d instanceof b.e.a.m.a)) ? 8 : 5;
                    }
                    iVarQ6 = iVarQ6;
                    iE = 0;
                } else {
                    i18 = 5;
                    iE = 0;
                    z19 = z2;
                }
                if (z19 && z4) {
                    if (dVar3.f2806f != null) {
                        iE = dVar3.e();
                    }
                    if (iVarQ6 != iVar2) {
                        if (!this.k || !iVarQ4.f2742i || (eVar5 = this.a0) == null) {
                            dVar.h(iVar2, iVarQ4, iE, i18);
                            return;
                        }
                        f fVar2 = (f) eVar5;
                        if (z) {
                            fVar2.p1(dVar3);
                            return;
                        } else {
                            fVar2.u1(dVar3);
                            return;
                        }
                    }
                    return;
                }
                return;
            }
            if (z5) {
                dVar.e(iVarQ4, iVarQ3, 0, 3);
                if (i4 > 0) {
                    dVar.h(iVarQ4, iVarQ3, i4, 8);
                }
                if (i5 < Integer.MAX_VALUE) {
                    dVar.j(iVarQ4, iVarQ3, i5, 8);
                }
            } else {
                dVar.e(iVarQ4, iVarQ3, iMin, 8);
            }
            z13 = z12;
            i17 = i8;
            if (z11) {
            }
            if (i32 >= 2) {
            }
        }
        i10 = i33;
        i11 = this.m;
        if (i11 != -1) {
            this.m = -1;
            i3 = i11;
            z12 = false;
        }
        i12 = this.n;
        if (i12 != -1) {
            i12 = i3;
        } else {
            i12 = i3;
        }
        i13 = i12;
        if (this.s0 == 8) {
            iMin = 0;
            z12 = false;
        } else {
            iMin = i13;
        }
        if (!z11) {
            if (zN) {
                if (!zN) {
                }
            } else if (!zN) {
            }
        }
        if (!z12) {
            if (i32 == 2) {
            }
            if (i8 == -2) {
                i14 = iMin;
            } else {
                i14 = i8;
            }
            if (i31 == -2) {
                i15 = iMin;
            } else {
                i15 = i31;
            }
            if (iMin > 0) {
                iMin = 0;
            }
            if (i14 > 0) {
                dVar.h(iVarQ4, iVarQ3, i14, 8);
                iMin = Math.max(iMin, i14);
            }
            if (i15 > 0) {
                if (z2) {
                    z14 = true;
                } else {
                    z14 = true;
                }
                if (z14) {
                    i16 = 8;
                    dVar.j(iVarQ4, iVarQ3, i15, 8);
                } else {
                    i16 = 8;
                }
                iMin = Math.min(iMin, i15);
            } else {
                i16 = 8;
            }
            if (i10 == 1) {
                if (z2) {
                    dVar.e(iVarQ4, iVarQ3, iMin, i16);
                } else if (z8) {
                    dVar.e(iVarQ4, iVarQ3, iMin, 5);
                    dVar.j(iVarQ4, iVarQ3, iMin, i16);
                } else {
                    dVar.e(iVarQ4, iVarQ3, iMin, 5);
                    dVar.j(iVarQ4, iVarQ3, iMin, i16);
                }
                i31 = i15;
                i32 = i32 == true ? 1 : 0;
                iVarQ4 = iVarQ4;
                z13 = z12;
                iVarQ6 = iVarQ6;
                z4 = z4;
                i17 = i14;
                iVarQ5 = iVarQ5;
            } else if (i10 == 2) {
                bVarJ = dVar2.j();
                bVar2 = d.b.TOP;
                if (bVarJ != bVar2) {
                    iVarQ = dVar.q(this.a0.m(bVar2));
                    iVarQ2 = dVar.q(this.a0.m(d.b.BOTTOM));
                } else {
                    iVarQ = dVar.q(this.a0.m(bVar2));
                    iVarQ2 = dVar.q(this.a0.m(d.b.BOTTOM));
                }
                b.e.a.i iVar7 = iVarQ;
                b.e.a.b bVarR2 = dVar.r();
                int i310 = i15;
                i32 = i32 == true ? 1 : 0;
                iVarQ6 = iVarQ6;
                int i311 = i14;
                iVarQ5 = iVarQ5;
                iVarQ4 = iVarQ4;
                dVar.d(bVarR2.k(iVarQ4, iVarQ3, iVarQ2, iVar7, f3));
                if (z2) {
                    z12 = false;
                }
                i31 = i310;
                i17 = i311;
                z13 = z12;
                z4 = z4;
            } else {
                int i312 = i15;
                int i313 = i14;
                i32 = i32 == true ? 1 : 0;
                iVarQ5 = iVarQ5;
                iVarQ4 = iVarQ4;
                iVarQ6 = iVarQ6;
                i31 = i312;
                i17 = i313;
                z13 = z12;
                z4 = true;
            }
            if (z11) {
            }
            if (i32 >= 2) {
            }
        }
        if (z5) {
            dVar.e(iVarQ4, iVarQ3, 0, 3);
            if (i4 > 0) {
                dVar.h(iVarQ4, iVarQ3, i4, 8);
            }
            if (i5 < Integer.MAX_VALUE) {
                dVar.j(iVarQ4, iVarQ3, i5, 8);
            }
        } else {
            dVar.e(iVarQ4, iVarQ3, iMin, 8);
        }
        z13 = z12;
        i17 = i8;
        if (z11) {
        }
        if (i32 >= 2) {
        }
    }

    public int A() {
        return this.M;
    }

    public void A0(int i2, int i3, int i4, int i5) {
        int i6;
        int i7;
        int i8 = i4 - i2;
        int i9 = i5 - i3;
        this.f0 = i2;
        this.g0 = i3;
        if (this.s0 == 8) {
            this.b0 = 0;
            this.c0 = 0;
            return;
        }
        b[] bVarArr = this.Z;
        b bVar = bVarArr[0];
        b bVar2 = b.FIXED;
        if (bVar == bVar2 && i8 < (i7 = this.b0)) {
            i8 = i7;
        }
        if (bVarArr[1] == bVar2 && i9 < (i6 = this.c0)) {
            i9 = i6;
        }
        this.b0 = i8;
        this.c0 = i9;
        int i10 = this.n0;
        if (i9 < i10) {
            this.c0 = i10;
        }
        int i11 = this.m0;
        if (i8 < i11) {
            this.b0 = i11;
        }
        int i12 = this.A;
        if (i12 > 0 && bVarArr[0] == b.MATCH_CONSTRAINT) {
            this.b0 = Math.min(this.b0, i12);
        }
        int i13 = this.D;
        if (i13 > 0 && this.Z[1] == b.MATCH_CONSTRAINT) {
            this.c0 = Math.min(this.c0, i13);
        }
        int i14 = this.b0;
        if (i8 != i14) {
            this.m = i14;
        }
        int i15 = this.c0;
        if (i9 != i15) {
            this.n = i15;
        }
    }

    public int B() {
        return this.N;
    }

    public void B0(boolean z) {
        this.J = z;
    }

    public int C(int i2) {
        if (i2 == 0) {
            return R();
        }
        if (i2 == 1) {
            return v();
        }
        return 0;
    }

    public void C0(int i2) {
        this.c0 = i2;
        int i3 = this.n0;
        if (i2 < i3) {
            this.c0 = i3;
        }
    }

    public int D() {
        return this.H[1];
    }

    public void D0(float f2) {
        this.o0 = f2;
    }

    public int E() {
        return this.H[0];
    }

    public void E0(int i2) {
        this.y0 = i2;
    }

    public int F() {
        return this.n0;
    }

    public void F0(int i2, int i3) {
        this.f0 = i2;
        int i4 = i3 - i2;
        this.b0 = i4;
        int i5 = this.m0;
        if (i4 < i5) {
            this.b0 = i5;
        }
    }

    public int G() {
        return this.m0;
    }

    public void G0(b bVar) {
        this.Z[0] = bVar;
    }

    public e H(int i2) {
        d dVar;
        d dVar2;
        if (i2 != 0) {
            if (i2 == 1 && (dVar2 = (dVar = this.R).f2806f) != null && dVar2.f2806f == dVar) {
                return dVar2.f2804d;
            }
            return null;
        }
        d dVar3 = this.Q;
        d dVar4 = dVar3.f2806f;
        if (dVar4 == null || dVar4.f2806f != dVar3) {
            return null;
        }
        return dVar4.f2804d;
    }

    public void H0(int i2, int i3, int i4, float f2) {
        this.w = i2;
        this.z = i3;
        if (i4 == Integer.MAX_VALUE) {
            i4 = 0;
        }
        this.A = i4;
        this.B = f2;
        if (f2 <= 0.0f || f2 >= 1.0f || i2 != 0) {
            return;
        }
        this.w = 2;
    }

    public e I() {
        return this.a0;
    }

    public void I0(float f2) {
        this.C0[0] = f2;
    }

    public e J(int i2) {
        d dVar;
        d dVar2;
        if (i2 != 0) {
            if (i2 == 1 && (dVar2 = (dVar = this.P).f2806f) != null && dVar2.f2806f == dVar) {
                return dVar2.f2804d;
            }
            return null;
        }
        d dVar3 = this.O;
        d dVar4 = dVar3.f2806f;
        if (dVar4 == null || dVar4.f2806f != dVar3) {
            return null;
        }
        return dVar4.f2804d;
    }

    protected void J0(int i2, boolean z) {
        this.Y[i2] = z;
    }

    public int K() {
        return S() + this.b0;
    }

    public void K0(boolean z) {
        this.K = z;
    }

    public p L(int i2) {
        if (i2 == 0) {
            return this.f2824f;
        }
        if (i2 == 1) {
            return this.f2825g;
        }
        return null;
    }

    public void L0(boolean z) {
        this.L = z;
    }

    public float M() {
        return this.p0;
    }

    public void M0(int i2, int i3) {
        this.M = i2;
        this.N = i3;
        P0(false);
    }

    public int N() {
        return this.z0;
    }

    public void N0(int i2) {
        this.H[1] = i2;
    }

    public b O() {
        return this.Z[1];
    }

    public void O0(int i2) {
        this.H[0] = i2;
    }

    public int P() {
        int i2 = this.O != null ? 0 + this.P.f2807g : 0;
        return this.Q != null ? i2 + this.R.f2807g : i2;
    }

    public void P0(boolean z) {
        this.j = z;
    }

    public int Q() {
        return this.s0;
    }

    public void Q0(int i2) {
        if (i2 < 0) {
            this.n0 = 0;
        } else {
            this.n0 = i2;
        }
    }

    public int R() {
        if (this.s0 == 8) {
            return 0;
        }
        return this.b0;
    }

    public void R0(int i2) {
        if (i2 < 0) {
            this.m0 = 0;
        } else {
            this.m0 = i2;
        }
    }

    public int S() {
        e eVar = this.a0;
        return (eVar == null || !(eVar instanceof f)) ? this.f0 : ((f) eVar).R0 + this.f0;
    }

    public void S0(int i2, int i3) {
        this.f0 = i2;
        this.g0 = i3;
    }

    public int T() {
        e eVar = this.a0;
        return (eVar == null || !(eVar instanceof f)) ? this.g0 : ((f) eVar).S0 + this.g0;
    }

    public void T0(e eVar) {
        this.a0 = eVar;
    }

    public boolean U() {
        return this.J;
    }

    public void U0(float f2) {
        this.p0 = f2;
    }

    public boolean V(int i2) {
        if (i2 == 0) {
            return (this.O.f2806f != null ? 1 : 0) + (this.Q.f2806f != null ? 1 : 0) < 2;
        }
        return ((this.P.f2806f != null ? 1 : 0) + (this.R.f2806f != null ? 1 : 0)) + (this.S.f2806f != null ? 1 : 0) < 2;
    }

    public void V0(int i2) {
        this.z0 = i2;
    }

    public boolean W() {
        int size = this.X.size();
        for (int i2 = 0; i2 < size; i2++) {
            if (this.X.get(i2).l()) {
                return true;
            }
        }
        return false;
    }

    public void W0(int i2, int i3) {
        this.g0 = i2;
        int i4 = i3 - i2;
        this.c0 = i4;
        int i5 = this.n0;
        if (i4 < i5) {
            this.c0 = i5;
        }
    }

    public boolean X() {
        return (this.m == -1 && this.n == -1) ? false : true;
    }

    public void X0(b bVar) {
        this.Z[1] = bVar;
    }

    public boolean Y(int i2, int i3) {
        d dVar;
        d dVar2;
        if (i2 == 0) {
            d dVar3 = this.O.f2806f;
            return dVar3 != null && dVar3.m() && (dVar2 = this.Q.f2806f) != null && dVar2.m() && (this.Q.f2806f.d() - this.Q.e()) - (this.O.f2806f.d() + this.O.e()) >= i3;
        }
        d dVar4 = this.P.f2806f;
        return dVar4 != null && dVar4.m() && (dVar = this.R.f2806f) != null && dVar.m() && (this.R.f2806f.d() - this.R.e()) - (this.P.f2806f.d() + this.P.e()) >= i3;
        return false;
    }

    public void Y0(int i2, int i3, int i4, float f2) {
        this.x = i2;
        this.C = i3;
        if (i4 == Integer.MAX_VALUE) {
            i4 = 0;
        }
        this.D = i4;
        this.E = f2;
        if (f2 <= 0.0f || f2 >= 1.0f || i2 != 0) {
            return;
        }
        this.x = 2;
    }

    public void Z(d.b bVar, e eVar, d.b bVar2, int i2, int i3) {
        m(bVar).a(eVar.m(bVar2), i2, i3, true);
    }

    public void Z0(float f2) {
        this.C0[1] = f2;
    }

    public void a1(int i2) {
        this.s0 = i2;
    }

    public boolean b0() {
        return this.r;
    }

    public void b1(int i2) {
        this.b0 = i2;
        int i3 = this.m0;
        if (i2 < i3) {
            this.b0 = i3;
        }
    }

    public boolean c0(int i2) {
        return this.Y[i2];
    }

    public void c1(int i2) {
        if (i2 < 0 || i2 > 3) {
            return;
        }
        this.v = i2;
    }

    public boolean d0() {
        d dVar = this.O;
        d dVar2 = dVar.f2806f;
        if (dVar2 != null && dVar2.f2806f == dVar) {
            return true;
        }
        d dVar3 = this.Q;
        d dVar4 = dVar3.f2806f;
        return dVar4 != null && dVar4.f2806f == dVar3;
    }

    public void d1(int i2) {
        this.f0 = i2;
    }

    public void e(f fVar, b.e.a.d dVar, HashSet<e> hashSet, int i2, boolean z) {
        if (z) {
            if (!hashSet.contains(this)) {
                return;
            }
            j.a(fVar, dVar, this);
            hashSet.remove(this);
            g(dVar, fVar.J1(64));
        }
        if (i2 == 0) {
            HashSet<d> hashSetC = this.O.c();
            if (hashSetC != null) {
                Iterator<d> it = hashSetC.iterator();
                while (it.hasNext()) {
                    it.next().f2804d.e(fVar, dVar, hashSet, i2, true);
                }
            }
            HashSet<d> hashSetC2 = this.Q.c();
            if (hashSetC2 != null) {
                Iterator<d> it2 = hashSetC2.iterator();
                while (it2.hasNext()) {
                    it2.next().f2804d.e(fVar, dVar, hashSet, i2, true);
                }
                return;
            }
            return;
        }
        HashSet<d> hashSetC3 = this.P.c();
        if (hashSetC3 != null) {
            Iterator<d> it3 = hashSetC3.iterator();
            while (it3.hasNext()) {
                it3.next().f2804d.e(fVar, dVar, hashSet, i2, true);
            }
        }
        HashSet<d> hashSetC4 = this.R.c();
        if (hashSetC4 != null) {
            Iterator<d> it4 = hashSetC4.iterator();
            while (it4.hasNext()) {
                it4.next().f2804d.e(fVar, dVar, hashSet, i2, true);
            }
        }
        HashSet<d> hashSetC5 = this.S.c();
        if (hashSetC5 != null) {
            Iterator<d> it5 = hashSetC5.iterator();
            while (it5.hasNext()) {
                it5.next().f2804d.e(fVar, dVar, hashSet, i2, true);
            }
        }
    }

    public boolean e0() {
        return this.K;
    }

    public void e1(int i2) {
        this.g0 = i2;
    }

    boolean f() {
        return (this instanceof k) || (this instanceof g);
    }

    public boolean f0() {
        d dVar = this.P;
        d dVar2 = dVar.f2806f;
        if (dVar2 != null && dVar2.f2806f == dVar) {
            return true;
        }
        d dVar3 = this.R;
        d dVar4 = dVar3.f2806f;
        return dVar4 != null && dVar4.f2806f == dVar3;
    }

    public void f1(boolean z, boolean z2, boolean z3, boolean z4) {
        if (this.F == -1) {
            if (z3 && !z4) {
                this.F = 0;
            } else if (!z3 && z4) {
                this.F = 1;
                if (this.e0 == -1) {
                    this.G = 1.0f / this.G;
                }
            }
        }
        if (this.F == 0 && (!this.P.n() || !this.R.n())) {
            this.F = 1;
        } else if (this.F == 1 && (!this.O.n() || !this.Q.n())) {
            this.F = 0;
        }
        if (this.F == -1 && (!this.P.n() || !this.R.n() || !this.O.n() || !this.Q.n())) {
            if (this.P.n() && this.R.n()) {
                this.F = 0;
            } else if (this.O.n() && this.Q.n()) {
                this.G = 1.0f / this.G;
                this.F = 1;
            }
        }
        if (this.F == -1) {
            int i2 = this.z;
            if (i2 > 0 && this.C == 0) {
                this.F = 0;
            } else {
                if (i2 != 0 || this.C <= 0) {
                    return;
                }
                this.G = 1.0f / this.G;
                this.F = 1;
            }
        }
    }

    /* JADX WARN: Code duplicated, block: B:190:0x02dd  */
    /* JADX WARN: Code duplicated, block: B:194:0x02e7  */
    /* JADX WARN: Code duplicated, block: B:197:0x02ec  */
    /* JADX WARN: Code duplicated, block: B:201:0x02f6  */
    /* JADX WARN: Code duplicated, block: B:204:0x0301  */
    /* JADX WARN: Code duplicated, block: B:207:0x0307  */
    /* JADX WARN: Code duplicated, block: B:209:0x030a  */
    /* JADX WARN: Code duplicated, block: B:210:0x030d  */
    /* JADX WARN: Code duplicated, block: B:213:0x0324  */
    /* JADX WARN: Code duplicated, block: B:21:0x0054  */
    /* JADX WARN: Code duplicated, block: B:234:0x038b  */
    /* JADX WARN: Code duplicated, block: B:236:0x0397  */
    /* JADX WARN: Code duplicated, block: B:237:0x039f  */
    /* JADX WARN: Code duplicated, block: B:240:0x03a5  */
    /* JADX WARN: Code duplicated, block: B:241:0x03ae  */
    /* JADX WARN: Code duplicated, block: B:244:0x03d2  */
    /* JADX WARN: Code duplicated, block: B:245:0x03d5  */
    /* JADX WARN: Code duplicated, block: B:247:0x0434  */
    /* JADX WARN: Code duplicated, block: B:249:0x044a  */
    /* JADX WARN: Code duplicated, block: B:251:0x0450  */
    /* JADX WARN: Code duplicated, block: B:253:0x0456  */
    /* JADX WARN: Code duplicated, block: B:266:0x04ae  */
    /* JADX WARN: Code duplicated, block: B:270:0x04c2  */
    /* JADX WARN: Code duplicated, block: B:271:0x04c4  */
    /* JADX WARN: Code duplicated, block: B:273:0x04c7  */
    /* JADX WARN: Code duplicated, block: B:311:0x05a5  */
    /* JADX WARN: Code duplicated, block: B:313:0x05ab  */
    /* JADX WARN: Code duplicated, block: B:315:0x05b4  */
    /* JADX WARN: Code duplicated, block: B:316:0x05c4  */
    /* JADX WARN: Code duplicated, block: B:317:0x05d6  */
    /* JADX WARN: Code duplicated, block: B:320:0x05e0  */
    public void g(b.e.a.d dVar, boolean z) {
        boolean z2;
        boolean z3;
        e eVar;
        e eVar2;
        boolean z4;
        boolean z5;
        b.e.a.i iVar;
        char c2;
        int i2;
        int i3;
        int i4;
        boolean z6;
        int i5;
        boolean z7;
        b bVar;
        b bVar2;
        boolean z8;
        int i6;
        b.e.a.i iVar2;
        b.e.a.i iVar3;
        int i7;
        int i8;
        char c3;
        e eVar3;
        boolean z9;
        boolean z10;
        e eVar4;
        boolean z11;
        n nVar;
        b.e.a.m.m.f fVar;
        e eVar5;
        b.e.a.i iVarQ;
        e eVar6;
        b.e.a.i iVarQ2;
        b[] bVarArr;
        boolean z12;
        b.e.a.m.m.l lVar;
        int i9;
        int i10;
        boolean zD0;
        boolean zF0;
        b.e.a.m.m.l lVar2;
        n nVar2;
        b.e.a.i iVarQ3 = dVar.q(this.O);
        b.e.a.i iVarQ4 = dVar.q(this.Q);
        b.e.a.i iVarQ5 = dVar.q(this.P);
        b.e.a.i iVarQ6 = dVar.q(this.R);
        b.e.a.i iVarQ7 = dVar.q(this.S);
        e eVar7 = this.a0;
        if (eVar7 == null) {
            z2 = false;
            z3 = false;
        } else {
            boolean z13 = eVar7 != null && eVar7.Z[0] == b.WRAP_CONTENT;
            boolean z14 = eVar7 != null && eVar7.Z[1] == b.WRAP_CONTENT;
            int i11 = this.v;
            if (i11 == 1) {
                z2 = z13;
                z3 = false;
            } else if (i11 == 2) {
                z3 = z14;
                z2 = false;
            } else if (i11 != 3) {
                z3 = z14;
                z2 = z13;
            } else {
                z2 = false;
                z3 = false;
            }
        }
        if (this.s0 == 8 && !W()) {
            boolean[] zArr = this.Y;
            if (!zArr[0] && !zArr[1]) {
                return;
            }
        }
        boolean z15 = this.p;
        if (z15 || this.q) {
            if (z15) {
                dVar.f(iVarQ3, this.f0);
                dVar.f(iVarQ4, this.f0 + this.b0);
                if (z2 && (eVar2 = this.a0) != null) {
                    if (this.l) {
                        f fVar2 = (f) eVar2;
                        fVar2.q1(this.O);
                        fVar2.p1(this.Q);
                    } else {
                        dVar.h(dVar.q(eVar2.Q), iVarQ4, 0, 5);
                    }
                }
            }
            if (this.q) {
                dVar.f(iVarQ5, this.g0);
                dVar.f(iVarQ6, this.g0 + this.c0);
                if (this.S.l()) {
                    dVar.f(iVarQ7, this.g0 + this.l0);
                }
                if (z3 && (eVar = this.a0) != null) {
                    if (this.l) {
                        f fVar3 = (f) eVar;
                        fVar3.v1(this.P);
                        fVar3.u1(this.R);
                    } else {
                        dVar.h(dVar.q(eVar.R), iVarQ6, 0, 5);
                    }
                }
            }
            if (this.p && this.q) {
                this.p = false;
                this.q = false;
                return;
            }
        }
        b.e.a.e eVar8 = b.e.a.d.f2722g;
        if (eVar8 != null) {
            throw null;
        }
        if (z && (lVar2 = this.f2824f) != null && (nVar2 = this.f2825g) != null) {
            b.e.a.m.m.f fVar4 = lVar2.f2910h;
            if (fVar4.j && lVar2.f2911i.j && nVar2.f2910h.j && nVar2.f2911i.j) {
                if (eVar8 != null) {
                    throw null;
                }
                dVar.f(iVarQ3, fVar4.f2864g);
                dVar.f(iVarQ4, this.f2824f.f2911i.f2864g);
                dVar.f(iVarQ5, this.f2825g.f2910h.f2864g);
                dVar.f(iVarQ6, this.f2825g.f2911i.f2864g);
                dVar.f(iVarQ7, this.f2825g.k.f2864g);
                if (this.a0 != null) {
                    if (z2 && this.f2826h[0] && !d0()) {
                        dVar.h(dVar.q(this.a0.Q), iVarQ4, 0, 8);
                    }
                    if (z3 && this.f2826h[1] && !f0()) {
                        dVar.h(dVar.q(this.a0.R), iVarQ6, 0, 8);
                    }
                }
                this.p = false;
                this.q = false;
                return;
            }
        }
        if (eVar8 != null) {
            throw null;
        }
        if (this.a0 != null) {
            if (a0(0)) {
                ((f) this.a0).m1(this, 0);
                zD0 = true;
            } else {
                zD0 = d0();
            }
            if (a0(1)) {
                ((f) this.a0).m1(this, 1);
                zF0 = true;
            } else {
                zF0 = f0();
            }
            if (!zD0 && z2 && this.s0 != 8 && this.O.f2806f == null && this.Q.f2806f == null) {
                dVar.h(dVar.q(this.a0.Q), iVarQ4, 0, 1);
            }
            if (!zF0 && z3 && this.s0 != 8 && this.P.f2806f == null && this.R.f2806f == null && this.S == null) {
                dVar.h(dVar.q(this.a0.R), iVarQ6, 0, 1);
            }
            z5 = zD0;
            z4 = zF0;
        } else {
            z4 = false;
            z5 = false;
        }
        int i12 = this.b0;
        int i13 = this.m0;
        if (i12 >= i13) {
            i13 = i12;
        }
        int i14 = this.c0;
        int i15 = this.n0;
        if (i14 >= i15) {
            i15 = i14;
        }
        b[] bVarArr2 = this.Z;
        b bVar3 = bVarArr2[0];
        b bVar4 = b.MATCH_CONSTRAINT;
        int i16 = i13;
        boolean z16 = bVar3 != bVar4;
        int i17 = i15;
        boolean z17 = bVarArr2[1] != bVar4;
        int i18 = this.e0;
        this.F = i18;
        b.e.a.i iVar4 = iVarQ7;
        float f2 = this.d0;
        this.G = f2;
        b.e.a.i iVar5 = iVarQ6;
        int i19 = this.w;
        b.e.a.i iVar6 = iVarQ5;
        int i20 = this.x;
        if (f2 > 0.0f) {
            iVar = iVarQ3;
            if (this.s0 != 8) {
                if (bVarArr2[0] == bVar4 && i19 == 0) {
                    i19 = 3;
                }
                if (bVarArr2[1] == bVar4 && i20 == 0) {
                    i20 = 3;
                }
                if (bVarArr2[0] == bVar4 && bVarArr2[1] == bVar4) {
                    i10 = 3;
                    if (i19 == 3 && i20 == 3) {
                        f1(z2, z3, z16, z17);
                    }
                    c2 = 0;
                    i2 = i19;
                    i3 = i16;
                    i4 = i17;
                    z6 = true;
                } else {
                    i10 = 3;
                }
                if (bVarArr2[0] == bVar4 && i19 == i10) {
                    this.F = 0;
                    i3 = (int) (f2 * i14);
                    if (bVarArr2[1] != bVar4) {
                        i20 = i20;
                        i4 = i17;
                        c2 = 0;
                        z6 = false;
                        i2 = 4;
                    } else {
                        i2 = i19;
                        i4 = i17;
                        c2 = 0;
                        z6 = true;
                    }
                } else {
                    if (bVarArr2[1] == bVar4 && i20 == 3) {
                        this.F = 1;
                        if (i18 == -1) {
                            this.G = 1.0f / f2;
                        }
                        int i21 = (int) (this.G * i12);
                        c2 = 0;
                        i4 = i21;
                        i2 = i19;
                        if (bVarArr2[0] != bVar4) {
                            i3 = i16;
                            z6 = false;
                            i20 = 4;
                        } else {
                            i3 = i16;
                        }
                    } else {
                        c2 = 0;
                        i2 = i19;
                        i3 = i16;
                        i4 = i17;
                    }
                    z6 = true;
                }
            }
            int[] iArr = this.y;
            iArr[c2] = i2;
            iArr[1] = i20;
            this.f2827i = z6;
            if (z6) {
                int i22 = this.F;
                i5 = -1;
                boolean z18 = i22 != 0 || i22 == -1;
                if (z6 || !((i9 = this.F) == 1 || i9 == i5)) {
                    z7 = false;
                } else {
                    z7 = true;
                }
                bVar = this.Z[0];
                bVar2 = b.WRAP_CONTENT;
                if (bVar == bVar2 || !(this instanceof f)) {
                    z8 = false;
                } else {
                    z8 = true;
                }
                if (z8) {
                    i6 = 0;
                } else {
                    i6 = i3;
                }
                boolean z19 = !this.V.n();
                boolean[] zArr2 = this.Y;
                boolean z20 = zArr2[0];
                boolean z21 = zArr2[1];
                if (this.t != 2 || this.p) {
                    iVar2 = iVarQ4;
                    iVar3 = iVar;
                } else if (!z || (lVar = this.f2824f) == null) {
                    b.e.a.i iVar7 = iVar;
                    eVar5 = this.a0;
                    if (eVar5 != null) {
                        iVarQ = dVar.q(eVar5.Q);
                    } else {
                        iVarQ = null;
                    }
                    eVar6 = this.a0;
                    if (eVar6 != null) {
                        iVarQ2 = dVar.q(eVar6.O);
                    } else {
                        iVarQ2 = null;
                    }
                    boolean z22 = this.f2826h[0];
                    bVarArr = this.Z;
                    b bVar5 = bVarArr[0];
                    d dVar2 = this.O;
                    d dVar3 = this.Q;
                    int i23 = this.f0;
                    int i24 = this.m0;
                    int i25 = this.H[0];
                    float f3 = this.o0;
                    if (bVarArr[1] == bVar4) {
                        z12 = true;
                    } else {
                        z12 = false;
                    }
                    iVar2 = iVarQ4;
                    iVar3 = iVar7;
                    i(dVar, true, z2, z3, z22, iVarQ2, iVarQ, bVar5, z8, dVar2, dVar3, i23, i6, i24, i25, f3, z18, z12, z5, z4, z20, i2, i20, this.z, this.A, this.B, z19);
                } else {
                    b.e.a.m.m.f fVar5 = lVar.f2910h;
                    if (!fVar5.j || !lVar.f2911i.j) {
                        b.e.a.i iVar8 = iVar;
                        eVar5 = this.a0;
                        if (eVar5 != null) {
                            iVarQ = dVar.q(eVar5.Q);
                        } else {
                            iVarQ = null;
                        }
                        eVar6 = this.a0;
                        if (eVar6 != null) {
                            iVarQ2 = dVar.q(eVar6.O);
                        } else {
                            iVarQ2 = null;
                        }
                        boolean z23 = this.f2826h[0];
                        bVarArr = this.Z;
                        b bVar6 = bVarArr[0];
                        d dVar4 = this.O;
                        d dVar5 = this.Q;
                        int i26 = this.f0;
                        int i27 = this.m0;
                        int i28 = this.H[0];
                        float f4 = this.o0;
                        if (bVarArr[1] == bVar4) {
                            z12 = true;
                        } else {
                            z12 = false;
                        }
                        iVar2 = iVarQ4;
                        iVar3 = iVar8;
                        i(dVar, true, z2, z3, z23, iVarQ2, iVarQ, bVar6, z8, dVar4, dVar5, i26, i6, i27, i28, f4, z18, z12, z5, z4, z20, i2, i20, this.z, this.A, this.B, z19);
                    } else if (z) {
                        b.e.a.i iVar9 = iVar;
                        dVar.f(iVar9, fVar5.f2864g);
                        dVar.f(iVarQ4, this.f2824f.f2911i.f2864g);
                        if (this.a0 != null && z2 && this.f2826h[0] && !d0()) {
                            dVar.h(dVar.q(this.a0.Q), iVarQ4, 0, 8);
                        }
                        iVar2 = iVarQ4;
                        iVar3 = iVar9;
                    } else {
                        iVar2 = iVarQ4;
                        iVar3 = iVar;
                    }
                }
                if (z) {
                    eVar3 = this;
                    nVar = eVar3.f2825g;
                    if (nVar != null) {
                        fVar = nVar.f2910h;
                        if (!fVar.j && nVar.f2911i.j) {
                            dVar = dVar;
                            iVar6 = iVar6;
                            dVar.f(iVar6, fVar.f2864g);
                            iVar5 = iVar5;
                            dVar.f(iVar5, eVar3.f2825g.f2911i.f2864g);
                            iVar4 = iVar4;
                            dVar.f(iVar4, eVar3.f2825g.k.f2864g);
                            e eVar9 = eVar3.a0;
                            if (eVar9 == null || z4 || !z3) {
                                i7 = 8;
                                i8 = 0;
                                c3 = 1;
                            } else {
                                c3 = 1;
                                if (eVar3.f2826h[1]) {
                                    i7 = 8;
                                    i8 = 0;
                                    dVar.h(dVar.q(eVar9.R), iVar5, 0, 8);
                                } else {
                                    i7 = 8;
                                    i8 = 0;
                                }
                            }
                            z9 = false;
                        }
                        if (eVar3.u == 2) {
                            z10 = false;
                        } else {
                            z10 = z9;
                        }
                        if (!z10 && !eVar3.q) {
                            boolean z24 = eVar3.Z[c3] == bVar2 && (eVar3 instanceof f);
                            if (z24) {
                                i4 = 0;
                            }
                            e eVar10 = eVar3.a0;
                            b.e.a.i iVarQ8 = eVar10 != null ? dVar.q(eVar10.R) : null;
                            e eVar11 = eVar3.a0;
                            b.e.a.i iVarQ9 = eVar11 != null ? dVar.q(eVar11.P) : null;
                            if (eVar3.l0 > 0 || eVar3.s0 == i7) {
                                d dVar6 = eVar3.S;
                                if (dVar6.f2806f != null) {
                                    dVar.e(iVar4, iVar6, n(), i7);
                                    dVar.e(iVar4, dVar.q(eVar3.S.f2806f), eVar3.S.e(), i7);
                                    if (z3 != 0) {
                                        dVar.h(iVarQ8, dVar.q(eVar3.R), i8, 5);
                                    }
                                    z11 = false;
                                } else {
                                    if (eVar3.s0 == i7) {
                                        dVar.e(iVar4, iVar6, dVar6.e(), i7);
                                    } else {
                                        dVar.e(iVar4, iVar6, n(), i7);
                                    }
                                    z11 = z19;
                                }
                            } else {
                                z11 = z19;
                            }
                            boolean z25 = eVar3.f2826h[c3];
                            b[] bVarArr3 = eVar3.Z;
                            i(dVar, false, z3, z2, z25, iVarQ9, iVarQ8, bVarArr3[c3], z24, eVar3.P, eVar3.R, eVar3.g0, i4, eVar3.n0, eVar3.H[c3], eVar3.p0, z7, bVarArr3[0] == bVar4, z4, z5, z21, i20, i2, eVar3.C, eVar3.D, eVar3.E, z11);
                        }
                        if (z6) {
                            eVar4 = this;
                            if (eVar4.F == 1) {
                                dVar.k(iVar5, iVar6, iVar2, iVar3, eVar4.G, 8);
                            } else {
                                dVar.k(iVar2, iVar3, iVar5, iVar6, eVar4.G, 8);
                            }
                        } else {
                            eVar4 = this;
                        }
                        if (eVar4.V.n()) {
                            dVar.b(eVar4, eVar4.V.i().g(), (float) Math.toRadians(eVar4.I + 90.0f), eVar4.V.e());
                        }
                        eVar4.p = false;
                        eVar4.q = false;
                    }
                    i7 = 8;
                    i8 = 0;
                    c3 = 1;
                } else {
                    i7 = 8;
                    i8 = 0;
                    c3 = 1;
                    eVar3 = this;
                }
                z9 = true;
                if (eVar3.u == 2) {
                    z10 = false;
                } else {
                    z10 = z9;
                }
                if (!z10) {
                }
                if (z6) {
                    eVar4 = this;
                    if (eVar4.F == 1) {
                        dVar.k(iVar5, iVar6, iVar2, iVar3, eVar4.G, 8);
                    } else {
                        dVar.k(iVar2, iVar3, iVar5, iVar6, eVar4.G, 8);
                    }
                } else {
                    eVar4 = this;
                }
                if (eVar4.V.n()) {
                    dVar.b(eVar4, eVar4.V.i().g(), (float) Math.toRadians(eVar4.I + 90.0f), eVar4.V.e());
                }
                eVar4.p = false;
                eVar4.q = false;
            }
            i5 = -1;
            if (z6) {
                z7 = false;
            } else {
                z7 = false;
            }
            bVar = this.Z[0];
            bVar2 = b.WRAP_CONTENT;
            if (bVar == bVar2) {
                z8 = false;
            } else {
                z8 = false;
            }
            if (z8) {
                i6 = 0;
            } else {
                i6 = i3;
            }
            boolean z110 = !this.V.n();
            boolean[] zArr3 = this.Y;
            boolean z26 = zArr3[0];
            boolean z27 = zArr3[1];
            if (this.t != 2) {
                iVar2 = iVarQ4;
                iVar3 = iVar;
            } else {
                iVar2 = iVarQ4;
                iVar3 = iVar;
            }
            if (z) {
                eVar3 = this;
                nVar = eVar3.f2825g;
                if (nVar != null) {
                    fVar = nVar.f2910h;
                    if (!fVar.j) {
                    }
                }
                i7 = 8;
                i8 = 0;
                c3 = 1;
            } else {
                i7 = 8;
                i8 = 0;
                c3 = 1;
                eVar3 = this;
            }
            z9 = true;
            if (eVar3.u == 2) {
                z10 = false;
            } else {
                z10 = z9;
            }
            if (!z10) {
            }
            if (z6) {
                eVar4 = this;
                if (eVar4.F == 1) {
                    dVar.k(iVar5, iVar6, iVar2, iVar3, eVar4.G, 8);
                } else {
                    dVar.k(iVar2, iVar3, iVar5, iVar6, eVar4.G, 8);
                }
            } else {
                eVar4 = this;
            }
            if (eVar4.V.n()) {
                dVar.b(eVar4, eVar4.V.i().g(), (float) Math.toRadians(eVar4.I + 90.0f), eVar4.V.e());
            }
            eVar4.p = false;
            eVar4.q = false;
        }
        iVar = iVarQ3;
        c2 = 0;
        i2 = i19;
        i20 = i20;
        i3 = i16;
        i4 = i17;
        z6 = false;
        int[] iArr2 = this.y;
        iArr2[c2] = i2;
        iArr2[1] = i20;
        this.f2827i = z6;
        if (z6) {
            int i29 = this.F;
            i5 = -1;
            if (i29 != 0) {
            }
            if (z6) {
                z7 = false;
            } else {
                z7 = false;
            }
            bVar = this.Z[0];
            bVar2 = b.WRAP_CONTENT;
            if (bVar == bVar2) {
                z8 = false;
            } else {
                z8 = false;
            }
            if (z8) {
                i6 = 0;
            } else {
                i6 = i3;
            }
            boolean z111 = !this.V.n();
            boolean[] zArr4 = this.Y;
            boolean z28 = zArr4[0];
            boolean z29 = zArr4[1];
            if (this.t != 2) {
                iVar2 = iVarQ4;
                iVar3 = iVar;
            } else {
                iVar2 = iVarQ4;
                iVar3 = iVar;
            }
            if (z) {
                eVar3 = this;
                nVar = eVar3.f2825g;
                if (nVar != null) {
                    fVar = nVar.f2910h;
                    if (!fVar.j) {
                    }
                }
                i7 = 8;
                i8 = 0;
                c3 = 1;
            } else {
                i7 = 8;
                i8 = 0;
                c3 = 1;
                eVar3 = this;
            }
            z9 = true;
            if (eVar3.u == 2) {
                z10 = false;
            } else {
                z10 = z9;
            }
            if (!z10) {
            }
            if (z6) {
                eVar4 = this;
                if (eVar4.F == 1) {
                    dVar.k(iVar5, iVar6, iVar2, iVar3, eVar4.G, 8);
                } else {
                    dVar.k(iVar2, iVar3, iVar5, iVar6, eVar4.G, 8);
                }
            } else {
                eVar4 = this;
            }
            if (eVar4.V.n()) {
                dVar.b(eVar4, eVar4.V.i().g(), (float) Math.toRadians(eVar4.I + 90.0f), eVar4.V.e());
            }
            eVar4.p = false;
            eVar4.q = false;
        }
        i5 = -1;
        if (z6) {
            z7 = false;
        } else {
            z7 = false;
        }
        bVar = this.Z[0];
        bVar2 = b.WRAP_CONTENT;
        if (bVar == bVar2) {
            z8 = false;
        } else {
            z8 = false;
        }
        if (z8) {
            i6 = 0;
        } else {
            i6 = i3;
        }
        boolean z112 = !this.V.n();
        boolean[] zArr5 = this.Y;
        boolean z210 = zArr5[0];
        boolean z211 = zArr5[1];
        if (this.t != 2) {
            iVar2 = iVarQ4;
            iVar3 = iVar;
        } else {
            iVar2 = iVarQ4;
            iVar3 = iVar;
        }
        if (z) {
            eVar3 = this;
            nVar = eVar3.f2825g;
            if (nVar != null) {
                fVar = nVar.f2910h;
                if (!fVar.j) {
                }
            }
            i7 = 8;
            i8 = 0;
            c3 = 1;
        } else {
            i7 = 8;
            i8 = 0;
            c3 = 1;
            eVar3 = this;
        }
        z9 = true;
        if (eVar3.u == 2) {
            z10 = false;
        } else {
            z10 = z9;
        }
        if (!z10) {
        }
        if (z6) {
            eVar4 = this;
            if (eVar4.F == 1) {
                dVar.k(iVar5, iVar6, iVar2, iVar3, eVar4.G, 8);
            } else {
                dVar.k(iVar2, iVar3, iVar5, iVar6, eVar4.G, 8);
            }
        } else {
            eVar4 = this;
        }
        if (eVar4.V.n()) {
            dVar.b(eVar4, eVar4.V.i().g(), (float) Math.toRadians(eVar4.I + 90.0f), eVar4.V.e());
        }
        eVar4.p = false;
        eVar4.q = false;
    }

    public boolean g0() {
        return this.L;
    }

    public void g1(boolean z, boolean z2) {
        int i2;
        int i3;
        boolean zK = z & this.f2824f.k();
        boolean zK2 = z2 & this.f2825g.k();
        b.e.a.m.m.l lVar = this.f2824f;
        int i4 = lVar.f2910h.f2864g;
        n nVar = this.f2825g;
        int i5 = nVar.f2910h.f2864g;
        int i6 = lVar.f2911i.f2864g;
        int i7 = nVar.f2911i.f2864g;
        int i8 = i7 - i5;
        if (i6 - i4 < 0 || i8 < 0 || i4 == Integer.MIN_VALUE || i4 == Integer.MAX_VALUE || i5 == Integer.MIN_VALUE || i5 == Integer.MAX_VALUE || i6 == Integer.MIN_VALUE || i6 == Integer.MAX_VALUE || i7 == Integer.MIN_VALUE || i7 == Integer.MAX_VALUE) {
            i6 = 0;
            i4 = 0;
            i7 = 0;
            i5 = 0;
        }
        int i9 = i6 - i4;
        int i10 = i7 - i5;
        if (zK) {
            this.f0 = i4;
        }
        if (zK2) {
            this.g0 = i5;
        }
        if (this.s0 == 8) {
            this.b0 = 0;
            this.c0 = 0;
            return;
        }
        if (zK) {
            if (this.Z[0] == b.FIXED && i9 < (i3 = this.b0)) {
                i9 = i3;
            }
            this.b0 = i9;
            int i11 = this.m0;
            if (i9 < i11) {
                this.b0 = i11;
            }
        }
        if (zK2) {
            if (this.Z[1] == b.FIXED && i10 < (i2 = this.c0)) {
                i10 = i2;
            }
            this.c0 = i10;
            int i12 = this.n0;
            if (i10 < i12) {
                this.c0 = i12;
            }
        }
    }

    public boolean h() {
        return this.s0 != 8;
    }

    public boolean h0() {
        return this.j && this.s0 != 8;
    }

    public void h1(b.e.a.d dVar, boolean z) {
        n nVar;
        b.e.a.m.m.l lVar;
        int iX = dVar.x(this.O);
        int iX2 = dVar.x(this.P);
        int iX3 = dVar.x(this.Q);
        int iX4 = dVar.x(this.R);
        if (z && (lVar = this.f2824f) != null) {
            b.e.a.m.m.f fVar = lVar.f2910h;
            if (fVar.j) {
                b.e.a.m.m.f fVar2 = lVar.f2911i;
                if (fVar2.j) {
                    iX = fVar.f2864g;
                    iX3 = fVar2.f2864g;
                }
            }
        }
        if (z && (nVar = this.f2825g) != null) {
            b.e.a.m.m.f fVar3 = nVar.f2910h;
            if (fVar3.j) {
                b.e.a.m.m.f fVar4 = nVar.f2911i;
                if (fVar4.j) {
                    iX2 = fVar3.f2864g;
                    iX4 = fVar4.f2864g;
                }
            }
        }
        int i2 = iX4 - iX2;
        if (iX3 - iX < 0 || i2 < 0 || iX == Integer.MIN_VALUE || iX == Integer.MAX_VALUE || iX2 == Integer.MIN_VALUE || iX2 == Integer.MAX_VALUE || iX3 == Integer.MIN_VALUE || iX3 == Integer.MAX_VALUE || iX4 == Integer.MIN_VALUE || iX4 == Integer.MAX_VALUE) {
            iX4 = 0;
            iX = 0;
            iX2 = 0;
            iX3 = 0;
        }
        A0(iX, iX2, iX3, iX4);
    }

    public boolean i0() {
        return this.p || (this.O.m() && this.Q.m());
    }

    public void j(e eVar, float f2, int i2) {
        d.b bVar = d.b.CENTER;
        Z(bVar, eVar, bVar, i2, 0);
        this.I = f2;
    }

    public boolean j0() {
        return this.q || (this.P.m() && this.R.m());
    }

    public void k(b.e.a.d dVar) {
        dVar.q(this.O);
        dVar.q(this.P);
        dVar.q(this.Q);
        dVar.q(this.R);
        if (this.l0 > 0) {
            dVar.q(this.S);
        }
    }

    public boolean k0() {
        return this.s;
    }

    public void l() {
        if (this.f2824f == null) {
            this.f2824f = new b.e.a.m.m.l(this);
        }
        if (this.f2825g == null) {
            this.f2825g = new n(this);
        }
    }

    public void l0() {
        this.r = true;
    }

    public d m(d.b bVar) {
        switch (a.f2828a[bVar.ordinal()]) {
            case 1:
                return this.O;
            case 2:
                return this.P;
            case 3:
                return this.Q;
            case 4:
                return this.R;
            case 5:
                return this.S;
            case 6:
                return this.V;
            case 7:
                return this.T;
            case 8:
                return this.U;
            case 9:
                return null;
            default:
                throw new AssertionError(bVar.name());
        }
    }

    public void m0() {
        this.s = true;
    }

    public int n() {
        return this.l0;
    }

    public boolean n0() {
        b[] bVarArr = this.Z;
        b bVar = bVarArr[0];
        b bVar2 = b.MATCH_CONSTRAINT;
        return bVar == bVar2 && bVarArr[1] == bVar2;
    }

    public float o(int i2) {
        if (i2 == 0) {
            return this.o0;
        }
        if (i2 == 1) {
            return this.p0;
        }
        return -1.0f;
    }

    public void o0() {
        this.O.p();
        this.P.p();
        this.Q.p();
        this.R.p();
        this.S.p();
        this.T.p();
        this.U.p();
        this.V.p();
        this.a0 = null;
        this.I = 0.0f;
        this.b0 = 0;
        this.c0 = 0;
        this.d0 = 0.0f;
        this.e0 = -1;
        this.f0 = 0;
        this.g0 = 0;
        this.j0 = 0;
        this.k0 = 0;
        this.l0 = 0;
        this.m0 = 0;
        this.n0 = 0;
        float f2 = f2819a;
        this.o0 = f2;
        this.p0 = f2;
        b[] bVarArr = this.Z;
        b bVar = b.FIXED;
        bVarArr[0] = bVar;
        bVarArr[1] = bVar;
        this.q0 = null;
        this.r0 = 0;
        this.s0 = 0;
        this.u0 = null;
        this.v0 = false;
        this.w0 = false;
        this.y0 = 0;
        this.z0 = 0;
        this.A0 = false;
        this.B0 = false;
        float[] fArr = this.C0;
        fArr[0] = -1.0f;
        fArr[1] = -1.0f;
        this.t = -1;
        this.u = -1;
        int[] iArr = this.H;
        iArr[0] = Integer.MAX_VALUE;
        iArr[1] = Integer.MAX_VALUE;
        this.w = 0;
        this.x = 0;
        this.B = 1.0f;
        this.E = 1.0f;
        this.A = Integer.MAX_VALUE;
        this.D = Integer.MAX_VALUE;
        this.z = 0;
        this.C = 0;
        this.f2827i = false;
        this.F = -1;
        this.G = 1.0f;
        this.x0 = false;
        boolean[] zArr = this.f2826h;
        zArr[0] = true;
        zArr[1] = true;
        this.L = false;
        boolean[] zArr2 = this.Y;
        zArr2[0] = false;
        zArr2[1] = false;
        this.j = true;
        int[] iArr2 = this.y;
        iArr2[0] = 0;
        iArr2[1] = 0;
        this.m = -1;
        this.n = -1;
    }

    public int p() {
        return T() + this.c0;
    }

    public void p0() {
        this.p = false;
        this.q = false;
        this.r = false;
        this.s = false;
        int size = this.X.size();
        for (int i2 = 0; i2 < size; i2++) {
            this.X.get(i2).q();
        }
    }

    public Object q() {
        return this.q0;
    }

    public void q0(b.e.a.c cVar) {
        this.O.r(cVar);
        this.P.r(cVar);
        this.Q.r(cVar);
        this.R.r(cVar);
        this.S.r(cVar);
        this.V.r(cVar);
        this.T.r(cVar);
        this.U.r(cVar);
    }

    public String r() {
        return this.t0;
    }

    public void r0(int i2) {
        this.l0 = i2;
        this.J = i2 > 0;
    }

    public b s(int i2) {
        if (i2 == 0) {
            return y();
        }
        if (i2 == 1) {
            return O();
        }
        return null;
    }

    public void s0(Object obj) {
        this.q0 = obj;
    }

    public float t() {
        return this.d0;
    }

    public void t0(String str) {
        this.t0 = str;
    }

    public String toString() {
        String str;
        StringBuilder sb = new StringBuilder();
        String str2 = "";
        if (this.u0 != null) {
            str = "type: " + this.u0 + " ";
        } else {
            str = "";
        }
        sb.append(str);
        if (this.t0 != null) {
            str2 = "id: " + this.t0 + " ";
        }
        sb.append(str2);
        sb.append("(");
        sb.append(this.f0);
        sb.append(", ");
        sb.append(this.g0);
        sb.append(") - (");
        sb.append(this.b0);
        sb.append(" x ");
        sb.append(this.c0);
        sb.append(")");
        return sb.toString();
    }

    public int u() {
        return this.e0;
    }

    /* JADX WARN: Code duplicated, block: B:38:0x0084 A[PHI: r0
  0x0084: PHI (r0v2 int) = (r0v1 int), (r0v0 int), (r0v0 int), (r0v0 int), (r0v0 int), (r0v0 int) binds: [B:45:0x0084, B:35:0x007d, B:23:0x004f, B:25:0x0055, B:27:0x0061, B:29:0x0065] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:38:0x0084 -> B:39:0x0085). Please report as a decompilation issue!!! */
    public void u0(String str) {
        float fAbs;
        int i2 = 0;
        if (str == null || str.length() == 0) {
            this.d0 = 0.0f;
            return;
        }
        int i3 = -1;
        int length = str.length();
        int iIndexOf = str.indexOf(44);
        int i4 = 0;
        if (iIndexOf > 0 && iIndexOf < length - 1) {
            String strSubstring = str.substring(0, iIndexOf);
            if (strSubstring.equalsIgnoreCase("W")) {
                i3 = 0;
            } else if (strSubstring.equalsIgnoreCase("H")) {
                i3 = 1;
            }
            i4 = iIndexOf + 1;
        }
        int iIndexOf2 = str.indexOf(58);
        try {
            if (iIndexOf2 < 0 || iIndexOf2 >= length - 1) {
                String strSubstring2 = str.substring(i4);
                if (strSubstring2.length() > 0) {
                    fAbs = Float.parseFloat(strSubstring2);
                } else {
                    fAbs = 0.0f;
                }
            } else {
                String strSubstring3 = str.substring(i4, iIndexOf2);
                String strSubstring4 = str.substring(iIndexOf2 + 1);
                if (strSubstring3.length() <= 0 || strSubstring4.length() <= 0) {
                    fAbs = 0.0f;
                } else {
                    float f2 = Float.parseFloat(strSubstring3);
                    float f3 = Float.parseFloat(strSubstring4);
                    if (f2 <= 0.0f || f3 <= 0.0f) {
                        fAbs = 0.0f;
                    } else {
                        fAbs = i3 == 1 ? Math.abs(f3 / f2) : Math.abs(f2 / f3);
                    }
                }
            }
        } catch (NumberFormatException unused) {
        }
        i2 = (fAbs > i2 ? 1 : (fAbs == i2 ? 0 : -1));
        if (i2 > 0) {
            this.d0 = fAbs;
            this.e0 = i3;
        }
    }

    public int v() {
        if (this.s0 == 8) {
            return 0;
        }
        return this.c0;
    }

    public void v0(int i2) {
        if (this.J) {
            int i3 = i2 - this.l0;
            int i4 = this.c0 + i3;
            this.g0 = i3;
            this.P.s(i3);
            this.R.s(i4);
            this.S.s(i2);
            this.q = true;
        }
    }

    public float w() {
        return this.o0;
    }

    public void w0(int i2, int i3) {
        if (this.p) {
            return;
        }
        this.O.s(i2);
        this.Q.s(i3);
        this.f0 = i2;
        this.b0 = i3 - i2;
        this.p = true;
    }

    public int x() {
        return this.y0;
    }

    public void x0(int i2) {
        this.O.s(i2);
        this.f0 = i2;
    }

    public b y() {
        return this.Z[0];
    }

    public void y0(int i2) {
        this.P.s(i2);
        this.g0 = i2;
    }

    public int z() {
        d dVar = this.O;
        int i2 = dVar != null ? 0 + dVar.f2807g : 0;
        d dVar2 = this.Q;
        return dVar2 != null ? i2 + dVar2.f2807g : i2;
    }

    public void z0(int i2, int i3) {
        if (this.q) {
            return;
        }
        this.P.s(i2);
        this.R.s(i3);
        this.g0 = i2;
        this.c0 = i3 - i2;
        if (this.J) {
            this.S.s(i2 + this.l0);
        }
        this.q = true;
    }
}
