.class public Lcom/e39/ak/e39ibus/app/b1/b;
.super Ljava/lang/Object;
.source "CodingDataGM.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/e39/ak/e39ibus/app/b1/b$c;
    }
.end annotation


# static fields
.field public static a:Z = false

.field static b:I = -0x1


# instance fields
.field A:Z

.field A0:Z

.field B:Z

.field B0:Z

.field C:Z

.field C0:Z

.field D:Z

.field D0:Z

.field E:Z

.field E0:Z

.field F:Z

.field F0:Z

.field G:I

.field G0:Z

.field H:Z

.field H0:Z

.field I:Z

.field I0:Z

.field J:Z

.field J0:Z

.field K:Z

.field K0:Z

.field L:Z

.field L0:Z

.field M:Z

.field M0:Z

.field N:Z

.field N0:Z

.field O:Z

.field O0:Z

.field P:Z

.field P0:Z

.field Q:Z

.field Q0:Z

.field R:Z

.field R0:I

.field S:Z

.field S0:I

.field T:Z

.field T0:Z

.field U:Z

.field U0:Z

.field V:Z

.field V0:Z

.field W:Z

.field W0:Z

.field X:Z

.field X0:Z

.field Y:Z

.field Y0:Z

.field Z:Z

.field Z0:Z

.field a0:Z

.field a1:Z

.field b0:Z

.field b1:Z

.field final c:Ljava/lang/String;

.field c0:Z

.field c1:Z

.field final d:Ljava/lang/String;

.field d0:Z

.field d1:Z

.field e:Landroid/content/Context;

.field e0:Z

.field e1:Z

.field f:Lcom/e39/ak/e39ibus/app/b1/b$c;

.field f0:Z

.field f1:Z

.field g:Lcom/e39/ak/e39ibus/app/b1/d;

.field g0:Z

.field g1:Z

.field h:I

.field h0:Z

.field h1:Z

.field public i:Ljava/lang/String;

.field i0:Z

.field i1:I

.field public j:I

.field j0:Z

.field j1:I

.field k:Z

.field k0:Z

.field k1:I

.field l:Z

.field l0:Z

.field l1:I

.field m:Z

.field m0:Z

.field m1:Z

.field n:Z

.field n0:Z

.field n1:Z

.field o:Z

.field o0:Z

.field o1:Z

.field p:Z

.field p0:Z

.field p1:Z

.field q:Z

.field q0:Z

.field q1:Z

.field r:Z

.field r0:I

.field r1:Z

.field s:Z

.field s0:Z

.field s1:I

.field t:Z

.field t0:Z

.field t1:I

.field u:Z

.field u0:Z

.field u1:I

.field v:Z

.field v0:Z

.field v1:Ljava/lang/StringBuilder;

.field w:Z

.field w0:Z

.field w1:Z

.field x:Z

.field x0:Z

.field x1:I

.field y:Z

.field y0:Z

.field y1:Lcom/e39/ak/e39ibus/app/e1;

.field z:Z

