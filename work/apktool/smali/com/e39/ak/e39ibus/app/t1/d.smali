.class public Lcom/e39/ak/e39ibus/app/t1/d;
.super Landroidx/fragment/app/Fragment;
.source "V7StatusFragment.java"


# static fields
.field public static c0:Z

.field public static d0:Z

.field public static e0:Z

.field public static f0:Z

.field public static g0:I

.field public static final h0:Ljava/lang/String;

.field public static final i0:Ljava/lang/String;

.field public static final j0:Ljava/lang/String;

.field public static final k0:Ljava/lang/String;

.field public static final l0:Ljava/lang/String;

.field public static final m0:Ljava/lang/String;

.field public static final n0:Ljava/lang/String;

.field public static final o0:Ljava/lang/String;

.field public static final p0:Ljava/lang/String;


# instance fields
.field A0:Landroid/content/SharedPreferences;

.field B0:I

.field C0:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field D0:Z

.field E0:Z

.field F0:Landroid/os/Bundle;

.field G0:Landroid/content/BroadcastReceiver;

.field q0:Landroid/widget/TextView;

.field r0:I

.field s0:Landroid/widget/TableLayout;

.field t0:Landroid/widget/Button;

.field u0:Landroid/widget/Button;

.field v0:Landroid/widget/Button;

.field w0:Landroid/widget/Button;

.field x0:Landroid/widget/Button;

.field y0:Landroid/widget/Button;

.field z0:Lcom/e39/ak/e39ibus/app/e1;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const-wide v0, 0x2d5ede1238230125L    # 3.7882818299259183E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/e39/ak/e39ibus/app/t1/d;->h0:Ljava/lang/String;

    const-wide v0, 0x2d5edef338230125L    # 3.7887031807978406E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/e39/ak/e39ibus/app/t1/d;->i0:Ljava/lang/String;

    const-wide v0, 0x2d5edee538230125L    # 3.7886769634102543E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/e39/ak/e39ibus/app/t1/d;->j0:Ljava/lang/String;

    const-wide v0, 0x2d5eded738230125L    # 3.788650746022668E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/e39/ak/e39ibus/app/t1/d;->k0:Ljava/lang/String;

    const-wide v0, 0x2d5edec838230125L    # 3.78862265596454E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/e39/ak/e39ibus/app/t1/d;->l0:Ljava/lang/String;

    const-wide v0, 0x2d5edeb738230125L    # 3.788590820565328E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/e39/ak/e39ibus/app/t1/d;->m0:Ljava/lang/String;

    const-wide v0, 0x2d5edeaf38230125L    # 3.788575839200993E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/e39/ak/e39ibus/app/t1/d;->n0:Ljava/lang/String;

    const-wide v0, 0x2d5edea538230125L    # 3.788557112495574E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/e39/ak/e39ibus/app/t1/d;->o0:Ljava/lang/String;

    const-wide v0, 0x2d5edea338230125L    # 3.7885533671544904E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/e39/ak/e39ibus/app/t1/d;->p0:Ljava/lang/String;

    const/4 v0, 0x0

    .line 1
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/t1/d;->c0:Z

    .line 2
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/t1/d;->d0:Z

    .line 3
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/t1/d;->e0:Z

    .line 4
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/t1/d;->f0:Z

    .line 5
    sput v0, Lcom/e39/ak/e39ibus/app/t1/d;->g0:I

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Landroidx/fragment/app/Fragment;-><init>()V

    const/16 v0, 0xc

    .line 2
    iput v0, p0, Lcom/e39/ak/e39ibus/app/t1/d;->r0:I

    const/4 v0, 0x0

    .line 3
    iput v0, p0, Lcom/e39/ak/e39ibus/app/t1/d;->B0:I

    .line 4
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/t1/d;->C0:Ljava/util/ArrayList;

    const/4 v0, 0x1

    .line 5
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/t1/d;->D0:Z

    .line 6
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/t1/d;->E0:Z

    .line 7
    new-instance v0, Lcom/e39/ak/e39ibus/app/t1/d$d;

    invoke-direct {v0, p0}, Lcom/e39/ak/e39ibus/app/t1/d$d;-><init>(Lcom/e39/ak/e39ibus/app/t1/d;)V

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/t1/d;->G0:Landroid/content/BroadcastReceiver;

    return-void
