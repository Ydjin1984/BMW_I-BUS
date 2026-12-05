package b.e.a.m.m;

import java.util.ArrayList;
import java.util.Iterator;

/* JADX INFO: compiled from: ChainRun.java */
/* JADX INFO: loaded from: classes.dex */
public class c extends p {
    ArrayList<p> k;
    private int l;

    public c(b.e.a.m.e eVar, int i2) {
        super(eVar);
        this.k = new ArrayList<>();
        this.f2908f = i2;
        q();
    }

    private void q() {
        b.e.a.m.e eVar;
        b.e.a.m.e eVar2 = this.f2904b;
        b.e.a.m.e eVarJ = eVar2.J(this.f2908f);
        while (true) {
            b.e.a.m.e eVar3 = eVarJ;
            eVar = eVar2;
            eVar2 = eVar3;
            if (eVar2 == null) {
                break;
            } else {
                eVarJ = eVar2.J(this.f2908f);
            }
        }
        this.f2904b = eVar;
        this.k.add(eVar.L(this.f2908f));
        b.e.a.m.e eVarH = eVar.H(this.f2908f);
        while (eVarH != null) {
            this.k.add(eVarH.L(this.f2908f));
            eVarH = eVarH.H(this.f2908f);
        }
        for (p pVar : this.k) {
            int i2 = this.f2908f;
            if (i2 == 0) {
                pVar.f2904b.f2822d = this;
            } else if (i2 == 1) {
                pVar.f2904b.f2823e = this;
            }
        }
        if ((this.f2908f == 0 && ((b.e.a.m.f) this.f2904b.I()).F1()) && this.k.size() > 1) {
            ArrayList<p> arrayList = this.k;
            this.f2904b = arrayList.get(arrayList.size() - 1).f2904b;
        }
        this.l = this.f2908f == 0 ? this.f2904b.x() : this.f2904b.N();
    }

    private b.e.a.m.e r() {
        for (int i2 = 0; i2 < this.k.size(); i2++) {
            p pVar = this.k.get(i2);
            if (pVar.f2904b.Q() != 8) {
                return pVar.f2904b;
            }
        }
        return null;
    }

    private b.e.a.m.e s() {
        for (int size = this.k.size() - 1; size >= 0; size--) {
            p pVar = this.k.get(size);
            if (pVar.f2904b.Q() != 8) {
                return pVar.f2904b;
            }
        }
        return null;
    }