.field z0:Z


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "GM_CODING_DATA_BACKUP"

    .line 2
    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/b1/b;->c:Ljava/lang/String;

    const-string v0, "GM_LAST_CODING_DATA"

    .line 3
    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/b1/b;->d:Ljava/lang/String;

    const/4 v0, 0x1

    .line 4
    iput v0, p0, Lcom/e39/ak/e39ibus/app/b1/b;->h:I

    const-string v0, ""

    .line 5
    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/b1/b;->i:Ljava/lang/String;

    const/4 v0, 0x0

    .line 6
    iput v0, p0, Lcom/e39/ak/e39ibus/app/b1/b;->j:I

    .line 7
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b1/b;->k:Z

    .line 8
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b1/b;->l:Z

    .line 9
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b1/b;->m:Z

    .line 10
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b1/b;->n:Z

    .line 11
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b1/b;->o:Z

    .line 12
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b1/b;->p:Z

    .line 13
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b1/b;->q:Z

    .line 14
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b1/b;->r:Z

    .line 15
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b1/b;->s:Z

    .line 16
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b1/b;->t:Z

    .line 17
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b1/b;->u:Z

    .line 18
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b1/b;->v:Z

    .line 19
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b1/b;->w:Z

    .line 20
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b1/b;->x:Z

    .line 21
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b1/b;->y:Z

    .line 22
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b1/b;->z:Z

    .line 23
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b1/b;->A:Z

    .line 24
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b1/b;->B:Z

    .line 25
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b1/b;->C:Z

    .line 26
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b1/b;->D:Z

    .line 27
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b1/b;->E:Z

    .line 28
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b1/b;->F:Z

    .line 29
    iput v0, p0, Lcom/e39/ak/e39ibus/app/b1/b;->G:I

    .line 30
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b1/b;->H:Z

    .line 31
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b1/b;->I:Z

    .line 32
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b1/b;->J:Z

    .line 33
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b1/b;->K:Z

    .line 34
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b1/b;->L:Z

    .line 35
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b1/b;->M:Z

    .line 36
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b1/b;->N:Z

    .line 37
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b1/b;->O:Z

    .line 38
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b1/b;->P:Z

    .line 39
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b1/b;->Q:Z

    .line 40
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b1/b;->R:Z

    .line 41
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b1/b;->S:Z

    .line 42
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b1/b;->T:Z

    .line 43
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b1/b;->U:Z

    .line 44
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b1/b;->V:Z

    .line 45
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b1/b;->W:Z

    .line 46
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b1/b;->X:Z

    .line 47
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b1/b;->Y:Z

    .line 48
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b1/b;->Z:Z

    .line 49
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b1/b;->a0:Z

    .line 50
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b1/b;->b0:Z

    .line 51
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b1/b;->c0:Z

    .line 52
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b1/b;->d0:Z

    .line 53
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b1/b;->e0:Z

    .line 54
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b1/b;->f0:Z

    .line 55
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b1/b;->g0:Z

    .line 56
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b1/b;->h0:Z

    .line 57
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b1/b;->i0:Z

    .line 58
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b1/b;->j0:Z

    .line 59
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b1/b;->k0:Z

    .line 60
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b1/b;->l0:Z

    .line 61
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b1/b;->m0:Z

    .line 62
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b1/b;->n0:Z

    .line 63
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b1/b;->o0:Z

    .line 64
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b1/b;->p0:Z

    .line 65
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b1/b;->q0:Z

    .line 66
    iput v0, p0, Lcom/e39/ak/e39ibus/app/b1/b;->r0:I

    .line 67
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b1/b;->s0:Z

    .line 68
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b1/b;->t0:Z

    .line 69
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b1/b;->u0:Z

    .line 70
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b1/b;->v0:Z

    .line 71
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b1/b;->w0:Z

    .line 72
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b1/b;->x0:Z

    .line 73
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b1/b;->y0:Z

    .line 74
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b1/b;->z0:Z

    .line 75
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b1/b;->A0:Z

    .line 76
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b1/b;->B0:Z

    .line 77
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b1/b;->C0:Z

    .line 78
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b1/b;->D0:Z

    .line 79
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b1/b;->E0:Z

    .line 80
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b1/b;->F0:Z

    .line 81
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b1/b;->G0:Z

    .line 82
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b1/b;->H0:Z

    .line 83
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b1/b;->I0:Z

    .line 84
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b1/b;->J0:Z

    .line 85
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b1/b;->K0:Z

    .line 86
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b1/b;->L0:Z

    .line 87
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b1/b;->M0:Z

    .line 88
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b1/b;->N0:Z

    .line 89
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b1/b;->O0:Z

    .line 90
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b1/b;->P0:Z

    .line 91
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b1/b;->Q0:Z

    const/4 v1, 0x3

    .line 92
    iput v1, p0, Lcom/e39/ak/e39ibus/app/b1/b;->R0:I

    const/16 v1, 0x80

    .line 93
    iput v1, p0, Lcom/e39/ak/e39ibus/app/b1/b;->S0:I

    .line 94
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b1/b;->T0:Z

    .line 95
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b1/b;->U0:Z

    .line 96
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b1/b;->V0:Z

    .line 97
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b1/b;->W0:Z

    .line 98
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b1/b;->X0:Z

    .line 99
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b1/b;->Y0:Z

    .line 100
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b1/b;->Z0:Z

    .line 101
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b1/b;->a1:Z

    .line 102
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b1/b;->b1:Z

    .line 103
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b1/b;->c1:Z

    .line 104
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b1/b;->d1:Z

    .line 105
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b1/b;->e1:Z

    .line 106
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b1/b;->f1:Z

    .line 107
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b1/b;->g1:Z

    .line 108
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b1/b;->h1:Z

    .line 109
    iput v0, p0, Lcom/e39/ak/e39ibus/app/b1/b;->i1:I

    const/16 v1, 0xff

    .line 110
    iput v1, p0, Lcom/e39/ak/e39ibus/app/b1/b;->j1:I

    .line 111
    iput v0, p0, Lcom/e39/ak/e39ibus/app/b1/b;->k1:I

    .line 112
    iput v0, p0, Lcom/e39/ak/e39ibus/app/b1/b;->l1:I

    .line 113
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b1/b;->m1:Z

    .line 114
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b1/b;->n1:Z

    .line 115
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b1/b;->o1:Z

    .line 116
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b1/b;->p1:Z

    .line 117
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b1/b;->q1:Z

    .line 118
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b1/b;->r1:Z

    .line 119
    iput v0, p0, Lcom/e39/ak/e39ibus/app/b1/b;->s1:I

    .line 120
    iput v0, p0, Lcom/e39/ak/e39ibus/app/b1/b;->t1:I

    .line 121
    iput v0, p0, Lcom/e39/ak/e39ibus/app/b1/b;->u1:I

    .line 122
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iput-object v1, p0, Lcom/e39/ak/e39ibus/app/b1/b;->v1:Ljava/lang/StringBuilder;

    .line 123
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b1/b;->w1:Z

    .line 124
    iput v0, p0, Lcom/e39/ak/e39ibus/app/b1/b;->x1:I

    .line 125
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/b1/b;->e:Landroid/content/Context;

    .line 126
    new-instance p1, Lcom/e39/ak/e39ibus/app/e1;

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/b1/b;->e:Landroid/content/Context;

    invoke-direct {p1, v0}, Lcom/e39/ak/e39ibus/app/e1;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/b1/b;->y1:Lcom/e39/ak/e39ibus/app/e1;

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/String;)V
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/b1/b;->y1:Lcom/e39/ak/e39ibus/app/e1;

    invoke-virtual {v0, p1}, Lcom/e39/ak/e39ibus/app/e1;->c(Ljava/lang/String;)V

    return-void
