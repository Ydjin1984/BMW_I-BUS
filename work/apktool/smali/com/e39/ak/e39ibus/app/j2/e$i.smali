.class Lcom/e39/ak/e39ibus/app/j2/e$i;
.super Ljava/lang/Object;
.source "PDC.java"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/j2/e;->z0(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Lcom/e39/ak/e39ibus/app/j2/e;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/j2/e;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/e$i;->b:Lcom/e39/ak/e39ibus/app/j2/e;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLongClick(Landroid/view/View;)Z
    .locals 11

    const-string p1, "sport"

    const/4 v0, 0x1

    .line 1
    :try_start_0
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/j2/e$i;->b:Lcom/e39/ak/e39ibus/app/j2/e;

    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/j2/e;->J0:Landroid/content/SharedPreferences;

    const v3, 0x7f1201fb

    invoke-virtual {v1, v3}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v2, v1, p1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, -0x1

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v3

    const/4 v4, 0x3

    const/4 v5, 0x2

    const/4 v6, 0x0

    sparse-switch v3, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string p1, "comfort"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 v2, 0x3

    goto :goto_0

    :sswitch_1
    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 v2, 0x0

    goto :goto_0

    :sswitch_2
    const-string p1, "boot"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 v2, 0x2

    goto :goto_0

    :sswitch_3
    const-string p1, "lights"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 v2, 0x1

    :cond_0
    :goto_0
    if-eqz v2, :cond_6

    if-eq v2, v0, :cond_5

    if-eq v2, v5, :cond_2

    if-eq v2, v4, :cond_1

    goto/16 :goto_1

    .line 2
    :cond_1
    new-instance p1, Ljava/lang/Thread;

    new-instance v1, Lcom/e39/ak/e39ibus/app/j2/e$i$b;

    invoke-direct {v1, p0}, Lcom/e39/ak/e39ibus/app/j2/e$i$b;-><init>(Lcom/e39/ak/e39ibus/app/j2/e$i;)V

    invoke-direct {p1, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 3
    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    goto/16 :goto_1

    .line 4
    :cond_2
    sget-boolean p1, Lcom/e39/ak/e39ibus/app/k2;->g:Z

    const/4 v1, 0x4

    const/16 v2, 0xc

    const/16 v3, 0x3f

    const/4 v7, 0x7

    const/4 v8, 0x6

    const/4 v9, 0x5

    if-eqz p1, :cond_3

    new-array p1, v7, [I

    aput v3, p1, v6

    aput v9, p1, v0

    const/16 v3, 0x24

    aput v3, p1, v5

    aput v2, p1, v4

    aput v6, p1, v1

    aput v0, p1, v9

    aput v6, p1, v8

    .line 5
    invoke-static {p1}, Lcom/e39/ak/e39ibus/app/o1;->l0([I)[I

    move-result-object p1

    invoke-static {p1, v6}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    .line 6
    new-instance p1, Lcom/e39/ak/e39ibus/app/e1;

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/j2/e$i;->b:Lcom/e39/ak/e39ibus/app/j2/e;

    invoke-virtual {v1}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v1

    invoke-direct {p1, v1}, Lcom/e39/ak/e39ibus/app/e1;-><init>(Landroid/content/Context;)V

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/j2/e$i;->b:Lcom/e39/ak/e39ibus/app/j2/e;

    const v2, 0x7f12006b

    invoke-virtual {v1, v2}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/e39/ak/e39ibus/app/e1;->c(Ljava/lang/String;)V

    goto :goto_1

    .line 7
    :cond_3
    sget p1, Lcom/e39/ak/e39ibus/app/o1;->S:I

    if-nez p1, :cond_4

    const/16 p1, 0x8

    new-array v10, p1, [I

    aput v3, v10, v6

    aput v8, v10, v0

    aput v6, v10, v5

    aput v2, v10, v4

    aput v6, v10, v1

    aput p1, v10, v9

    aput v0, v10, v8

    aput v6, v10, v7

    .line 8
    invoke-static {v10}, Lcom/e39/ak/e39ibus/app/o1;->l0([I)[I

    move-result-object p1

    invoke-static {p1, v6}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    goto :goto_1

    .line 9
    :cond_4
    new-instance p1, Lcom/e39/ak/e39ibus/app/e1;

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/j2/e$i;->b:Lcom/e39/ak/e39ibus/app/j2/e;

    invoke-virtual {v1}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v1

    invoke-direct {p1, v1}, Lcom/e39/ak/e39ibus/app/e1;-><init>(Landroid/content/Context;)V

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/j2/e$i;->b:Lcom/e39/ak/e39ibus/app/j2/e;

    const v2, 0x7f12031a

    invoke-virtual {v1, v2}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/e39/ak/e39ibus/app/e1;->c(Ljava/lang/String;)V

    goto :goto_1

    .line 10
    :cond_5
    new-instance p1, Ljava/lang/Thread;

    new-instance v1, Lcom/e39/ak/e39ibus/app/j2/e$i$a;

    invoke-direct {v1, p0}, Lcom/e39/ak/e39ibus/app/j2/e$i$a;-><init>(Lcom/e39/ak/e39ibus/app/j2/e$i;)V

    invoke-direct {p1, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 11
    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    goto :goto_1

    .line 12
    :cond_6
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/j2/a;->j0:Z

    .line 13
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/e$i;->b:Lcom/e39/ak/e39ibus/app/j2/e;

    invoke-virtual {p1}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object p1

    invoke-virtual {p1}, Landroidx/fragment/app/e;->z()Landroidx/fragment/app/n;

    move-result-object p1

    .line 14
    invoke-virtual {p1}, Landroidx/fragment/app/n;->l()Landroidx/fragment/app/x;

    move-result-object p1

    const v1, 0x7f090178

    .line 15
    new-instance v2, Lcom/e39/ak/e39ibus/app/u2;

    invoke-direct {v2}, Lcom/e39/ak/e39ibus/app/u2;-><init>()V

    invoke-virtual {p1, v1, v2}, Landroidx/fragment/app/x;->q(ILandroidx/fragment/app/Fragment;)Landroidx/fragment/app/x;

    move-result-object p1

    invoke-virtual {p1}, Landroidx/fragment/app/x;->i()I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    .line 16
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_1
    return v0

    :sswitch_data_0
    .sparse-switch
        -0x41bc91e3 -> :sswitch_3
        0x2e3af2 -> :sswitch_2
        0x6892774 -> :sswitch_1
        0x38a2e5cc -> :sswitch_0
    .end sparse-switch
.end method