    /* JADX WARN: Code duplicated, block: B:113:0x01bf  */
    /* JADX WARN: Code duplicated, block: B:294:0x00f4 A[ADDED_TO_REGION, REMOVE, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:62:0x00d7  */
    /* JADX WARN: Code duplicated, block: B:64:0x00e6  */
    /* JADX WARN: Code duplicated, block: B:65:0x00e9  */
    /* JADX WARN: Code duplicated, block: B:67:0x00ec A[ADDED_TO_REGION] */
    @Override // b.e.a.m.m.p, b.e.a.m.m.d
    public void a(d dVar) {
        int i2;
        int i3;
        int i4;
        int i5;
        int i6;
        float f2;
        boolean z;
        int i7;
        int i8;
        int i9;
        int i10;
        int i11;
        int i12;
        int i13;
        float f3;
        if (this.f2910h.j && this.f2911i.j) {
            b.e.a.m.e eVarI = this.f2904b.I();
            boolean zF1 = eVarI instanceof b.e.a.m.f ? ((b.e.a.m.f) eVarI).F1() : false;
            int i14 = this.f2911i.f2864g - this.f2910h.f2864g;
            int size = this.k.size();
            int i15 = 0;
            while (true) {
                i2 = -1;
                i3 = 8;
                if (i15 >= size) {
                    i15 = -1;
                    break;
                } else if (this.k.get(i15).f2904b.Q() != 8) {
                    break;
                } else {
                    i15++;
                }
            }
            int i16 = size - 1;
            for (int i17 = i16; i17 >= 0; i17--) {
                if (this.k.get(i17).f2904b.Q() != 8) {
                    i2 = i17;
                    break;
                }
            }
            int i18 = 0;
            while (true) {
                if (i18 >= 2) {
                    i4 = 0;
                    i5 = 0;
                    i6 = 0;
                    f2 = 0.0f;
                    break;
                }
                int i19 = 0;
                i5 = 0;
                i6 = 0;
                int i20 = 0;
                f2 = 0.0f;
                while (i19 < size) {
                    p pVar = this.k.get(i19);
                    if (pVar.f2904b.Q() != i3) {
                        i20++;
                        if (i19 > 0 && i19 >= i15) {
                            i5 += pVar.f2910h.f2863f;
                        }
                        g gVar = pVar.f2907e;
                        int i21 = gVar.f2864g;
                        boolean z2 = pVar.f2906d != b.e.a.m.e.b.MATCH_CONSTRAINT;
                        if (z2) {
                            int i22 = this.f2908f;
                            if (i22 == 0 && !pVar.f2904b.f2824f.f2907e.j) {
                                return;
                            }
                            if (i22 == 1 && !pVar.f2904b.f2825g.f2907e.j) {
                                return;
                            } else {
                                i12 = i21;
                            }
                        } else {
                            i12 = i21;
                            if (pVar.f2903a == 1 && i18 == 0) {
                                i13 = gVar.m;
                                i6++;
                            } else {
                                if (gVar.j) {
                                    i13 = i12;
                                }
                                if (z2) {
                                    i5 += i13;
                                } else {
                                    i6++;
                                    f3 = pVar.f2904b.C0[this.f2908f];
                                    if (f3 >= 0.0f) {
                                        f2 += f3;
                                    }
                                }
                                if (i19 >= i16 && i19 < i2) {
                                    i5 += -pVar.f2911i.f2863f;
                                }
                            }
                            z2 = true;
                            if (z2) {
                                i6++;
                                f3 = pVar.f2904b.C0[this.f2908f];
                                if (f3 >= 0.0f) {
                                    f2 += f3;
                                }
                            } else {
                                i5 += i13;
                            }
                            if (i19 >= i16) {
                            }
                        }
                        i13 = i12;
                        if (z2) {
                            i6++;
                            f3 = pVar.f2904b.C0[this.f2908f];
                            if (f3 >= 0.0f) {
                                f2 += f3;
                            }
                        } else {
                            i5 += i13;
                        }
                        if (i19 >= i16) {
                        }
                    }
                    i19++;
                    i3 = 8;
                }
                if (i5 < i14 || i6 == 0) {
                    i4 = i20;
                    break;
                } else {
                    i18++;
                    i3 = 8;
                }
            }
            int i23 = this.f2910h.f2864g;
            if (zF1) {
                i23 = this.f2911i.f2864g;
            }
            if (i5 > i14) {
                i23 = zF1 ? i23 + ((int) (((i5 - i14) / 2.0f) + 0.5f)) : i23 - ((int) (((i5 - i14) / 2.0f) + 0.5f));
            }
            if (i6 > 0) {
                float f4 = i14 - i5;
                int i24 = (int) ((f4 / i6) + 0.5f);
                int i25 = 0;
                int i26 = 0;
                while (i25 < size) {
                    p pVar2 = this.k.get(i25);
                    int i27 = i24;
                    int i28 = i5;
                    if (pVar2.f2904b.Q() != 8 && pVar2.f2906d == b.e.a.m.e.b.MATCH_CONSTRAINT) {
                        g gVar2 = pVar2.f2907e;
                        if (gVar2.j) {
                            zF1 = zF1;
                            i23 = i23;
                            f4 = f4;
                        } else {
                            int i29 = f2 > 0.0f ? (int) (((pVar2.f2904b.C0[this.f2908f] * f4) / f2) + 0.5f) : i27;
                            if (this.f2908f == 0) {
                                b.e.a.m.e eVar = pVar2.f2904b;
                                i11 = eVar.A;
                                i10 = eVar.z;
                            } else {
                                b.e.a.m.e eVar2 = pVar2.f2904b;
                                int i30 = eVar2.D;
                                i10 = eVar2.C;
                                i11 = i30;
                            }
                            int iMax = Math.max(i10, pVar2.f2903a == 1 ? Math.min(i29, gVar2.m) : i29);
                            if (i11 > 0) {
                                iMax = Math.min(i11, iMax);
                            }
                            if (iMax != i29) {
                                i26++;
                                i29 = iMax;
                            }
                            pVar2.f2907e.d(i29);
                        }
                    } else {
                        zF1 = zF1;
                        i23 = i23;
                        f4 = f4;
                    }
                    i25++;
                    i24 = i27;
                    i5 = i28;
                    i23 = i23;
                    f4 = f4;
                    zF1 = zF1;
                    i4 = i4;
                }
                z = zF1;
                i7 = i4;
                i8 = i23;
                int i31 = i5;
                if (i26 > 0) {
                    i6 -= i26;
                    int i32 = 0;
                    for (int i33 = 0; i33 < size; i33++) {
                        p pVar3 = this.k.get(i33);
                        if (pVar3.f2904b.Q() != 8) {
                            if (i33 > 0 && i33 >= i15) {
                                i32 += pVar3.f2910h.f2863f;
                            }
                            i32 += pVar3.f2907e.f2864g;
                            if (i33 < i16 && i33 < i2) {
                                i32 += -pVar3.f2911i.f2863f;
                            }
                        }
                    }
                    i5 = i32;
                } else {
                    i5 = i31;
                }
                i9 = 2;
                if (this.l == 2 && i26 == 0) {
                    this.l = 0;
                }
            } else {
                z = zF1;
                i7 = i4;
                i8 = i23;
                i9 = 2;
            }
            if (i5 > i14) {
                this.l = i9;
            }
            if (i7 > 0 && i6 == 0 && i15 == i2) {
                this.l = i9;
            }
            int i34 = this.l;
            if (i34 == 1) {
                int i35 = i7;
                int i36 = i35 > 1 ? (i14 - i5) / (i35 - 1) : i35 == 1 ? (i14 - i5) / 2 : 0;
                if (i6 > 0) {
                    i36 = 0;
                }
                int i37 = i8;
                for (int i38 = 0; i38 < size; i38++) {
                    p pVar4 = this.k.get(z ? size - (i38 + 1) : i38);
                    if (pVar4.f2904b.Q() == 8) {
                        pVar4.f2910h.d(i37);
                        pVar4.f2911i.d(i37);
                    } else {
                        if (i38 > 0) {
                            i37 = z ? i37 - i36 : i37 + i36;
                        }
                        if (i38 > 0 && i38 >= i15) {
                            i37 = z ? i37 - pVar4.f2910h.f2863f : i37 + pVar4.f2910h.f2863f;
                        }
                        if (z) {
                            pVar4.f2911i.d(i37);
                        } else {
                            pVar4.f2910h.d(i37);
                        }
                        g gVar3 = pVar4.f2907e;
                        int i39 = gVar3.f2864g;
                        if (pVar4.f2906d == b.e.a.m.e.b.MATCH_CONSTRAINT && pVar4.f2903a == 1) {
                            i39 = gVar3.m;
                        }
                        i37 = z ? i37 - i39 : i37 + i39;
                        if (z) {
                            pVar4.f2910h.d(i37);
                        } else {
                            pVar4.f2911i.d(i37);
                        }
                        pVar4.f2909g = true;
                        if (i38 < i16 && i38 < i2) {
                            i37 = z ? i37 - (-pVar4.f2911i.f2863f) : i37 + (-pVar4.f2911i.f2863f);
                        }
                    }
                }
                return;
            }
            int i40 = i7;
            if (i34 == 0) {
                int i41 = (i14 - i5) / (i40 + 1);
                if (i6 > 0) {
                    i41 = 0;
                }
                int i42 = i8;
                for (int i43 = 0; i43 < size; i43++) {
                    p pVar5 = this.k.get(z ? size - (i43 + 1) : i43);
                    if (pVar5.f2904b.Q() == 8) {
                        pVar5.f2910h.d(i42);
                        pVar5.f2911i.d(i42);
                    } else {
                        int i44 = z ? i42 - i41 : i42 + i41;
                        if (i43 > 0 && i43 >= i15) {
                            i44 = z ? i44 - pVar5.f2910h.f2863f : i44 + pVar5.f2910h.f2863f;
                        }
                        if (z) {
                            pVar5.f2911i.d(i44);
                        } else {
                            pVar5.f2910h.d(i44);
                        }
                        g gVar4 = pVar5.f2907e;
                        int iMin = gVar4.f2864g;
                        if (pVar5.f2906d == b.e.a.m.e.b.MATCH_CONSTRAINT && pVar5.f2903a == 1) {
                            iMin = Math.min(iMin, gVar4.m);
                        }
                        i42 = z ? i44 - iMin : i44 + iMin;
                        if (z) {
                            pVar5.f2910h.d(i42);
                        } else {
                            pVar5.f2911i.d(i42);
                        }
                        if (i43 < i16 && i43 < i2) {
                            i42 = z ? i42 - (-pVar5.f2911i.f2863f) : i42 + (-pVar5.f2911i.f2863f);
                        }
                    }
                }
                return;
            }
            if (i34 == 2) {
                float fW = this.f2908f == 0 ? this.f2904b.w() : this.f2904b.M();
                if (z) {
                    fW = 1.0f - fW;
                }
                int i45 = (int) (((i14 - i5) * fW) + 0.5f);
                if (i45 < 0 || i6 > 0) {
                    i45 = 0;
                }
                int i46 = z ? i8 - i45 : i8 + i45;
                for (int i47 = 0; i47 < size; i47++) {
                    p pVar6 = this.k.get(z ? size - (i47 + 1) : i47);
                    if (pVar6.f2904b.Q() == 8) {
                        pVar6.f2910h.d(i46);
                        pVar6.f2911i.d(i46);
                    } else {
                        if (i47 > 0 && i47 >= i15) {
                            i46 = z ? i46 - pVar6.f2910h.f2863f : i46 + pVar6.f2910h.f2863f;
                        }
                        if (z) {
                            pVar6.f2911i.d(i46);
                        } else {
                            pVar6.f2910h.d(i46);
                        }
                        g gVar5 = pVar6.f2907e;
                        int i48 = gVar5.f2864g;
                        if (pVar6.f2906d == b.e.a.m.e.b.MATCH_CONSTRAINT && pVar6.f2903a == 1) {
                            i48 = gVar5.m;
                        }
                        i46 = z ? i46 - i48 : i46 + i48;
                        if (z) {
                            pVar6.f2910h.d(i46);
                        } else {
                            pVar6.f2911i.d(i46);
                        }
                        if (i47 < i16 && i47 < i2) {
                            i46 = z ? i46 - (-pVar6.f2911i.f2863f) : i46 + (-pVar6.f2911i.f2863f);
                        }
                    }
                }
            }
        }
    }