.end method


# virtual methods
.method public L0()V
    .locals 3

    .line 1
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->L0()V

    const-wide v0, 0x2d5edf8938230125L    # 3.788984081379122E-90

    .line 2
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    const-wide v1, 0x2d5edf8038230125L    # 3.788967227344245E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    .line 3
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/t1/d;->c0:Z

    .line 4
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v0

    invoke-static {v0}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v0

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/t1/d;->G0:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Lb/o/a/a;->e(Landroid/content/BroadcastReceiver;)V

    return-void
.end method

.method public Q0()V
    .locals 6

    .line 1
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->Q0()V

    const-wide v0, 0x2d5ede7938230125L    # 3.7884747149917316E-90

    .line 2
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    const-wide v1, 0x2d5ede7038230125L    # 3.7884578609568547E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x1

    .line 3
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/t1/d;->c0:Z

    .line 4
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v1

    invoke-static {v1}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v1

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/t1/d;->G0:Landroid/content/BroadcastReceiver;

    new-instance v3, Landroid/content/IntentFilter;

    const-wide v4, 0x2d5ede6838230125L    # 3.7884428795925197E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2, v3}, Lb/o/a/a;->c(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)V

    .line 5
    iget-boolean v1, p0, Lcom/e39/ak/e39ibus/app/t1/d;->E0:Z

    if-eqz v1, :cond_0

    sget-boolean v1, Lcom/e39/ak/e39ibus/app/UsbService;->u:Z

    if-eqz v1, :cond_0

    .line 6
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/e39/ak/e39ibus/app/t1/d$c;

    invoke-direct {v2, p0}, Lcom/e39/ak/e39ibus/app/t1/d$c;-><init>(Lcom/e39/ak/e39ibus/app/t1/d;)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 7
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 8
    :cond_0
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/t1/d;->E0:Z

    return-void
.end method

