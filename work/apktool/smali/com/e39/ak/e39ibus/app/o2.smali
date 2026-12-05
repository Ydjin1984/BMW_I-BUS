.class public Lcom/e39/ak/e39ibus/app/o2;
.super Ljava/lang/Object;
.source "PDCView.java"


# instance fields
.field A:Landroid/widget/ImageView;

.field B:Landroid/widget/ImageView;

.field C:Landroid/widget/ImageView;

.field D:Landroid/widget/ImageView;

.field E:Landroid/widget/ImageView;

.field F:Landroid/widget/ImageView;

.field G:Landroid/widget/ImageView;

.field H:Landroid/widget/ImageView;

.field I:Landroid/widget/ImageView;

.field J:Landroid/widget/ImageView;

.field K:Landroid/widget/ImageView;

.field L:Landroid/widget/ImageView;

.field M:Landroid/widget/ImageView;

.field N:Landroid/widget/ImageView;

.field O:Landroid/widget/ImageView;

.field P:Landroid/widget/ImageView;

.field Q:Landroid/widget/ImageView;

.field R:Landroid/widget/ImageView;

.field S:Landroid/widget/ImageView;

.field T:Landroid/widget/ImageView;

.field U:Landroid/widget/TextView;

.field V:Landroid/widget/TextView;

.field final a:I

.field final b:I

.field final c:I

.field final d:I

.field final e:I

.field f:Landroid/view/View;

.field g:Landroid/widget/ImageView;

.field h:Landroid/widget/ImageView;

.field i:Landroid/widget/ImageView;

.field j:Landroid/widget/ImageView;

.field k:Landroid/widget/ImageView;

.field l:Landroid/widget/ImageView;

.field m:Landroid/widget/ImageView;

.field n:Landroid/widget/ImageView;

.field o:Landroid/widget/ImageView;

.field p:Landroid/widget/ImageView;

.field q:Landroid/widget/ImageView;

.field r:Landroid/widget/ImageView;

.field s:Landroid/widget/ImageView;

.field t:Landroid/widget/ImageView;

.field u:Landroid/widget/ImageView;

.field v:Landroid/widget/ImageView;

.field w:Landroid/widget/ImageView;

.field x:Landroid/widget/ImageView;

.field y:Landroid/widget/ImageView;

.field z:Landroid/widget/ImageView;