    @Override // b.e.a.m.m.p
    void d() {
        Iterator<p> it = this.k.iterator();
        while (it.hasNext()) {
            it.next().d();
        }
        int size = this.k.size();
        if (size < 1) {
            return;
        }
        b.e.a.m.e eVar = this.k.get(0).f2904b;
        b.e.a.m.e eVar2 = this.k.get(size - 1).f2904b;
        if (this.f2908f == 0) {
            b.e.a.m.d dVar = eVar.O;
            b.e.a.m.d dVar2 = eVar2.Q;
            f fVarI = i(dVar, 0);
            int iE = dVar.e();
            b.e.a.m.e eVarR = r();
            if (eVarR != null) {
                iE = eVarR.O.e();
            }
            if (fVarI != null) {
                b(this.f2910h, fVarI, iE);
            }
            f fVarI2 = i(dVar2, 0);
            int iE2 = dVar2.e();
            b.e.a.m.e eVarS = s();
            if (eVarS != null) {
                iE2 = eVarS.Q.e();
            }
            if (fVarI2 != null) {
                b(this.f2911i, fVarI2, -iE2);
            }
        } else {
            b.e.a.m.d dVar3 = eVar.P;
            b.e.a.m.d dVar4 = eVar2.R;
            f fVarI3 = i(dVar3, 1);
            int iE3 = dVar3.e();
            b.e.a.m.e eVarR2 = r();
            if (eVarR2 != null) {
                iE3 = eVarR2.P.e();
            }
            if (fVarI3 != null) {
                b(this.f2910h, fVarI3, iE3);
            }
            f fVarI4 = i(dVar4, 1);
            int iE4 = dVar4.e();
            b.e.a.m.e eVarS2 = s();
            if (eVarS2 != null) {
                iE4 = eVarS2.R.e();
            }
            if (fVarI4 != null) {
                b(this.f2911i, fVarI4, -iE4);
            }
        }
        this.f2910h.f2858a = this;
        this.f2911i.f2858a = this;
    }

