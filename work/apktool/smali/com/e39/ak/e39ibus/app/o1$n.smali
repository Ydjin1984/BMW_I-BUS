.class public Lcom/e39/ak/e39ibus/app/o1$n;
.super Ljava/lang/Object;
.source "IBUS.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/e39/ak/e39ibus/app/o1;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "n"
.end annotation


# static fields
.field static A:Z = false

.field static B:Z = false

.field static C:Z = false

.field static D:Z = false

.field static E:Z = false

.field static F:Z = false

.field static G:Z = false

.field static H:Z = false

.field static I:Z = false

.field static J:Z = false

.field static K:Z = false

.field static L:Z = false

.field static M:Z = false

.field static N:Z = false

.field static O:Z = false

.field static P:Z = false

.field static Q:Z = false

.field static R:Z = false

.field static S:Z = false

.field static T:Z = false

.field static U:Z = false

.field static V:Z = false

.field static W:Z = false

.field static X:Z = false

.field public static a:Z = true

.field public static b:[I

.field public static c:J

.field static d:Z

.field static e:Z

.field static f:Z

.field static g:Z

.field static h:Z

.field static i:Z

.field static j:Z

.field static k:Z

.field static l:Z

.field static m:Z

.field static n:Z

.field static o:Z

.field static p:Z

.field static q:Z

.field static r:Z

.field static s:Z

.field static t:Z

.field static u:Z

.field static v:Z

.field static w:Z

.field static x:Z

.field static y:Z

.field static z:Z


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const/4 v0, 0x5

    new-array v0, v0, [I

    .line 1
    fill-array-data v0, :array_0

    sput-object v0, Lcom/e39/ak/e39ibus/app/o1$n;->b:[I

    const-wide/16 v0, 0x0

    .line 2
    sput-wide v0, Lcom/e39/ak/e39ibus/app/o1$n;->c:J

    return-void

    nop

    :array_0
    .array-data 4
        0x68
        0x3
        0xd0
        0x5a
        0xe1
    .end array-data
.end method

.method public static a(I)V
    .locals 4

    const/4 v0, 0x1

    const/4 v1, 0x2

    .line 1
    invoke-static {p0, v0, v1}, Lcom/e39/ak/e39ibus/app/o1;->D0(III)I

    move-result v2

    const/4 v3, 0x0

    if-ne v2, v0, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    sput-boolean v2, Lcom/e39/ak/e39ibus/app/o1$n;->N:Z

    .line 2
    invoke-static {p0, v3, v1}, Lcom/e39/ak/e39ibus/app/o1;->D0(III)I

    move-result v1

    if-ne v1, v0, :cond_1

    const/4 v1, 0x1

    goto :goto_1

    :cond_1
    const/4 v1, 0x0

    :goto_1
    sput-boolean v1, Lcom/e39/ak/e39ibus/app/o1$n;->P:Z

    .line 3
    invoke-static {p0, v3, v3}, Lcom/e39/ak/e39ibus/app/o1;->D0(III)I

    move-result p0

    if-ne p0, v0, :cond_2

    goto :goto_2

    :cond_2
    const/4 v0, 0x0

    :goto_2
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/o1$n;->O:Z

    return-void
.end method

.method public static b(I)V
    .locals 5

    const/4 v0, 0x0

    const/4 v1, 0x3

    .line 1
    invoke-static {p0, v0, v1}, Lcom/e39/ak/e39ibus/app/o1;->D0(III)I

    move-result v2

    const/4 v3, 0x1

    if-ne v2, v3, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    sput-boolean v2, Lcom/e39/ak/e39ibus/app/o1$n;->S:Z

    const/4 v2, 0x2

    .line 2
    invoke-static {p0, v0, v2}, Lcom/e39/ak/e39ibus/app/o1;->D0(III)I

    move-result v4

    if-ne v4, v3, :cond_1

    const/4 v4, 0x1

    goto :goto_1

    :cond_1
    const/4 v4, 0x0

    :goto_1
    sput-boolean v4, Lcom/e39/ak/e39ibus/app/o1$n;->T:Z

    .line 3
    invoke-static {p0, v0, v3}, Lcom/e39/ak/e39ibus/app/o1;->D0(III)I

    move-result v4

    if-ne v4, v3, :cond_2

    const/4 v4, 0x1

    goto :goto_2

    :cond_2
    const/4 v4, 0x0

    :goto_2
    sput-boolean v4, Lcom/e39/ak/e39ibus/app/o1$n;->L:Z

    .line 4
    invoke-static {p0, v0, v0}, Lcom/e39/ak/e39ibus/app/o1;->D0(III)I

    move-result v4

    if-ne v4, v3, :cond_3

    const/4 v4, 0x1

    goto :goto_3

    :cond_3
    const/4 v4, 0x0

    :goto_3
    sput-boolean v4, Lcom/e39/ak/e39ibus/app/o1$n;->Q:Z

    .line 5
    invoke-static {p0, v3, v1}, Lcom/e39/ak/e39ibus/app/o1;->D0(III)I

    move-result v1

    if-ne v1, v3, :cond_4

    const/4 v1, 0x1

    goto :goto_4

    :cond_4
    const/4 v1, 0x0

    :goto_4
    sput-boolean v1, Lcom/e39/ak/e39ibus/app/o1$n;->X:Z

    .line 6
    invoke-static {p0, v3, v2}, Lcom/e39/ak/e39ibus/app/o1;->D0(III)I

    move-result v1

    if-ne v1, v3, :cond_5

    const/4 v1, 0x1

    goto :goto_5

    :cond_5
    const/4 v1, 0x0

    :goto_5
    sput-boolean v1, Lcom/e39/ak/e39ibus/app/o1$n;->W:Z

    .line 7
    invoke-static {p0, v3, v3}, Lcom/e39/ak/e39ibus/app/o1;->D0(III)I

    move-result v1

    if-ne v1, v3, :cond_6

    const/4 v1, 0x1

    goto :goto_6

    :cond_6
    const/4 v1, 0x0

    :goto_6
    sput-boolean v1, Lcom/e39/ak/e39ibus/app/o1$n;->V:Z

    .line 8
    invoke-static {p0, v3, v0}, Lcom/e39/ak/e39ibus/app/o1;->D0(III)I

    move-result p0

    if-ne p0, v3, :cond_7

    const/4 v0, 0x1

    :cond_7
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/o1$n;->U:Z

    return-void
.end method

.method public static c(I)V
    .locals 5

    const/4 v0, 0x0

    const/4 v1, 0x3

    .line 1
    invoke-static {p0, v0, v1}, Lcom/e39/ak/e39ibus/app/o1;->D0(III)I

    move-result v2

    const/4 v3, 0x1

    if-ne v2, v3, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    sput-boolean v2, Lcom/e39/ak/e39ibus/app/o1$n;->K:Z

    const/4 v2, 0x2

    .line 2
    invoke-static {p0, v0, v2}, Lcom/e39/ak/e39ibus/app/o1;->D0(III)I

    move-result v4

    if-ne v4, v3, :cond_1

    const/4 v4, 0x1

    goto :goto_1

    :cond_1
    const/4 v4, 0x0

    :goto_1
    sput-boolean v4, Lcom/e39/ak/e39ibus/app/o1$n;->M:Z

    .line 3
    invoke-static {p0, v0, v3}, Lcom/e39/ak/e39ibus/app/o1;->D0(III)I

    move-result v4

    if-ne v4, v3, :cond_2

    const/4 v4, 0x1

    goto :goto_2

    :cond_2
    const/4 v4, 0x0

    :goto_2
    sput-boolean v4, Lcom/e39/ak/e39ibus/app/o1$n;->L:Z

    .line 4
    invoke-static {p0, v0, v0}, Lcom/e39/ak/e39ibus/app/o1;->D0(III)I

    move-result v4

    if-ne v4, v3, :cond_3

    const/4 v4, 0x1

    goto :goto_3

    :cond_3
    const/4 v4, 0x0

    :goto_3
    sput-boolean v4, Lcom/e39/ak/e39ibus/app/o1$n;->R:Z

    .line 5
    invoke-static {p0, v3, v1}, Lcom/e39/ak/e39ibus/app/o1;->D0(III)I

    move-result v1

    if-ne v1, v3, :cond_4

    const/4 v1, 0x1

    goto :goto_4

    :cond_4
    const/4 v1, 0x0

    :goto_4
    sput-boolean v1, Lcom/e39/ak/e39ibus/app/o1$n;->G:Z

    .line 6
    invoke-static {p0, v3, v2}, Lcom/e39/ak/e39ibus/app/o1;->D0(III)I

    move-result v1

    if-ne v1, v3, :cond_5

    const/4 v1, 0x1

    goto :goto_5

    :cond_5
    const/4 v1, 0x0

    :goto_5
    sput-boolean v1, Lcom/e39/ak/e39ibus/app/o1$n;->H:Z

    .line 7
    invoke-static {p0, v3, v3}, Lcom/e39/ak/e39ibus/app/o1;->D0(III)I

    move-result v1

    if-ne v1, v3, :cond_6

    const/4 v1, 0x1

    goto :goto_6

    :cond_6
    const/4 v1, 0x0

    :goto_6
    sput-boolean v1, Lcom/e39/ak/e39ibus/app/o1$n;->I:Z

    .line 8
    invoke-static {p0, v3, v0}, Lcom/e39/ak/e39ibus/app/o1;->D0(III)I

    move-result p0

    if-ne p0, v3, :cond_7

    const/4 v0, 0x1

    :cond_7
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/o1$n;->J:Z

    return-void
.end method

.method public static d(I)V
    .locals 7

    const/4 v0, 0x0

    .line 1
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/o1$n;->a:Z

    .line 2
    invoke-static {}, Lcom/e39/ak/e39ibus/app/o1;->b0()Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_b

    .line 3
    invoke-static {p0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    .line 4
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    if-ne v3, v2, :cond_0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v4, 0x2d5ea5e738230125L    # 3.7613547002042706E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 5
    :cond_0
    invoke-virtual {v1, v0}, Ljava/lang/String;->charAt(I)C

    .line 6
    invoke-virtual {v1, v2}, Ljava/lang/String;->charAt(I)C

    if-nez p0, :cond_1

    .line 7
    sput-boolean v2, Lcom/e39/ak/e39ibus/app/o1$n;->r:Z

    .line 8
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/o1$n;->s:Z

    .line 9
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/o1$n;->w:Z

    .line 10
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/o1$n;->v:Z

    .line 11
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/o1$n;->d:Z

    .line 12
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/o1$n;->e:Z

    .line 13
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/o1$n;->f:Z

    .line 14
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/o1$n;->o:Z

    .line 15
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/o1$n;->F:Z

    goto :goto_8

    .line 16
    :cond_1
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/o1$n;->r:Z

    const/4 v1, 0x3

    .line 17
    invoke-static {p0, v0, v1}, Lcom/e39/ak/e39ibus/app/o1;->D0(III)I

    move-result v3

    if-ne v3, v2, :cond_2

    const/4 v3, 0x1

    goto :goto_0

    :cond_2
    const/4 v3, 0x0

    :goto_0
    sput-boolean v3, Lcom/e39/ak/e39ibus/app/o1$n;->s:Z

    const/4 v3, 0x2

    .line 18
    invoke-static {p0, v0, v3}, Lcom/e39/ak/e39ibus/app/o1;->D0(III)I

    move-result v4

    if-ne v4, v2, :cond_3

    const/4 v4, 0x1

    goto :goto_1

    :cond_3
    const/4 v4, 0x0

    :goto_1
    sput-boolean v4, Lcom/e39/ak/e39ibus/app/o1$n;->w:Z

    .line 19
    invoke-static {p0, v0, v2}, Lcom/e39/ak/e39ibus/app/o1;->D0(III)I

    move-result v4

    if-ne v4, v2, :cond_4

    const/4 v4, 0x1

    goto :goto_2

    :cond_4
    const/4 v4, 0x0

    :goto_2
    sput-boolean v4, Lcom/e39/ak/e39ibus/app/o1$n;->v:Z

    .line 20
    invoke-static {p0, v0, v0}, Lcom/e39/ak/e39ibus/app/o1;->D0(III)I

    move-result v4

    if-ne v4, v2, :cond_5

    const/4 v4, 0x1

    goto :goto_3

    :cond_5
    const/4 v4, 0x0

    :goto_3
    sput-boolean v4, Lcom/e39/ak/e39ibus/app/o1$n;->F:Z

    .line 21
    invoke-static {p0, v2, v1}, Lcom/e39/ak/e39ibus/app/o1;->D0(III)I

    move-result v1

    if-ne v1, v2, :cond_6

    const/4 v1, 0x1

    goto :goto_4

    :cond_6
    const/4 v1, 0x0

    :goto_4
    sput-boolean v1, Lcom/e39/ak/e39ibus/app/o1$n;->d:Z

    .line 22
    invoke-static {p0, v2, v3}, Lcom/e39/ak/e39ibus/app/o1;->D0(III)I

    move-result v1

    if-ne v1, v2, :cond_7

    const/4 v1, 0x1

    goto :goto_5

    :cond_7
    const/4 v1, 0x0

    :goto_5
    sput-boolean v1, Lcom/e39/ak/e39ibus/app/o1$n;->e:Z

    .line 23
    invoke-static {p0, v2, v2}, Lcom/e39/ak/e39ibus/app/o1;->D0(III)I

    move-result v1

    if-ne v1, v2, :cond_8

    const/4 v1, 0x1

    goto :goto_6

    :cond_8
    const/4 v1, 0x0

    :goto_6
    sput-boolean v1, Lcom/e39/ak/e39ibus/app/o1$n;->f:Z

    .line 24
    invoke-static {p0, v2, v0}, Lcom/e39/ak/e39ibus/app/o1;->D0(III)I

    move-result p0

    if-ne p0, v2, :cond_9

    const/4 p0, 0x1

    goto :goto_7

    :cond_9
    const/4 p0, 0x0

    :goto_7
    sput-boolean p0, Lcom/e39/ak/e39ibus/app/o1$n;->o:Z

    .line 25
    :goto_8
    sget-boolean p0, Lcom/e39/ak/e39ibus/app/o1$n;->v:Z

    if-nez p0, :cond_a

    sget-boolean p0, Lcom/e39/ak/e39ibus/app/o1$n;->w:Z

    if-eqz p0, :cond_b

    .line 26
    :cond_a
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    sput-wide v3, Lcom/e39/ak/e39ibus/app/o1$n;->c:J

    .line 27
    :cond_b
    sget-boolean p0, Lcom/e39/ak/e39ibus/app/o1$n;->f:Z

    if-nez p0, :cond_c

    .line 28
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/o1;->W2:Z

    .line 29
    :cond_c
    sget-boolean p0, Lcom/e39/ak/e39ibus/app/o1$n;->f:Z

    if-eqz p0, :cond_f

    .line 30
    sget-boolean p0, Lcom/e39/ak/e39ibus/app/o1;->Y2:Z

    if-eqz p0, :cond_e

    .line 31
    sget-wide v3, Lcom/e39/ak/e39ibus/app/o1;->X2:J

    const-wide/16 v5, 0x7d0

    add-long/2addr v3, v5

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    cmp-long p0, v3, v5

    if-ltz p0, :cond_d

    sget-boolean p0, Lcom/e39/ak/e39ibus/app/v1;->f0:Z

    if-nez p0, :cond_d

    sget-boolean p0, Lcom/e39/ak/e39ibus/app/o1;->W2:Z

    if-nez p0, :cond_d

    .line 32
    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/o1;->x(I)V

    .line 33
    :cond_d
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sput-wide v0, Lcom/e39/ak/e39ibus/app/o1;->X2:J

    .line 34
    :cond_e
    sput-boolean v2, Lcom/e39/ak/e39ibus/app/o1;->W2:Z

    :cond_f
    return-void
.end method