.end method

.method b()V
    .locals 3

    .line 1
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/b1/b;->e:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 2
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/b1/b;->e:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f12003f

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 3
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/b1/b;->e:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f120040

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 4
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/b1/b;->e:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f12058f

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/e39/ak/e39ibus/app/b1/b$a;

    invoke-direct {v2, p0}, Lcom/e39/ak/e39ibus/app/b1/b$a;-><init>(Lcom/e39/ak/e39ibus/app/b1/b;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 5
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/b1/b;->e:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f12058e

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/e39/ak/e39ibus/app/b1/b$b;

    invoke-direct {v2, p0}, Lcom/e39/ak/e39ibus/app/b1/b$b;-><init>(Lcom/e39/ak/e39ibus/app/b1/b;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 6
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method c([I)Lcom/e39/ak/e39ibus/app/b1/d;
    .locals 8

    const/4 v0, 0x4

    .line 1
    :try_start_0
    array-length v1, p1

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    invoke-static {p1, v0, v1}, Ljava/util/Arrays;->copyOfRange([III)[I

    .line 2
    sget v0, Lcom/e39/ak/e39ibus/app/b1/b;->b:I
    :try_end_0
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_0

    const-string v1, ""

    const/4 v3, 0x0

    if-gez v0, :cond_2

    move-object v4, v1

    const/4 v0, 0x0

    .line 3
    :goto_0
    :try_start_1
    array-length v5, p1

    if-ge v0, v5, :cond_1

    .line 4
    aget v5, p1, v0

    invoke-static {v5}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v5

    .line 5
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v6

    if-ne v6, v2, :cond_0

    .line 6
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "0"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 7
    :cond_0
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 8
    :cond_1
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/b1/b;->v1:Ljava/lang/StringBuilder;

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 9
    :cond_2
    sput v3, Lcom/e39/ak/e39ibus/app/b1/b;->b:I

    .line 10
    new-instance p1, Lcom/e39/ak/e39ibus/app/b1/d;

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/b1/b;->i:Ljava/lang/String;

    iget v2, p0, Lcom/e39/ak/e39ibus/app/b1/b;->j:I

    iget-object v4, p0, Lcom/e39/ak/e39ibus/app/b1/b;->e:Landroid/content/Context;

    invoke-direct {p1, v0, v2, v4}, Lcom/e39/ak/e39ibus/app/b1/d;-><init>(Ljava/lang/String;ILandroid/content/Context;)V

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/b1/b;->g:Lcom/e39/ak/e39ibus/app/b1/d;

    .line 11
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/b1/b;->i:Ljava/lang/String;

    const-string v0, "GM"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 12
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/b1/b;->g:Lcom/e39/ak/e39ibus/app/b1/d;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/b1/d;->b:Ljava/util/ArrayList;

    .line 13
    :cond_3
    iget p1, p0, Lcom/e39/ak/e39ibus/app/b1/b;->j:I

    if-ltz p1, :cond_4

    const/16 v0, 0xa

    if-gt p1, v0, :cond_4

    .line 14
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/b1/b;->v1:Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/b1/b;->e:Landroid/content/Context;

    const-string v2, "GM_LAST_CODING_DATA"

    invoke-virtual {p0, p1, v0, v2}, Lcom/e39/ak/e39ibus/app/b1/b;->g(Ljava/lang/String;Landroid/content/Context;Ljava/lang/String;)V

    .line 15
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/b1/b;->v1:Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    invoke-virtual {p1, v3, v0}, Ljava/lang/StringBuilder;->delete(II)Ljava/lang/StringBuilder;

    const/4 p1, -0x1

    .line 16
    sput p1, Lcom/e39/ak/e39ibus/app/b1/b;->b:I

    .line 17
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/b1/b;->e:Landroid/content/Context;

    const-string v0, "GM_CODING_DATA_BACKUP"

    invoke-virtual {p0, p1, v0}, Lcom/e39/ak/e39ibus/app/b1/b;->f(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 18
    invoke-static {p1, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4

    .line 19
    invoke-virtual {p0}, Lcom/e39/ak/e39ibus/app/b1/b;->b()V

    .line 20
    :cond_4
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/b1/b;->g:Lcom/e39/ak/e39ibus/app/b1/d;
    :try_end_1
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_1 .. :try_end_1} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    .line 21
    invoke-virtual {p1}, Ljava/lang/ArrayIndexOutOfBoundsException;->printStackTrace()V

    const/4 p1, 0x0

    return-object p1
.end method

.method public d([I)Lcom/e39/ak/e39ibus/app/b1/d;
    .locals 0

    .line 1
    invoke-virtual {p0, p1}, Lcom/e39/ak/e39ibus/app/b1/b;->c([I)Lcom/e39/ak/e39ibus/app/b1/d;

    move-result-object p1

    return-object p1
.end method

.method e(I)[I
    .locals 5

    const/4 v0, 0x6

    new-array v0, v0, [I

    const/16 v1, 0x3f

    const/4 v2, 0x0

    aput v1, v0, v2

    const/4 v1, 0x1

    const/4 v3, 0x4

    aput v3, v0, v1

    const/4 v1, 0x2

    aput v2, v0, v1

    const/4 v1, 0x3

    const/16 v4, 0x8

    aput v4, v0, v1

    aput p1, v0, v3

    const/4 p1, 0x5

    aput v2, v0, p1

    .line 1
    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/o1;->l0([I)[I

    move-result-object p1

    return-object p1
.end method

.method public f(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 1
    :try_start_0
    invoke-virtual {p1, p2}, Landroid/content/Context;->openFileInput(Ljava/lang/String;)Ljava/io/FileInputStream;

    move-result-object p1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 2
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    const/4 p1, 0x0

    .line 3
    :goto_0
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz p1, :cond_0

    .line 4
    new-instance v0, Ljava/io/InputStreamReader;

    invoke-direct {v0, p1}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    .line 5
    new-instance p1, Ljava/io/BufferedReader;

    invoke-direct {p1, v0}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 6
    :goto_1
    :try_start_1
    invoke-virtual {p1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 7
    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "/"

    .line 8
    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception p1

    .line 9
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    .line 10
    :cond_0
    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public g(Ljava/lang/String;Landroid/content/Context;Ljava/lang/String;)V
    .locals 6

    :try_start_0
    const-string v0, "/"

    .line 1
    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 3
    :goto_0
    array-length v3, p1

    if-ge v2, v3, :cond_1

    .line 4
    aget-object v3, p1, v2

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    const/16 v4, 0x8

    if-le v3, v4, :cond_0

    .line 5
    aget-object v3, p1, v2

    aget-object v5, p1, v2

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    add-int/lit8 v5, v5, -0x2

    invoke-virtual {v3, v4, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "\n"

    .line 6
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 7
    :cond_1
    new-instance p1, Ljava/io/OutputStreamWriter;

    invoke-virtual {p2, p3, v1}, Landroid/content/Context;->openFileOutput(Ljava/lang/String;I)Ljava/io/FileOutputStream;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/io/OutputStreamWriter;-><init>(Ljava/io/OutputStream;)V

    .line 8
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/io/OutputStreamWriter;->write(Ljava/lang/String;)V

    .line 9
    invoke-virtual {p1}, Ljava/io/OutputStreamWriter;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/StringIndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception p1

    goto :goto_1

    :catch_1
    move-exception p1

    .line 10
    :goto_1
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 11
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/b1/b;->e:Landroid/content/Context;

    const p2, 0x7f120111

    invoke-virtual {p1, p2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/e39/ak/e39ibus/app/b1/b;->a(Ljava/lang/String;)V

    :goto_2
    return-void
.end method

.method public h()V
    .locals 2

    const/4 v0, 0x0

    .line 1
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b1/b;->g1:Z

    .line 2
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b1/b;->h1:Z

    .line 3
    iput v0, p0, Lcom/e39/ak/e39ibus/app/b1/b;->i1:I

    .line 4
    iput v0, p0, Lcom/e39/ak/e39ibus/app/b1/b;->j1:I

    .line 5
    iput v0, p0, Lcom/e39/ak/e39ibus/app/b1/b;->k1:I

    .line 6
    iput v0, p0, Lcom/e39/ak/e39ibus/app/b1/b;->l1:I

    .line 7
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b1/b;->m1:Z

    .line 8
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b1/b;->n1:Z

    .line 9
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b1/b;->o1:Z

    .line 10
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b1/b;->p1:Z

    .line 11
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b1/b;->q1:Z

    .line 12
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b1/b;->r1:Z

    .line 13
    iput v0, p0, Lcom/e39/ak/e39ibus/app/b1/b;->s1:I

    .line 14
    iput v0, p0, Lcom/e39/ak/e39ibus/app/b1/b;->t1:I

    const/4 v0, -0x1

    .line 15
    sput v0, Lcom/e39/ak/e39ibus/app/b1/b;->b:I

    .line 16
    new-instance v0, Lcom/e39/ak/e39ibus/app/b1/b$c;

    invoke-direct {v0, p0}, Lcom/e39/ak/e39ibus/app/b1/b$c;-><init>(Lcom/e39/ak/e39ibus/app/b1/b;)V

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/b1/b;->f:Lcom/e39/ak/e39ibus/app/b1/b$c;

    const/4 v1, 0x1

    .line 17
    sput-boolean v1, Lcom/e39/ak/e39ibus/app/c1;->d0:Z

    .line 18
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method