    @Override // b.e.a.m.m.p
    public void e() {
        for (int i2 = 0; i2 < this.k.size(); i2++) {
            this.k.get(i2).e();
        }
    }

    @Override // b.e.a.m.m.p
    void f() {
        this.f2905c = null;
        Iterator<p> it = this.k.iterator();
        while (it.hasNext()) {
            it.next().f();
        }
    }

    @Override // b.e.a.m.m.p
    public long j() {
        int size = this.k.size();
        long j = 0;
        for (int i2 = 0; i2 < size; i2++) {
            p pVar = this.k.get(i2);
            j = j + ((long) pVar.f2910h.f2863f) + pVar.j() + ((long) pVar.f2911i.f2863f);
        }
        return j;
    }

    @Override // b.e.a.m.m.p
    boolean m() {
        int size = this.k.size();
        for (int i2 = 0; i2 < size; i2++) {
            if (!this.k.get(i2).m()) {
                return false;
            }
        }
        return true;
    }

    public String toString() {
        StringBuilder sb = new StringBuilder("ChainRun ");
        sb.append(this.f2908f == 0 ? "horizontal : " : "vertical : ");
        for (p pVar : this.k) {
            sb.append("<");
            sb.append(pVar);
            sb.append("> ");
        }
        return sb.toString();
    }
}
