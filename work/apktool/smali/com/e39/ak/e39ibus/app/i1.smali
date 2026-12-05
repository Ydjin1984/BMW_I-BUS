.class public Lcom/e39/ak/e39ibus/app/i1;
.super Ljava/lang/Thread;
.source "ECUIdentityCheck.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/e39/ak/e39ibus/app/i1$a;
    }
.end annotation


# static fields
.field public static b:Z = false


# instance fields
.field c:Ljava/lang/String;

.field d:Landroid/content/Context;

.field e:[I

.field f:I


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Landroid/content/Context;)V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    const/4 v0, 0x5

    new-array v0, v0, [I

    .line 2
    fill-array-data v0, :array_0

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/i1;->e:[I

    const/4 v0, 0x0

    .line 3
    iput v0, p0, Lcom/e39/ak/e39ibus/app/i1;->f:I

    .line 4
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/i1;->c:Ljava/lang/String;

    .line 5
    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/i1;->d:Landroid/content/Context;

    return-void

    nop

    :array_0
    .array-data 4
        0x3f
        0x3
        0x0
        0x0
        0x0
    .end array-data
.end method

.method static synthetic a(Lcom/e39/ak/e39ibus/app/i1;Ljava/lang/String;)Z
    .locals 0

    .line 1
    invoke-direct {p0, p1}, Lcom/e39/ak/e39ibus/app/i1;->c(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private c(Ljava/lang/String;)Z
    .locals 12

    .line 1
    sget-object v0, Lcom/e39/ak/e39ibus/app/r1/b/g;->a:[Lcom/e39/ak/e39ibus/app/r1/b/g;

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_1

    aget-object v4, v0, v3

    .line 2
    iget-object v5, v4, Lcom/e39/ak/e39ibus/app/r1/b/g;->b:Ljava/lang/String;

    invoke-virtual {p1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    .line 3
    iget-object v0, v4, Lcom/e39/ak/e39ibus/app/r1/b/g;->c:Ljava/lang/String;

    .line 4
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/i1;->e:[I

    const/4 v3, 0x2

    iget v4, v4, Lcom/e39/ak/e39ibus/app/r1/b/g;->d:I

    aput v4, v1, v3

    goto :goto_1

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    const-string v0, ""

    :goto_1
    const-string v1, "Ident groupName"

    .line 5
    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v1, 0x1

    .line 6
    sput-boolean v1, Lcom/e39/ak/e39ibus/app/i1;->b:Z

    .line 7
    sget-boolean v3, Lcom/e39/ak/e39ibus/app/r1/c;->m0:Z

    if-nez v3, :cond_6

    const-string v3, "LCM/LSZ"

    .line 8
    invoke-static {p1, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 9
    sput-boolean v1, Lcom/e39/ak/e39ibus/app/o1;->H1:Z

    goto :goto_2

    :cond_2
    const-string v3, "DSP"

    .line 10
    invoke-static {p1, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 11
    sput-boolean v1, Lcom/e39/ak/e39ibus/app/o1;->u:Z

    goto :goto_2

    :cond_3
    const-string v3, "PDC"

    .line 12
    invoke-static {p1, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    .line 13
    sput-boolean v1, Lcom/e39/ak/e39ibus/app/o1;->G1:Z

    goto :goto_2

    :cond_4
    const-string v3, "GM"

    .line 14
    invoke-static {p1, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_5

    .line 15
    sput-boolean v1, Lcom/e39/ak/e39ibus/app/o1;->K1:Z

    goto :goto_2

    :cond_5
    const-string v3, "IHKA"

    .line 16
    invoke-static {p1, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_6

    .line 17
    sput-boolean v1, Lcom/e39/ak/e39ibus/app/o1;->K1:Z

    .line 18
    :cond_6
    :goto_2
    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/i1;->e:[I

    invoke-static {v3}, Lcom/e39/ak/e39ibus/app/o1;->l0([I)[I

    move-result-object v3

    const-wide/16 v4, 0x0

    .line 19
    iput v2, p0, Lcom/e39/ak/e39ibus/app/i1;->f:I

    const/4 v6, 0x5

    .line 20
    :cond_7
    sget-boolean v7, Lcom/e39/ak/e39ibus/app/i1;->b:Z

    if-eqz v7, :cond_e

    const-wide/16 v7, 0x3e8

    add-long/2addr v7, v4

    .line 21
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v9

    cmp-long v11, v7, v9

    if-gtz v11, :cond_b

    .line 22
    sget-boolean v7, Lcom/e39/ak/e39ibus/app/r1/c;->m0:Z

    if-eqz v7, :cond_9

    const/4 v6, 0x7

    .line 23
    iget v7, p0, Lcom/e39/ak/e39ibus/app/i1;->f:I

    if-nez v7, :cond_8

    .line 24
    new-instance v7, Landroid/content/Intent;

    const-string v8, "de.holeschak.bmw_deep_obd.Action.Command"

    invoke-direct {v7, v8}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v8, "custom_action"

    const-string v9, "ibus_app_job"

    .line 25
    invoke-virtual {v7, v8, v9}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v8, "ibus_job_sgbd"

    .line 26
    invoke-virtual {v7, v8, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v8, "ibus_job_name"

    const-string v9, "ident"

    .line 27
    invoke-virtual {v7, v8, v9}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v8, "ibus_job_args"

    const-string v10, "0"

    .line 28
    invoke-virtual {v7, v8, v10}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 29
    sput-boolean v1, Lcom/e39/ak/e39ibus/app/h1;->e:Z

    .line 30
    sput-object v0, Lcom/e39/ak/e39ibus/app/h1;->f:Ljava/lang/String;

    .line 31
    sput-object v9, Lcom/e39/ak/e39ibus/app/h1;->g:Ljava/lang/String;

    .line 32
    iget-object v8, p0, Lcom/e39/ak/e39ibus/app/i1;->d:Landroid/content/Context;

    invoke-virtual {v8, v7}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    .line 33
    :cond_8
    sget-boolean v7, Lcom/e39/ak/e39ibus/app/h1;->e:Z

    if-eqz v7, :cond_a

    const-wide/16 v7, 0x1770

    add-long/2addr v7, v4

    .line 34
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v9

    cmp-long v11, v7, v9

    if-gtz v11, :cond_8

    goto :goto_3

    .line 35
    :cond_9
    invoke-static {v3, v2}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    .line 36
    :cond_a
    :goto_3
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    .line 37
    iget v7, p0, Lcom/e39/ak/e39ibus/app/i1;->f:I

    add-int/2addr v7, v1

    iput v7, p0, Lcom/e39/ak/e39ibus/app/i1;->f:I

    .line 38
    :cond_b
    iget v7, p0, Lcom/e39/ak/e39ibus/app/i1;->f:I

    if-ne v7, v6, :cond_7

    .line 39
    sput-boolean v2, Lcom/e39/ak/e39ibus/app/i1;->b:Z

    .line 40
    invoke-static {}, Lcom/e39/ak/e39ibus/app/o1;->g0()Z

    move-result v0

    if-eqz v0, :cond_d

    .line 41
    sget-boolean v0, Lcom/e39/ak/e39ibus/app/UsbService;->u:Z

    if-eqz v0, :cond_c

    .line 42
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/i1;->d:Landroid/content/Context;

    const v1, 0x7f120331

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_4

    .line 43
    :cond_c
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/i1;->d:Landroid/content/Context;

    const v1, 0x7f120335

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_4

    .line 44
    :cond_d
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/i1;->d:Landroid/content/Context;

    const v1, 0x7f120334

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 45
    :goto_4
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/i1;->d:Landroid/content/Context;

    const v3, 0x7f12000a

    invoke-virtual {v1, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_f

    .line 46
    new-instance p1, Landroid/content/Intent;

    const-string v1, "IBUS_IDENTITY"

    invoke-direct {p1, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "IDENT_MESSAGE"

    .line 47
    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 48
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/i1;->d:Landroid/content/Context;

    invoke-static {v0}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v0

    invoke-virtual {v0, p1}, Lb/o/a/a;->d(Landroid/content/Intent;)Z

    goto :goto_5

    :cond_e
    const/4 v2, 0x1

    :cond_f
    :goto_5
    return v2
.end method


# virtual methods
.method public b()V
    .locals 2

    .line 1
    new-instance v0, Lcom/e39/ak/e39ibus/app/i1$a;

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/i1;->d:Landroid/content/Context;

    invoke-direct {v0, p0, v1}, Lcom/e39/ak/e39ibus/app/i1$a;-><init>(Lcom/e39/ak/e39ibus/app/i1;Landroid/content/Context;)V

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/os/AsyncTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    return-void
.end method

.method public run()V
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/i1;->c:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/e39/ak/e39ibus/app/i1;->c(Ljava/lang/String;)Z

    return-void
.end method