.method public T1()V
    .locals 6

    .line 1
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 2
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v1

    invoke-static {v1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    .line 3
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v1

    const-wide v2, 0x2d5ede3838230125L    # 3.7883529914065096E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroidx/core/content/a;->a(Landroid/content/Context;Ljava/lang/String;)I

    move-result v1

    if-eqz v1, :cond_0

    .line 4
    new-instance v0, Lcom/e39/ak/e39ibus/app/p2/a;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/e39/ak/e39ibus/app/p2/a;-><init>(Landroid/app/Activity;)V

    .line 5
    invoke-virtual {v0}, Lcom/e39/ak/e39ibus/app/p2/a;->c()Z

    goto :goto_1

    :cond_0
    const v1, 0x7f120048

    .line 6
    invoke-virtual {p0, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 7
    invoke-virtual {p0}, Lcom/e39/ak/e39ibus/app/t1/d;->U1()[Ljava/lang/String;

    move-result-object v1

    .line 8
    new-instance v2, Landroid/widget/ArrayAdapter;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v3

    const v4, 0x1090011

    invoke-direct {v2, v3, v4}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I)V

    .line 9
    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v3

    invoke-virtual {v3}, Ljava/io/File;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/ArrayAdapter;->add(Ljava/lang/Object;)V

    .line 10
    array-length v3, v1

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v3, :cond_1

    aget-object v5, v1, v4

    .line 11
    invoke-virtual {v2, v5}, Landroid/widget/ArrayAdapter;->add(Ljava/lang/Object;)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 12
    :cond_1
    new-instance v1, Lcom/e39/ak/e39ibus/app/t1/d$e;

    invoke-direct {v1, p0, v2}, Lcom/e39/ak/e39ibus/app/t1/d$e;-><init>(Lcom/e39/ak/e39ibus/app/t1/d;Landroid/widget/ArrayAdapter;)V

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setAdapter(Landroid/widget/ListAdapter;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 13
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    :goto_1
    return-void
.end method

.method public U1()[Ljava/lang/String;
    .locals 9

    const/4 v0, 0x0

    .line 1
    :try_start_0
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 2
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x13

    if-lt v2, v3, :cond_2

    .line 3
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/app/Activity;->getExternalFilesDirs(Ljava/lang/String;)[Ljava/io/File;

    move-result-object v2

    .line 4
    array-length v3, v2

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v3, :cond_2

    aget-object v5, v2, v4

    .line 5
    invoke-virtual {v5}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v6

    const-wide v7, 0x2d5ede4938230125L    # 3.7883848268057215E-90

    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v6

    aget-object v6, v6, v0

    .line 6
    sget v7, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v8, 0x15

    if-lt v7, v8, :cond_0

    .line 7
    invoke-static {v5}, Landroid/os/Environment;->isExternalStorageRemovable(Ljava/io/File;)Z

    move-result v5

    goto :goto_1

    :cond_0
    const-wide v7, 0x2d5ede4038230125L    # 3.7883679727708446E-90

    .line 8
    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v7

    invoke-static {v5}, Lb/g/h/c;->a(Ljava/io/File;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v7, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    :goto_1
    if-eqz v5, :cond_1

    .line 9
    invoke-interface {v1, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 10
    :cond_2
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    new-array v2, v2, [Ljava/lang/String;

    const/4 v3, 0x0

    .line 11
    :goto_2
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v4

    if-ge v3, v4, :cond_3

    .line 12
    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    aput-object v4, v2, v3
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    :cond_3
    return-object v2

    :catch_0
    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/String;

    .line 13
    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->toString()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v1, v0

    return-object v1
.end method

.method public V1()V
    .locals 8

    const/4 v0, 0x1

    .line 1
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/t1/d;->e0:Z

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    const/4 v3, 0x2

    const-wide/16 v4, 0x64

    if-ge v2, v3, :cond_1

    .line 2
    invoke-static {}, Lcom/e39/ak/e39ibus/app/t1/c;->w()V

    .line 3
    :try_start_0
    invoke-static {v4, v5}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v6

    .line 4
    invoke-virtual {v6}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 5
    :goto_1
    invoke-static {}, Lcom/e39/ak/e39ibus/app/t1/c;->o()V

    .line 6
    :try_start_1
    invoke-static {v4, v5}, Ljava/lang/Thread;->sleep(J)V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_2

    :catch_1
    move-exception v6

    .line 7
    invoke-virtual {v6}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 8
    :goto_2
    sget-boolean v6, Lcom/e39/ak/e39ibus/app/t1/d;->e0:Z

    if-nez v6, :cond_0

    goto :goto_3

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 9
    :cond_1
    :goto_3
    sget-boolean v2, Lcom/e39/ak/e39ibus/app/t1/d;->e0:Z

    if-eqz v2, :cond_7

    .line 10
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/t1/d;->f0:Z

    const/4 v2, 0x0

    :goto_4
    if-ge v2, v3, :cond_3

    .line 11
    sput-boolean v1, Lcom/e39/ak/e39ibus/app/t1/c;->g:Z

    .line 12
    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/UsbService;->s(Z)V

    .line 13
    invoke-static {v1}, Lcom/e39/ak/e39ibus/app/UsbService;->s(Z)V

    const-wide/16 v6, 0x1f4

    .line 14
    :try_start_2
    invoke-static {v6, v7}, Ljava/lang/Thread;->sleep(J)V
    :try_end_2
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_5

    :catch_2
    move-exception v6

    .line 15
    invoke-virtual {v6}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 16
    :goto_5
    sget-boolean v6, Lcom/e39/ak/e39ibus/app/t1/d;->f0:Z

    if-nez v6, :cond_2

    goto :goto_6

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    .line 17
    :cond_3
    :goto_6
    sget-boolean v2, Lcom/e39/ak/e39ibus/app/t1/d;->f0:Z

    if-eqz v2, :cond_4

    .line 18
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v0

    new-instance v2, Lcom/e39/ak/e39ibus/app/t1/d$f;

    invoke-direct {v2, p0}, Lcom/e39/ak/e39ibus/app/t1/d$f;-><init>(Lcom/e39/ak/e39ibus/app/t1/d;)V

    invoke-virtual {v0, v2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    goto :goto_b

    .line 19
    :cond_4
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/t1/d;->e0:Z

    const/4 v0, 0x0

    :goto_7
    if-ge v0, v3, :cond_6

    .line 20
    invoke-static {}, Lcom/e39/ak/e39ibus/app/t1/c;->w()V

    .line 21
    :try_start_3
    invoke-static {v4, v5}, Ljava/lang/Thread;->sleep(J)V
    :try_end_3
    .catch Ljava/lang/InterruptedException; {:try_start_3 .. :try_end_3} :catch_3

    goto :goto_8

    :catch_3
    move-exception v2

    .line 22
    invoke-virtual {v2}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 23
    :goto_8
    invoke-static {}, Lcom/e39/ak/e39ibus/app/t1/c;->o()V

    .line 24
    :try_start_4
    invoke-static {v4, v5}, Ljava/lang/Thread;->sleep(J)V
    :try_end_4
    .catch Ljava/lang/InterruptedException; {:try_start_4 .. :try_end_4} :catch_4

    goto :goto_9

    :catch_4
    move-exception v2

    .line 25
    invoke-virtual {v2}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 26
    :goto_9
    sget-boolean v2, Lcom/e39/ak/e39ibus/app/t1/d;->e0:Z

    if-nez v2, :cond_5

    goto :goto_a

    :cond_5
    add-int/lit8 v0, v0, 0x1

    goto :goto_7

    .line 27
    :cond_6
    :goto_a
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->f0()Z

    move-result v0

    if-eqz v0, :cond_8

    sget-boolean v0, Lcom/e39/ak/e39ibus/app/t1/d;->e0:Z

    if-eqz v0, :cond_8

    .line 28
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v0

    new-instance v2, Lcom/e39/ak/e39ibus/app/t1/d$g;

    invoke-direct {v2, p0}, Lcom/e39/ak/e39ibus/app/t1/d$g;-><init>(Lcom/e39/ak/e39ibus/app/t1/d;)V

    invoke-virtual {v0, v2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    goto :goto_b

    .line 29
    :cond_7
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/t1/d;->z0:Lcom/e39/ak/e39ibus/app/e1;

    const v2, 0x7f1203ea

    invoke-virtual {p0, v2}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/e39/ak/e39ibus/app/e1;->c(Ljava/lang/String;)V

    .line 30
    :cond_8
    :goto_b
    sput-boolean v1, Lcom/e39/ak/e39ibus/app/t1/d;->e0:Z

    return-void
.end method

.method public W1()V
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/t1/d;->q0:Landroid/widget/TextView;

    const-wide v1, 0x2d5edf9938230125L    # 3.789014044107792E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/t1/d;->t0:Landroid/widget/Button;

    const v1, 0x7f120049

    invoke-virtual {p0, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 3
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/t1/d;->u0:Landroid/widget/Button;

    const v1, 0x7f12004b

    invoke-virtual {p0, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 4
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/t1/d;->v0:Landroid/widget/Button;

    const-wide v1, 0x2d5edf9338230125L    # 3.789002808084541E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 5
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/t1/d;->w0:Landroid/widget/Button;

    const v1, 0x7f12004a

    invoke-virtual {p0, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 6
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/t1/d;->x0:Landroid/widget/Button;

    const v1, 0x7f120047

    invoke-virtual {p0, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 7
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/t1/d;->y0:Landroid/widget/Button;

    const v1, 0x7f120048

    invoke-virtual {p0, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 8
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/t1/d;->u0:Landroid/widget/Button;

    new-instance v1, Lcom/e39/ak/e39ibus/app/t1/d$a;

    invoke-direct {v1, p0}, Lcom/e39/ak/e39ibus/app/t1/d$a;-><init>(Lcom/e39/ak/e39ibus/app/t1/d;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 9
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/t1/d;->u0:Landroid/widget/Button;

    new-instance v1, Lcom/e39/ak/e39ibus/app/t1/d$l;

    invoke-direct {v1, p0}, Lcom/e39/ak/e39ibus/app/t1/d$l;-><init>(Lcom/e39/ak/e39ibus/app/t1/d;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 10
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/t1/d;->v0:Landroid/widget/Button;

    new-instance v1, Lcom/e39/ak/e39ibus/app/t1/d$n;

    invoke-direct {v1, p0}, Lcom/e39/ak/e39ibus/app/t1/d$n;-><init>(Lcom/e39/ak/e39ibus/app/t1/d;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 11
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/t1/d;->v0:Landroid/widget/Button;

    new-instance v1, Lcom/e39/ak/e39ibus/app/t1/d$o;

    invoke-direct {v1, p0}, Lcom/e39/ak/e39ibus/app/t1/d$o;-><init>(Lcom/e39/ak/e39ibus/app/t1/d;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 12
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/t1/d;->t0:Landroid/widget/Button;

    new-instance v1, Lcom/e39/ak/e39ibus/app/t1/d$p;

    invoke-direct {v1, p0}, Lcom/e39/ak/e39ibus/app/t1/d$p;-><init>(Lcom/e39/ak/e39ibus/app/t1/d;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 13
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/t1/d;->t0:Landroid/widget/Button;

    new-instance v1, Lcom/e39/ak/e39ibus/app/t1/d$q;

    invoke-direct {v1, p0}, Lcom/e39/ak/e39ibus/app/t1/d$q;-><init>(Lcom/e39/ak/e39ibus/app/t1/d;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 14
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/t1/d;->w0:Landroid/widget/Button;

    new-instance v1, Lcom/e39/ak/e39ibus/app/t1/d$r;

    invoke-direct {v1, p0}, Lcom/e39/ak/e39ibus/app/t1/d$r;-><init>(Lcom/e39/ak/e39ibus/app/t1/d;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 15
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/t1/d;->x0:Landroid/widget/Button;

    new-instance v1, Lcom/e39/ak/e39ibus/app/t1/d$s;

    invoke-direct {v1, p0}, Lcom/e39/ak/e39ibus/app/t1/d$s;-><init>(Lcom/e39/ak/e39ibus/app/t1/d;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 16
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/t1/d;->y0:Landroid/widget/Button;

    new-instance v1, Lcom/e39/ak/e39ibus/app/t1/d$t;

    invoke-direct {v1, p0}, Lcom/e39/ak/e39ibus/app/t1/d$t;-><init>(Lcom/e39/ak/e39ibus/app/t1/d;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 17
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/t1/d;->y0:Landroid/widget/Button;

    new-instance v1, Lcom/e39/ak/e39ibus/app/t1/d$b;

    invoke-direct {v1, p0}, Lcom/e39/ak/e39ibus/app/t1/d$b;-><init>(Lcom/e39/ak/e39ibus/app/t1/d;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public X1()V
    .locals 3

    .line 1
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const v1, 0x7f12011b

    .line 2
    invoke-virtual {p0, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    const v1, 0x7f12011c

    .line 3
    invoke-virtual {p0, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    const v1, 0x7f1203b1

    .line 4
    invoke-virtual {p0, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/e39/ak/e39ibus/app/t1/d$h;

    invoke-direct {v2, p0}, Lcom/e39/ak/e39ibus/app/t1/d$h;-><init>(Lcom/e39/ak/e39ibus/app/t1/d;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    const v1, 0x7f120346

    .line 5
    invoke-virtual {p0, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/e39/ak/e39ibus/app/t1/d$i;

    invoke-direct {v2, p0}, Lcom/e39/ak/e39ibus/app/t1/d$i;-><init>(Lcom/e39/ak/e39ibus/app/t1/d;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    const/high16 v1, 0x1040000

    .line 6
    invoke-virtual {p0, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/e39/ak/e39ibus/app/t1/d$j;

    invoke-direct {v2, p0}, Lcom/e39/ak/e39ibus/app/t1/d$j;-><init>(Lcom/e39/ak/e39ibus/app/t1/d;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 7
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method public Y1()V
    .locals 3

    .line 1
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const v1, 0x7f12030b

    .line 2
    invoke-virtual {p0, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    const v1, 0x7f12030c

    .line 3
    invoke-virtual {p0, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    const v1, 0x7f12009e

    .line 4
    invoke-virtual {p0, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/e39/ak/e39ibus/app/t1/d$k;

    invoke-direct {v2, p0}, Lcom/e39/ak/e39ibus/app/t1/d$k;-><init>(Lcom/e39/ak/e39ibus/app/t1/d;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    const/high16 v1, 0x1040000

    .line 5
    invoke-virtual {p0, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/e39/ak/e39ibus/app/t1/d$m;

    invoke-direct {v2, p0}, Lcom/e39/ak/e39ibus/app/t1/d$m;-><init>(Lcom/e39/ak/e39ibus/app/t1/d;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 6
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method public z0(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 1

    const p3, 0x7f0c0072

    const/4 v0, 0x0

    .line 1
    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 2
    :try_start_0
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object p2

    check-cast p2, Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-virtual {p2}, Landroidx/appcompat/app/e;->J()Landroidx/appcompat/app/a;

    move-result-object p2

    const p3, 0x7f120317

    invoke-virtual {p0, p3}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Landroidx/appcompat/app/a;->y(Ljava/lang/CharSequence;)V
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p2

    .line 3
    invoke-virtual {p2}, Ljava/lang/NullPointerException;->printStackTrace()V

    .line 4
    :goto_0
    sget p2, Lcom/e39/ak/e39ibus/app/x2;->f0:I

    invoke-static {p1, v0, p2, v0, v0}, Lcom/e39/ak/e39ibus/app/c1;->i2(Landroid/view/View;IIII)V

    const p2, 0x7f0904aa

    .line 5
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/t1/d;->q0:Landroid/widget/TextView;

    const p2, 0x7f09042e

    .line 6
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TableLayout;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/t1/d;->s0:Landroid/widget/TableLayout;

    const p2, 0x7f090110

    .line 7
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/Button;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/t1/d;->t0:Landroid/widget/Button;

    const p2, 0x7f09010e

    .line 8
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/Button;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/t1/d;->u0:Landroid/widget/Button;

    const p2, 0x7f09010f

    .line 9
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/Button;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/t1/d;->v0:Landroid/widget/Button;

    const p2, 0x7f090111

    .line 10
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/Button;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/t1/d;->w0:Landroid/widget/Button;

    const p2, 0x7f090112

    .line 11
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/Button;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/t1/d;->x0:Landroid/widget/Button;

    const p2, 0x7f090113

    .line 12
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/Button;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/t1/d;->y0:Landroid/widget/Button;

    .line 13
    new-instance p2, Lcom/e39/ak/e39ibus/app/e1;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object p3

    invoke-direct {p2, p3}, Lcom/e39/ak/e39ibus/app/e1;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/t1/d;->z0:Lcom/e39/ak/e39ibus/app/e1;

    .line 14
    invoke-virtual {p0}, Lcom/e39/ak/e39ibus/app/t1/d;->W1()V

    .line 15
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p2

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/t1/d;->A0:Landroid/content/SharedPreferences;

    return-object p1
.end method