# direct methods
.method public constructor <init>(Landroid/view/LayoutInflater;)V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0xfa

    .line 2
    iput v0, p0, Lcom/e39/ak/e39ibus/app/o2;->a:I

    const/16 v0, 0x64

    iput v0, p0, Lcom/e39/ak/e39ibus/app/o2;->b:I

    const/16 v0, 0x46

    iput v0, p0, Lcom/e39/ak/e39ibus/app/o2;->c:I

    const/16 v0, 0x28

    iput v0, p0, Lcom/e39/ak/e39ibus/app/o2;->d:I

    const/16 v0, 0x14

    iput v0, p0, Lcom/e39/ak/e39ibus/app/o2;->e:I

    const v0, 0x7f0c00be

    const/4 v1, 0x0

    .line 3
    invoke-virtual {p1, v0, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/o2;->f:Landroid/view/View;

    .line 4
    invoke-virtual {p0, p1}, Lcom/e39/ak/e39ibus/app/o2;->d(Landroid/view/View;)V

    return-void
.end method


# virtual methods
.method public a([I)Z
    .locals 16

    move-object/from16 v0, p0

    const/4 v1, 0x5

    const/4 v2, 0x0

    const/4 v3, 0x5

    const/4 v4, 0x0

    :goto_0
    const/16 v5, 0xc

    const/16 v6, 0xff

    if-gt v3, v5, :cond_1

    .line 1
    aget v5, p1, v3

    if-ge v5, v6, :cond_0

    const/4 v4, 0x1

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 2
    :cond_1
    aget v3, p1, v1

    const/16 v7, 0x8

    const/4 v8, 0x7

    const/4 v9, 0x6

    const/16 v10, 0x14

    const/16 v11, 0x28

    const/16 v12, 0x46

    const/16 v13, 0x64

    const/16 v14, 0xfa

    const/4 v15, 0x4

    if-le v3, v6, :cond_2

    aget v3, p1, v9

    if-le v3, v6, :cond_2

    aget v3, p1, v8

    if-le v3, v6, :cond_2

    aget v3, p1, v7

    if-gt v3, v6, :cond_17

    .line 3
    :cond_2
    aget v3, p1, v1

    if-ge v3, v14, :cond_3

    .line 4
    iget-object v3, v0, Lcom/e39/ak/e39ibus/app/o2;->Q:Landroid/widget/ImageView;

    invoke-virtual {v3, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_1

    .line 5
    :cond_3
    iget-object v3, v0, Lcom/e39/ak/e39ibus/app/o2;->Q:Landroid/widget/ImageView;

    invoke-virtual {v3, v15}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 6
    :goto_1
    aget v3, p1, v9

    if-ge v3, v14, :cond_4

    .line 7
    iget-object v3, v0, Lcom/e39/ak/e39ibus/app/o2;->R:Landroid/widget/ImageView;

    invoke-virtual {v3, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_2

    .line 8
    :cond_4
    iget-object v3, v0, Lcom/e39/ak/e39ibus/app/o2;->R:Landroid/widget/ImageView;

    invoke-virtual {v3, v15}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 9
    :goto_2
    aget v3, p1, v8

    if-ge v3, v14, :cond_5

    .line 10
    iget-object v3, v0, Lcom/e39/ak/e39ibus/app/o2;->S:Landroid/widget/ImageView;

    invoke-virtual {v3, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_3

    .line 11
    :cond_5
    iget-object v3, v0, Lcom/e39/ak/e39ibus/app/o2;->S:Landroid/widget/ImageView;

    invoke-virtual {v3, v15}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 12
    :goto_3
    aget v3, p1, v7

    if-ge v3, v14, :cond_6

    .line 13
    iget-object v3, v0, Lcom/e39/ak/e39ibus/app/o2;->T:Landroid/widget/ImageView;

    invoke-virtual {v3, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_4

    .line 14
    :cond_6
    iget-object v3, v0, Lcom/e39/ak/e39ibus/app/o2;->T:Landroid/widget/ImageView;

    invoke-virtual {v3, v15}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 15
    :goto_4
    aget v3, p1, v1

    if-gt v3, v13, :cond_7

    .line 16
    iget-object v3, v0, Lcom/e39/ak/e39ibus/app/o2;->o:Landroid/widget/ImageView;

    invoke-virtual {v3, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_5

    .line 17
    :cond_7
    iget-object v3, v0, Lcom/e39/ak/e39ibus/app/o2;->o:Landroid/widget/ImageView;

    invoke-virtual {v3, v15}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 18
    :goto_5
    aget v3, p1, v9

    if-gt v3, v13, :cond_8

    .line 19
    iget-object v3, v0, Lcom/e39/ak/e39ibus/app/o2;->p:Landroid/widget/ImageView;

    invoke-virtual {v3, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_6

    .line 20
    :cond_8
    iget-object v3, v0, Lcom/e39/ak/e39ibus/app/o2;->p:Landroid/widget/ImageView;

    invoke-virtual {v3, v15}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 21
    :goto_6
    aget v3, p1, v8

    if-gt v3, v13, :cond_9

    .line 22
    iget-object v3, v0, Lcom/e39/ak/e39ibus/app/o2;->q:Landroid/widget/ImageView;

    invoke-virtual {v3, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_7

    .line 23
    :cond_9
    iget-object v3, v0, Lcom/e39/ak/e39ibus/app/o2;->q:Landroid/widget/ImageView;

    invoke-virtual {v3, v15}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 24
    :goto_7
    aget v3, p1, v7

    if-gt v3, v13, :cond_a

    .line 25
    iget-object v3, v0, Lcom/e39/ak/e39ibus/app/o2;->r:Landroid/widget/ImageView;

    invoke-virtual {v3, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_8

    .line 26
    :cond_a
    iget-object v3, v0, Lcom/e39/ak/e39ibus/app/o2;->r:Landroid/widget/ImageView;

    invoke-virtual {v3, v15}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 27
    :goto_8
    aget v3, p1, v1

    if-gt v3, v12, :cond_b

    .line 28
    iget-object v3, v0, Lcom/e39/ak/e39ibus/app/o2;->I:Landroid/widget/ImageView;

    invoke-virtual {v3, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_9

    .line 29
    :cond_b
    iget-object v3, v0, Lcom/e39/ak/e39ibus/app/o2;->I:Landroid/widget/ImageView;

    invoke-virtual {v3, v15}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 30
    :goto_9
    aget v3, p1, v9

    if-gt v3, v12, :cond_c

    .line 31
    iget-object v3, v0, Lcom/e39/ak/e39ibus/app/o2;->J:Landroid/widget/ImageView;

    invoke-virtual {v3, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_a

    .line 32
    :cond_c
    iget-object v3, v0, Lcom/e39/ak/e39ibus/app/o2;->J:Landroid/widget/ImageView;

    invoke-virtual {v3, v15}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 33
    :goto_a
    aget v3, p1, v8

    if-gt v3, v12, :cond_d

    .line 34
    iget-object v3, v0, Lcom/e39/ak/e39ibus/app/o2;->K:Landroid/widget/ImageView;

    invoke-virtual {v3, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_b

    .line 35
    :cond_d
    iget-object v3, v0, Lcom/e39/ak/e39ibus/app/o2;->K:Landroid/widget/ImageView;

    invoke-virtual {v3, v15}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 36
    :goto_b
    aget v3, p1, v7

    if-gt v3, v12, :cond_e

    .line 37
    iget-object v3, v0, Lcom/e39/ak/e39ibus/app/o2;->L:Landroid/widget/ImageView;

    invoke-virtual {v3, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_c

    .line 38
    :cond_e
    iget-object v3, v0, Lcom/e39/ak/e39ibus/app/o2;->L:Landroid/widget/ImageView;

    invoke-virtual {v3, v15}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 39
    :goto_c
    aget v3, p1, v1

    if-gt v3, v11, :cond_f

    .line 40
    iget-object v3, v0, Lcom/e39/ak/e39ibus/app/o2;->w:Landroid/widget/ImageView;

    invoke-virtual {v3, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_d

    .line 41
    :cond_f
    iget-object v3, v0, Lcom/e39/ak/e39ibus/app/o2;->w:Landroid/widget/ImageView;

    invoke-virtual {v3, v15}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 42
    :goto_d
    aget v3, p1, v9

    if-gt v3, v11, :cond_10

    .line 43
    iget-object v3, v0, Lcom/e39/ak/e39ibus/app/o2;->x:Landroid/widget/ImageView;

    invoke-virtual {v3, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_e

    .line 44
    :cond_10
    iget-object v3, v0, Lcom/e39/ak/e39ibus/app/o2;->x:Landroid/widget/ImageView;

    invoke-virtual {v3, v15}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 45
    :goto_e
    aget v3, p1, v8

    if-gt v3, v11, :cond_11

    .line 46
    iget-object v3, v0, Lcom/e39/ak/e39ibus/app/o2;->y:Landroid/widget/ImageView;

    invoke-virtual {v3, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_f

    .line 47
    :cond_11
    iget-object v3, v0, Lcom/e39/ak/e39ibus/app/o2;->y:Landroid/widget/ImageView;

    invoke-virtual {v3, v15}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 48
    :goto_f
    aget v3, p1, v7

    if-gt v3, v11, :cond_12

    .line 49
    iget-object v3, v0, Lcom/e39/ak/e39ibus/app/o2;->z:Landroid/widget/ImageView;

    invoke-virtual {v3, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_10

    .line 50
    :cond_12
    iget-object v3, v0, Lcom/e39/ak/e39ibus/app/o2;->z:Landroid/widget/ImageView;

    invoke-virtual {v3, v15}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 51
    :goto_10
    aget v1, p1, v1

    if-gt v1, v10, :cond_13

    .line 52
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/o2;->g:Landroid/widget/ImageView;

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_11

    .line 53
    :cond_13
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/o2;->g:Landroid/widget/ImageView;

    invoke-virtual {v1, v15}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 54
    :goto_11
    aget v1, p1, v9

    if-gt v1, v10, :cond_14

    .line 55
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/o2;->h:Landroid/widget/ImageView;

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_12

    .line 56
    :cond_14
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/o2;->h:Landroid/widget/ImageView;

    invoke-virtual {v1, v15}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 57
    :goto_12
    aget v1, p1, v8

    if-gt v1, v10, :cond_15

    .line 58
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/o2;->i:Landroid/widget/ImageView;

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_13

    .line 59
    :cond_15
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/o2;->i:Landroid/widget/ImageView;

    invoke-virtual {v1, v15}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 60
    :goto_13
    aget v1, p1, v7

    if-gt v1, v10, :cond_16

    .line 61
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/o2;->j:Landroid/widget/ImageView;

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_14

    .line 62
    :cond_16
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/o2;->j:Landroid/widget/ImageView;

    invoke-virtual {v1, v15}, Landroid/widget/ImageView;->setVisibility(I)V

    :cond_17
    :goto_14
    const/16 v1, 0x9

    .line 63
    aget v3, p1, v1

    const/16 v7, 0xb

    const/16 v8, 0xa

    if-le v3, v6, :cond_18

    aget v3, p1, v8

    if-le v3, v6, :cond_18

    aget v3, p1, v7

    if-le v3, v6, :cond_18

    aget v3, p1, v5

    if-gt v3, v6, :cond_2d

    .line 64
    :cond_18
    aget v3, p1, v1

    if-ge v3, v14, :cond_19

    .line 65
    iget-object v3, v0, Lcom/e39/ak/e39ibus/app/o2;->M:Landroid/widget/ImageView;

    invoke-virtual {v3, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_15

    .line 66
    :cond_19
    iget-object v3, v0, Lcom/e39/ak/e39ibus/app/o2;->M:Landroid/widget/ImageView;

    invoke-virtual {v3, v15}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 67
    :goto_15
    aget v3, p1, v8

    if-ge v3, v14, :cond_1a

    .line 68
    iget-object v3, v0, Lcom/e39/ak/e39ibus/app/o2;->N:Landroid/widget/ImageView;

    invoke-virtual {v3, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_16

    .line 69
    :cond_1a
    iget-object v3, v0, Lcom/e39/ak/e39ibus/app/o2;->N:Landroid/widget/ImageView;

    invoke-virtual {v3, v15}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 70
    :goto_16
    aget v3, p1, v7

    if-ge v3, v14, :cond_1b

    .line 71
    iget-object v3, v0, Lcom/e39/ak/e39ibus/app/o2;->O:Landroid/widget/ImageView;

    invoke-virtual {v3, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_17

    .line 72
    :cond_1b
    iget-object v3, v0, Lcom/e39/ak/e39ibus/app/o2;->O:Landroid/widget/ImageView;

    invoke-virtual {v3, v15}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 73
    :goto_17
    aget v3, p1, v5

    if-ge v3, v14, :cond_1c

    .line 74
    iget-object v3, v0, Lcom/e39/ak/e39ibus/app/o2;->P:Landroid/widget/ImageView;

    invoke-virtual {v3, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_18

    .line 75
    :cond_1c
    iget-object v3, v0, Lcom/e39/ak/e39ibus/app/o2;->P:Landroid/widget/ImageView;

    invoke-virtual {v3, v15}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 76
    :goto_18
    aget v3, p1, v1

    if-gt v3, v13, :cond_1d

    .line 77
    iget-object v3, v0, Lcom/e39/ak/e39ibus/app/o2;->s:Landroid/widget/ImageView;

    invoke-virtual {v3, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_19

    .line 78
    :cond_1d
    iget-object v3, v0, Lcom/e39/ak/e39ibus/app/o2;->s:Landroid/widget/ImageView;

    invoke-virtual {v3, v15}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 79
    :goto_19
    aget v3, p1, v8

    if-gt v3, v13, :cond_1e

    .line 80
    iget-object v3, v0, Lcom/e39/ak/e39ibus/app/o2;->t:Landroid/widget/ImageView;

    invoke-virtual {v3, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_1a

    .line 81
    :cond_1e
    iget-object v3, v0, Lcom/e39/ak/e39ibus/app/o2;->t:Landroid/widget/ImageView;

    invoke-virtual {v3, v15}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 82
    :goto_1a
    aget v3, p1, v7

    if-gt v3, v13, :cond_1f

    .line 83
    iget-object v3, v0, Lcom/e39/ak/e39ibus/app/o2;->u:Landroid/widget/ImageView;

    invoke-virtual {v3, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_1b

    .line 84
    :cond_1f
    iget-object v3, v0, Lcom/e39/ak/e39ibus/app/o2;->u:Landroid/widget/ImageView;

    invoke-virtual {v3, v15}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 85
    :goto_1b
    aget v3, p1, v5

    if-gt v3, v13, :cond_20

    .line 86
    iget-object v3, v0, Lcom/e39/ak/e39ibus/app/o2;->v:Landroid/widget/ImageView;

    invoke-virtual {v3, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_1c

    .line 87
    :cond_20
    iget-object v3, v0, Lcom/e39/ak/e39ibus/app/o2;->v:Landroid/widget/ImageView;

    invoke-virtual {v3, v15}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 88
    :goto_1c
    aget v3, p1, v1

    if-gt v3, v12, :cond_21

    .line 89
    iget-object v3, v0, Lcom/e39/ak/e39ibus/app/o2;->E:Landroid/widget/ImageView;

    invoke-virtual {v3, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_1d

    .line 90
    :cond_21
    iget-object v3, v0, Lcom/e39/ak/e39ibus/app/o2;->E:Landroid/widget/ImageView;

    invoke-virtual {v3, v15}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 91
    :goto_1d
    aget v3, p1, v8

    if-gt v3, v12, :cond_22

    .line 92
    iget-object v3, v0, Lcom/e39/ak/e39ibus/app/o2;->F:Landroid/widget/ImageView;

    invoke-virtual {v3, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_1e

    .line 93
    :cond_22
    iget-object v3, v0, Lcom/e39/ak/e39ibus/app/o2;->F:Landroid/widget/ImageView;

    invoke-virtual {v3, v15}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 94
    :goto_1e
    aget v3, p1, v7

    if-gt v3, v12, :cond_23

    .line 95
    iget-object v3, v0, Lcom/e39/ak/e39ibus/app/o2;->G:Landroid/widget/ImageView;

    invoke-virtual {v3, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_1f

    .line 96
    :cond_23
    iget-object v3, v0, Lcom/e39/ak/e39ibus/app/o2;->G:Landroid/widget/ImageView;

    invoke-virtual {v3, v15}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 97
    :goto_1f
    aget v3, p1, v5

    if-gt v3, v12, :cond_24

    .line 98
    iget-object v3, v0, Lcom/e39/ak/e39ibus/app/o2;->H:Landroid/widget/ImageView;

    invoke-virtual {v3, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_20

    .line 99
    :cond_24
    iget-object v3, v0, Lcom/e39/ak/e39ibus/app/o2;->H:Landroid/widget/ImageView;

    invoke-virtual {v3, v15}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 100
    :goto_20
    aget v3, p1, v1

    if-gt v3, v11, :cond_25

    .line 101
    iget-object v3, v0, Lcom/e39/ak/e39ibus/app/o2;->A:Landroid/widget/ImageView;

    invoke-virtual {v3, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_21

    .line 102
    :cond_25
    iget-object v3, v0, Lcom/e39/ak/e39ibus/app/o2;->A:Landroid/widget/ImageView;

    invoke-virtual {v3, v15}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 103
    :goto_21
    aget v3, p1, v8

    if-gt v3, v11, :cond_26

    .line 104
    iget-object v3, v0, Lcom/e39/ak/e39ibus/app/o2;->B:Landroid/widget/ImageView;

    invoke-virtual {v3, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_22

    .line 105
    :cond_26
    iget-object v3, v0, Lcom/e39/ak/e39ibus/app/o2;->B:Landroid/widget/ImageView;

    invoke-virtual {v3, v15}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 106
    :goto_22
    aget v3, p1, v7

    if-gt v3, v11, :cond_27

    .line 107
    iget-object v3, v0, Lcom/e39/ak/e39ibus/app/o2;->C:Landroid/widget/ImageView;

    invoke-virtual {v3, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_23

    .line 108
    :cond_27
    iget-object v3, v0, Lcom/e39/ak/e39ibus/app/o2;->C:Landroid/widget/ImageView;

    invoke-virtual {v3, v15}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 109
    :goto_23
    aget v3, p1, v5

    if-gt v3, v11, :cond_28

    .line 110
    iget-object v3, v0, Lcom/e39/ak/e39ibus/app/o2;->D:Landroid/widget/ImageView;

    invoke-virtual {v3, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_24

    .line 111
    :cond_28
    iget-object v3, v0, Lcom/e39/ak/e39ibus/app/o2;->D:Landroid/widget/ImageView;

    invoke-virtual {v3, v15}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 112
    :goto_24
    aget v1, p1, v1

    if-gt v1, v10, :cond_29

    .line 113
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/o2;->k:Landroid/widget/ImageView;

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_25

    .line 114
    :cond_29
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/o2;->k:Landroid/widget/ImageView;

    invoke-virtual {v1, v15}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 115
    :goto_25
    aget v1, p1, v8

    if-gt v1, v10, :cond_2a

    .line 116
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/o2;->l:Landroid/widget/ImageView;

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_26

    .line 117
    :cond_2a
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/o2;->l:Landroid/widget/ImageView;

    invoke-virtual {v1, v15}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 118
    :goto_26
    aget v1, p1, v7

    if-gt v1, v10, :cond_2b

    .line 119
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/o2;->m:Landroid/widget/ImageView;

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_27

    .line 120
    :cond_2b
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/o2;->m:Landroid/widget/ImageView;

    invoke-virtual {v1, v15}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 121
    :goto_27
    aget v1, p1, v5

    if-gt v1, v10, :cond_2c

    .line 122
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/o2;->n:Landroid/widget/ImageView;

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_28

    .line 123
    :cond_2c
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/o2;->n:Landroid/widget/ImageView;

    invoke-virtual {v1, v15}, Landroid/widget/ImageView;->setVisibility(I)V

    :cond_2d
    :goto_28
    return v4
.end method

.method b(Landroid/view/View;)V
    .locals 0

    .line 1
    invoke-static {p1}, Lcom/e39/ak/e39ibus/app/k2;->a(Landroid/view/View;)V

    return-void
.end method

.method public c()Landroid/view/View;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/o2;->f:Landroid/view/View;

    return-object v0
.end method

.method public d(Landroid/view/View;)V
    .locals 3

    const v0, 0x7f090342

    .line 1
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/o2;->g:Landroid/widget/ImageView;

    const v0, 0x7f09033c

    .line 2
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/o2;->h:Landroid/widget/ImageView;

    const v0, 0x7f090340

    .line 3
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/o2;->i:Landroid/widget/ImageView;

    const v0, 0x7f09033e

    .line 4
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/o2;->j:Landroid/widget/ImageView;

    const v0, 0x7f090341

    .line 5
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/o2;->k:Landroid/widget/ImageView;

    const v0, 0x7f09033b

    .line 6
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/o2;->l:Landroid/widget/ImageView;

    const v0, 0x7f09033f

    .line 7
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/o2;->m:Landroid/widget/ImageView;

    const v0, 0x7f09033d

    .line 8
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/o2;->n:Landroid/widget/ImageView;

    const v0, 0x7f090339

    .line 9
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/o2;->A:Landroid/widget/ImageView;

    const v0, 0x7f090333

    .line 10
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/o2;->B:Landroid/widget/ImageView;

    const v0, 0x7f090337

    .line 11
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/o2;->C:Landroid/widget/ImageView;

    const v0, 0x7f090335

    .line 12
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/o2;->D:Landroid/widget/ImageView;

    const v0, 0x7f09033a

    .line 13
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/o2;->w:Landroid/widget/ImageView;

    const v0, 0x7f090334

    .line 14
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/o2;->x:Landroid/widget/ImageView;

    const v0, 0x7f090338

    .line 15
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/o2;->y:Landroid/widget/ImageView;

    const v0, 0x7f090336

    .line 16
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/o2;->z:Landroid/widget/ImageView;

    const v0, 0x7f090331

    .line 17
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/o2;->E:Landroid/widget/ImageView;

    const v0, 0x7f09032b

    .line 18
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/o2;->F:Landroid/widget/ImageView;

    const v0, 0x7f09032f

    .line 19
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/o2;->G:Landroid/widget/ImageView;

    const v0, 0x7f09032d

    .line 20
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/o2;->H:Landroid/widget/ImageView;

    const v0, 0x7f090332

    .line 21
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/o2;->I:Landroid/widget/ImageView;

    const v0, 0x7f09032c

    .line 22
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/o2;->J:Landroid/widget/ImageView;

    const v0, 0x7f090330

    .line 23
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/o2;->K:Landroid/widget/ImageView;

    const v0, 0x7f09032e

    .line 24
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/o2;->L:Landroid/widget/ImageView;

    const v0, 0x7f090329

    .line 25
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/o2;->s:Landroid/widget/ImageView;

    const v0, 0x7f090323

    .line 26
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/o2;->t:Landroid/widget/ImageView;

    const v0, 0x7f090327

    .line 27
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/o2;->u:Landroid/widget/ImageView;

    const v0, 0x7f090325

    .line 28
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/o2;->v:Landroid/widget/ImageView;

    const v0, 0x7f09032a

    .line 29
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/o2;->o:Landroid/widget/ImageView;

    const v0, 0x7f090324

    .line 30
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/o2;->p:Landroid/widget/ImageView;

    const v0, 0x7f090328

    .line 31
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/o2;->q:Landroid/widget/ImageView;

    const v0, 0x7f090326

    .line 32
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/o2;->r:Landroid/widget/ImageView;

    const v0, 0x7f090321

    .line 33
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/o2;->M:Landroid/widget/ImageView;

    const v0, 0x7f09031b

    .line 34
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/o2;->N:Landroid/widget/ImageView;

    const v0, 0x7f09031f

    .line 35
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/o2;->O:Landroid/widget/ImageView;

    const v0, 0x7f09031d

    .line 36
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/o2;->P:Landroid/widget/ImageView;

    const v0, 0x7f090322

    .line 37
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/o2;->Q:Landroid/widget/ImageView;

    const v0, 0x7f09031c

    .line 38
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/o2;->R:Landroid/widget/ImageView;

    const v0, 0x7f090320

    .line 39
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/o2;->S:Landroid/widget/ImageView;

    const v0, 0x7f09031e

    .line 40
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/o2;->T:Landroid/widget/ImageView;

    const v0, 0x7f090344

    .line 41
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/o2;->V:Landroid/widget/TextView;

    const v0, 0x7f090345

    .line 42
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/o2;->U:Landroid/widget/TextView;

    .line 43
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/o2;->g:Landroid/widget/ImageView;

    invoke-virtual {p1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f080313

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 44
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/o2;->h:Landroid/widget/ImageView;

    invoke-virtual {p1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f080307

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 45
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/o2;->i:Landroid/widget/ImageView;

    invoke-virtual {p1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f08030f

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 46
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/o2;->j:Landroid/widget/ImageView;

    invoke-virtual {p1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f08030b

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 47
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/o2;->k:Landroid/widget/ImageView;

    invoke-virtual {p1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f080312

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 48
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/o2;->l:Landroid/widget/ImageView;

    invoke-virtual {p1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f080306

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 49
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/o2;->m:Landroid/widget/ImageView;

    invoke-virtual {p1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f08030e

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 50
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/o2;->n:Landroid/widget/ImageView;

    invoke-virtual {p1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f08030a

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 51
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/o2;->w:Landroid/widget/ImageView;

    invoke-virtual {p1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f080302

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 52
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/o2;->x:Landroid/widget/ImageView;

    invoke-virtual {p1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0802f0

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 53
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/o2;->y:Landroid/widget/ImageView;

    invoke-virtual {p1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0802fc

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 54
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/o2;->z:Landroid/widget/ImageView;

    invoke-virtual {p1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0802f6

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 55
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/o2;->A:Landroid/widget/ImageView;

    invoke-virtual {p1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f080300

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 56
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/o2;->B:Landroid/widget/ImageView;

    invoke-virtual {p1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0802ee

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 57
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/o2;->C:Landroid/widget/ImageView;

    invoke-virtual {p1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0802fa

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 58
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/o2;->D:Landroid/widget/ImageView;

    invoke-virtual {p1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0802f4

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 59
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/o2;->I:Landroid/widget/ImageView;

    invoke-virtual {p1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0802eb

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 60
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/o2;->J:Landroid/widget/ImageView;

    invoke-virtual {p1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0802df

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 61
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/o2;->K:Landroid/widget/ImageView;

    invoke-virtual {p1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0802e7

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 62
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/o2;->L:Landroid/widget/ImageView;

    invoke-virtual {p1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0802e3

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 63
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/o2;->E:Landroid/widget/ImageView;

    invoke-virtual {p1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0802ea

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 64
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/o2;->F:Landroid/widget/ImageView;

    invoke-virtual {p1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0802de

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 65
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/o2;->G:Landroid/widget/ImageView;

    invoke-virtual {p1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0802e6

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 66
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/o2;->H:Landroid/widget/ImageView;

    invoke-virtual {p1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0802e2

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 67
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/o2;->o:Landroid/widget/ImageView;

    invoke-virtual {p1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0802da

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 68
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/o2;->p:Landroid/widget/ImageView;

    invoke-virtual {p1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0802c7

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 69
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/o2;->q:Landroid/widget/ImageView;

    invoke-virtual {p1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0802d4

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 70
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/o2;->r:Landroid/widget/ImageView;

    invoke-virtual {p1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0802ce

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 71
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/o2;->s:Landroid/widget/ImageView;

    invoke-virtual {p1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0802d8

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 72
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/o2;->t:Landroid/widget/ImageView;

    invoke-virtual {p1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0802c5

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 73
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/o2;->u:Landroid/widget/ImageView;

    invoke-virtual {p1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0802d2

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 74
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/o2;->v:Landroid/widget/ImageView;

    invoke-virtual {p1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0802cc

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 75
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/o2;->Q:Landroid/widget/ImageView;

    invoke-virtual {p1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0802c2

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 76
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/o2;->R:Landroid/widget/ImageView;

    invoke-virtual {p1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0802b6

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 77
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/o2;->S:Landroid/widget/ImageView;

    invoke-virtual {p1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0802be

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 78
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/o2;->T:Landroid/widget/ImageView;

    invoke-virtual {p1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0802ba

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 79
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/o2;->M:Landroid/widget/ImageView;

    invoke-virtual {p1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0802c1

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 80
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/o2;->N:Landroid/widget/ImageView;

    invoke-virtual {p1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0802b5

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 81
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/o2;->O:Landroid/widget/ImageView;

    invoke-virtual {p1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0802bd

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 82
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/o2;->P:Landroid/widget/ImageView;

    invoke-virtual {p1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v1, 0x7f0802b9

    invoke-virtual {p1, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method public e([I)Z
    .locals 4

    const/4 v0, 0x2

    const/4 v1, 0x0

    .line 1
    :try_start_0
    aget v0, p1, v0

    const/16 v2, 0x3f

    if-ne v0, v2, :cond_2

    const/4 v0, 0x3

    aget v0, p1, v0

    const/16 v2, 0xa0

    if-ne v0, v2, :cond_2

    array-length v0, p1

    const/16 v2, 0xd

    if-le v0, v2, :cond_2

    invoke-static {}, Lcom/e39/ak/e39ibus/app/o1;->f0()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 2
    invoke-virtual {p0, p1}, Lcom/e39/ak/e39ibus/app/o2;->a([I)Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    .line 3
    :try_start_1
    invoke-static {p1}, Lcom/e39/ak/e39ibus/app/j2/e;->c2([I)[Ljava/lang/String;

    move-result-object p1

    .line 4
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/o2;->U:Landroid/widget/TextView;

    if-eqz v2, :cond_0

    const/4 v3, 0x1

    .line 5
    aget-object v3, p1, v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 6
    :cond_0
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/o2;->V:Landroid/widget/TextView;

    if-eqz v2, :cond_1

    .line 7
    aget-object p1, p1, v1

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    :cond_1
    move v1, v0

    goto :goto_1

    :catch_0
    move-exception p1

    move v1, v0

    goto :goto_0

    :catch_1
    move-exception p1

    .line 8
    :goto_0
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_2
    :goto_1
    return v1
.end method
