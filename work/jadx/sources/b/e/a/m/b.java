package b.e.a.m;

import java.util.ArrayList;

/* JADX INFO: compiled from: Chain.java */
/* JADX INFO: loaded from: classes.dex */
public class b {
    /* JADX WARN: Code duplicated, block: B:101:0x0174  */
    /* JADX WARN: Code duplicated, block: B:103:0x0177  */
    /* JADX WARN: Code duplicated, block: B:105:0x017d  */
    /* JADX WARN: Code duplicated, block: B:107:0x019e  */
    /* JADX WARN: Code duplicated, block: B:202:0x0359  */
    /* JADX WARN: Code duplicated, block: B:222:0x03b0  */
    /* JADX WARN: Code duplicated, block: B:25:0x0044 A[PHI: r15 r16
  0x0044: PHI (r15v3 boolean) = (r15v1 boolean), (r15v32 boolean) binds: [B:24:0x0042, B:15:0x0031] A[DONT_GENERATE, DONT_INLINE]
  0x0044: PHI (r16v3 boolean) = (r16v1 boolean), (r16v7 boolean) binds: [B:24:0x0042, B:15:0x0031] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:26:0x0046 A[PHI: r15 r16
  0x0046: PHI (r15v30 boolean) = (r15v1 boolean), (r15v32 boolean) binds: [B:24:0x0042, B:15:0x0031] A[DONT_GENERATE, DONT_INLINE]
  0x0046: PHI (r16v5 boolean) = (r16v1 boolean), (r16v7 boolean) binds: [B:24:0x0042, B:15:0x0031] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:325:0x03b2 A[SYNTHETIC] */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r39v0, types: [b.e.a.d] */
    /* JADX WARN: Type inference failed for: r5v27 */
    /* JADX WARN: Type inference failed for: r5v28 */
    /* JADX WARN: Type inference failed for: r5v29, types: [b.e.a.i] */
    /* JADX WARN: Type inference failed for: r5v33 */
    /* JADX WARN: Type inference failed for: r5v40 */
    /* JADX WARN: Type inference failed for: r7v1 */
    /* JADX WARN: Type inference failed for: r7v2, types: [b.e.a.m.e] */
    /* JADX WARN: Type inference failed for: r7v28 */
    /* JADX WARN: Type inference failed for: r7v29 */
    /* JADX WARN: Type inference failed for: r7v30 */
    static void a(f fVar, b.e.a.d dVar, int i2, int i3, c cVar) {
        boolean z;
        boolean z2;
        boolean z3;
        Object obj;
        int i4;
        int i5;
        d dVar2;
        b.e.a.i iVar;
        b.e.a.i iVar2;
        d dVar3;
        b.e.a.i iVar3;
        ?? r5;
        b.e.a.i iVar4;
        int size;
        d dVar4;
        int i6;
        int i7 = i2;
        e eVar = cVar.f2792a;
        e eVar2 = cVar.f2794c;
        e eVar3 = cVar.f2793b;
        e eVar4 = cVar.f2795d;
        e eVar5 = cVar.f2796e;
        float f2 = cVar.k;
        boolean z4 = fVar.Z[i7] == e.b.WRAP_CONTENT;
        if (i7 == 0) {
            int i8 = eVar5.y0;
            z = i8 == 0;
            z2 = i8 == 1;
            if (i8 == 2) {
                z3 = true;
            } else {
                z3 = false;
            }
        } else {
            int i9 = eVar5.z0;
            z = i9 == 0;
            z2 = i9 == 1;
            if (i9 == 2) {
                z3 = true;
            } else {
                z3 = false;
            }
        }
        ?? r7 = eVar;
        boolean z5 = false;
        while (true) {
            obj = null;
            if (z5) {
                break;
            }
            d dVar5 = r7.W[i3];
            int i10 = z3 ? 1 : 4;
            int iE = dVar5.e();
            float f3 = f2;
            e.b bVar = r7.Z[i7];
            boolean z6 = z5;
            e.b bVar2 = e.b.MATCH_CONSTRAINT;
            boolean z7 = bVar == bVar2 && r7.y[i7] == 0;
            d dVar6 = dVar5.f2806f;
            if (dVar6 != null && r7 != eVar) {
                iE += dVar6.e();
            }
            int i11 = iE;
            if (z3 && r7 != eVar && r7 != eVar3) {
                i10 = 8;
            }
            d dVar7 = dVar5.f2806f;
            if (dVar7 != null) {
                if (r7 == eVar3) {
                    dVar.h(dVar5.f2809i, dVar7.f2809i, i11, 6);
                } else {
                    dVar.h(dVar5.f2809i, dVar7.f2809i, i11, 8);
                }
                if (z7 && !z3) {
                    i10 = 5;
                }
                dVar.e(dVar5.f2809i, dVar5.f2806f.f2809i, i11, (r7 == eVar3 && z3 && r7.c0(i7)) ? 5 : i10);
            } else {
                eVar = eVar;
            }
            if (z4) {
                if (r7.Q() == 8 || r7.Z[i7] != bVar2) {
                    i6 = 0;
                } else {
                    d[] dVarArr = r7.W;
                    i6 = 0;
                    dVar.h(dVarArr[i3 + 1].f2809i, dVarArr[i3].f2809i, 0, 5);
                }
                dVar.h(r7.W[i3].f2809i, fVar.W[i3].f2809i, i6, 8);
            }
            d dVar8 = r7.W[i3 + 1].f2806f;
            if (dVar8 != null) {
                e eVar6 = dVar8.f2804d;
                d[] dVarArr2 = eVar6.W;
                if (dVarArr2[i3].f2806f != null && dVarArr2[i3].f2806f.f2804d == r7) {
                    obj = eVar6;
                }
            }
            if (obj != null) {
                r7 = obj;
                z5 = z6;
            } else {
                z5 = true;
            }
            eVar5 = eVar5;
            f2 = f3;
            z = z;
            eVar = eVar;
            r7 = r7;
        }
        e eVar7 = eVar5;
        float f4 = f2;
        e eVar8 = eVar;
        boolean z8 = z;
        if (eVar4 != null) {
            int i12 = i3 + 1;
            if (eVar2.W[i12].f2806f != null) {
                d dVar9 = eVar4.W[i12];
                if ((eVar4.Z[i7] == e.b.MATCH_CONSTRAINT && eVar4.y[i7] == 0) && !z3) {
                    d dVar10 = dVar9.f2806f;
                    if (dVar10.f2804d == fVar) {
                        dVar.e(dVar9.f2809i, dVar10.f2809i, -dVar9.e(), 5);
                    } else if (z3) {
                        dVar4 = dVar9.f2806f;
                        if (dVar4.f2804d == fVar) {
                            dVar.e(dVar9.f2809i, dVar4.f2809i, -dVar9.e(), 4);
                        }
                    }
                } else if (z3) {
                    dVar4 = dVar9.f2806f;
                    if (dVar4.f2804d == fVar) {
                        dVar.e(dVar9.f2809i, dVar4.f2809i, -dVar9.e(), 4);
                    }
                }
                dVar.j(dVar9.f2809i, eVar2.W[i12].f2806f.f2809i, -dVar9.e(), 6);
            }
        }
        if (z4) {
            int i13 = i3 + 1;
            b.e.a.i iVar5 = fVar.W[i13].f2809i;
            d[] dVarArr3 = eVar2.W;
            dVar.h(iVar5, dVarArr3[i13].f2809i, dVarArr3[i13].e(), 8);
        }
        ArrayList<e> arrayList = cVar.f2799h;
        if (arrayList != null && (size = arrayList.size()) > 1) {
            float f5 = (!cVar.r || cVar.t) ? f4 : cVar.j;
            float f6 = 0.0f;
            e eVar9 = null;
            int i14 = 0;
            float f7 = 0.0f;
            while (i14 < size) {
                e eVar10 = arrayList.get(i14);
                float f8 = eVar10.C0[i7];
                if (f8 < f6) {
                    if (cVar.t) {
                        d[] dVarArr4 = eVar10.W;
                        dVar.e(dVarArr4[i3 + 1].f2809i, dVarArr4[i3].f2809i, 0, 4);
                    } else {
                        f8 = 1.0f;
                        f6 = 0.0f;
                    }
                    arrayList = arrayList;
                    size = size;
                    i14++;
                    size = size;
                    arrayList = arrayList;
                    f6 = 0.0f;
                }
                if (f8 == f6) {
                    d[] dVarArr5 = eVar10.W;
                    dVar.e(dVarArr5[i3 + 1].f2809i, dVarArr5[i3].f2809i, 0, 8);
                    arrayList = arrayList;
                    size = size;
                } else {
                    if (eVar9 != null) {
                        d[] dVarArr6 = eVar9.W;
                        b.e.a.i iVar6 = dVarArr6[i3].f2809i;
                        int i15 = i3 + 1;
                        b.e.a.i iVar7 = dVarArr6[i15].f2809i;
                        d[] dVarArr7 = eVar10.W;
                        b.e.a.i iVar8 = dVarArr7[i3].f2809i;
                        b.e.a.i iVar9 = dVarArr7[i15].f2809i;
                        b.e.a.b bVarR = dVar.r();
                        bVarR.l(f7, f5, f8, iVar6, iVar7, iVar8, iVar9);
                        dVar.d(bVarR);
                    }
                    f7 = f8;
                    eVar9 = eVar10;
                }
                i14++;
                size = size;
                arrayList = arrayList;
                f6 = 0.0f;
            }
        }
        if (eVar3 != null && (eVar3 == eVar4 || z3)) {
            d dVar11 = eVar8.W[i3];
            int i16 = i3 + 1;
            d dVar12 = eVar2.W[i16];
            d dVar13 = dVar11.f2806f;
            b.e.a.i iVar10 = dVar13 != null ? dVar13.f2809i : null;
            d dVar14 = dVar12.f2806f;
            b.e.a.i iVar11 = dVar14 != null ? dVar14.f2809i : null;
            d dVar15 = eVar3.W[i3];
            if (eVar4 != null) {
                dVar12 = eVar4.W[i16];
            }
            if (iVar10 != null && iVar11 != null) {
                dVar.c(dVar15.f2809i, iVar10, dVar15.e(), i7 == 0 ? eVar7.o0 : eVar7.p0, iVar11, dVar12.f2809i, dVar12.e(), 7);
            }
        } else if (!z8 || eVar3 == null) {
            int i17 = 8;
            if (z2 && eVar3 != null) {
                int i18 = cVar.j;
                boolean z9 = i18 > 0 && cVar.f2800i == i18;
                e eVar11 = eVar3;
                e eVar12 = eVar11;
                while (eVar12 != null) {
                    e eVar13 = eVar12.E0[i7];
                    while (eVar13 != null && eVar13.Q() == i17) {
                        eVar13 = eVar13.E0[i7];
                    }
                    if (eVar12 == eVar3 || eVar12 == eVar4 || eVar13 == null) {
                        eVar11 = eVar11;
                        i5 = 8;
                    } else {
                        e eVar14 = eVar13 == eVar4 ? null : eVar13;
                        d dVar16 = eVar12.W[i3];
                        b.e.a.i iVar12 = dVar16.f2809i;
                        d dVar17 = dVar16.f2806f;
                        if (dVar17 != null) {
                            b.e.a.i iVar13 = dVar17.f2809i;
                        }
                        int i19 = i3 + 1;
                        b.e.a.i iVar14 = eVar11.W[i19].f2809i;
                        int iE2 = dVar16.e();
                        int iE3 = eVar12.W[i19].e();
                        if (eVar14 != null) {
                            dVar2 = eVar14.W[i3];
                            b.e.a.i iVar15 = dVar2.f2809i;
                            d dVar18 = dVar2.f2806f;
                            iVar2 = dVar18 != null ? dVar18.f2809i : null;
                            iVar = iVar15;
                        } else {
                            dVar2 = eVar4.W[i3];
                            iVar = dVar2 != null ? dVar2.f2809i : null;
                            iVar2 = eVar12.W[i19].f2809i;
                        }
                        if (dVar2 != null) {
                            iE3 += dVar2.e();
                        }
                        int i20 = iE3;
                        int iE4 = eVar11.W[i19].e() + iE2;
                        int i21 = z9 ? 8 : 4;
                        if (iVar12 == null || iVar14 == null || iVar == null || iVar2 == null) {
                            i5 = 8;
                        } else {
                            i5 = 8;
                            dVar.c(iVar12, iVar14, iE4, 0.5f, iVar, iVar2, i20, i21);
                        }
                        eVar13 = eVar14;
                    }
                    eVar11 = eVar12.Q() != i5 ? eVar12 : eVar11;
                    i7 = i2;
                    eVar12 = eVar13;
                    i17 = 8;
                }
                d dVar19 = eVar3.W[i3];
                d dVar20 = eVar8.W[i3].f2806f;
                int i22 = i3 + 1;
                d dVar21 = eVar4.W[i22];
                d dVar22 = eVar2.W[i22].f2806f;
                if (dVar20 == null) {
                    i4 = 5;
                } else if (eVar3 != eVar4) {
                    i4 = 5;
                    dVar.e(dVar19.f2809i, dVar20.f2809i, dVar19.e(), 5);
                } else {
                    i4 = 5;
                    if (dVar22 != null) {
                        dVar.c(dVar19.f2809i, dVar20.f2809i, dVar19.e(), 0.5f, dVar21.f2809i, dVar22.f2809i, dVar21.e(), 5);
                    }
                }
                if (dVar22 != null && eVar3 != eVar4) {
                    dVar.e(dVar21.f2809i, dVar22.f2809i, -dVar21.e(), i4);
                }
            }
        } else {
            int i23 = cVar.j;
            boolean z10 = i23 > 0 && cVar.f2800i == i23;
            e eVar15 = eVar3;
            e eVar16 = eVar15;
            while (eVar16 != null) {
                e eVar17 = eVar16.E0[i7];
                while (eVar17 != null && eVar17.Q() == 8) {
                    eVar17 = eVar17.E0[i7];
                }
                if (eVar17 != null || eVar16 == eVar4) {
                    d dVar23 = eVar16.W[i3];
                    b.e.a.i iVar16 = dVar23.f2809i;
                    d dVar24 = dVar23.f2806f;
                    b.e.a.i iVar17 = dVar24 != null ? dVar24.f2809i : null;
                    if (eVar15 != eVar16) {
                        iVar17 = eVar15.W[i3 + 1].f2809i;
                    } else if (eVar16 == eVar3) {
                        d[] dVarArr8 = eVar8.W;
                        iVar17 = dVarArr8[i3].f2806f != null ? dVarArr8[i3].f2806f.f2809i : null;
                    }
                    int iE5 = dVar23.e();
                    int i24 = i3 + 1;
                    int iE6 = eVar16.W[i24].e();
                    if (eVar17 != null) {
                        dVar3 = eVar17.W[i3];
                        iVar3 = dVar3.f2809i;
                    } else {
                        dVar3 = eVar2.W[i24].f2806f;
                        if (dVar3 != null) {
                            iVar3 = dVar3.f2809i;
                        } else {
                            iVar3 = null;
                        }
                        b.e.a.i iVar18 = eVar16.W[i24].f2809i;
                        if (dVar3 != null) {
                            iE6 += dVar3.e();
                        }
                        int iE7 = iE5 + eVar15.W[i24].e();
                        if (iVar16 == null && iVar17 != null && iVar3 != null && iVar18 != null) {
                            if (eVar16 == eVar3) {
                                iE7 = eVar3.W[i3].e();
                            }
                            eVar17 = eVar17;
                            dVar.c(iVar16, iVar17, iE7, 0.5f, iVar3, iVar18, eVar16 == eVar4 ? eVar4.W[i24].e() : iE6, z10 ? 8 : 5);
                        }
                        if (eVar16.Q() != 8) {
                            eVar16 = eVar15;
                        }
                        eVar15 = eVar16;
                        eVar16 = eVar17;
                    }
                    b.e.a.i iVar19 = eVar16.W[i24].f2809i;
                    if (dVar3 != null) {
                        iE6 += dVar3.e();
                    }
                    int iE8 = iE5 + eVar15.W[i24].e();
                    if (iVar16 == null) {
                    }
                }
                if (eVar16.Q() != 8) {
                    eVar16 = eVar15;
                }
                eVar15 = eVar16;
                eVar16 = eVar17;
            }
        }
        if ((!z8 && !z2) || eVar3 == null || eVar3 == eVar4) {
            return;
        }
        d[] dVarArr9 = eVar3.W;
        d dVar25 = dVarArr9[i3];
        if (eVar4 == null) {
            eVar4 = eVar3;
        }
        int i25 = i3 + 1;
        d dVar26 = eVar4.W[i25];
        d dVar27 = dVar25.f2806f;
        b.e.a.i iVar20 = dVar27 != null ? dVar27.f2809i : null;
        d dVar28 = dVar26.f2806f;
        if (dVar28 != null) {
            iVar4 = dVar28.f2809i;
        } else {
            r5 = 0;
        }
        if (eVar2 != eVar4) {
            d dVar29 = eVar2.W[i25].f2806f;
            if (dVar29 != null) {
                r5 = iVar4;
                obj = dVar29.f2809i;
            }
            r5 = iVar4;
            r5 = obj;
        }
        if (eVar3 == eVar4) {
            dVar25 = dVarArr9[i3];
            dVar26 = dVarArr9[i25];
        }
        if (iVar20 == null || r5 == 0) {
            return;
        }
        dVar.c(dVar25.f2809i, iVar20, dVar25.e(), 0.5f, r5, dVar26.f2809i, eVar4.W[i25].e(), 5);
    }

    public static void b(f fVar, b.e.a.d dVar, ArrayList<e> arrayList, int i2) {
        c[] cVarArr;
        int i3;
        int i4;
        if (i2 == 0) {
            i3 = fVar.V0;
            cVarArr = fVar.Y0;
            i4 = 0;
        } else {
            int i5 = fVar.W0;
            cVarArr = fVar.X0;
            i3 = i5;
            i4 = 2;
        }
        for (int i6 = 0; i6 < i3; i6++) {
            c cVar = cVarArr[i6];
            cVar.a();
            if (arrayList == null || arrayList.contains(cVar.f2792a)) {
                a(fVar, dVar, i2, i4, cVar);
            }
        }
    }
}
