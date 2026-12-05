.class Lcom/e39/ak/e39ibus/app/x2$b;
.super Ljava/lang/Object;
.source "TabFragment.java"

# interfaces
.implements Landroidx/viewpager/widget/ViewPager$j;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/x2;->z0(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/e39/ak/e39ibus/app/x2;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/x2;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/x2$b;->a:Lcom/e39/ak/e39ibus/app/x2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(IFI)V
    .locals 0

    return-void
.end method

.method public b(I)V
    .locals 0

    return-void
.end method

.method public c(I)V
    .locals 6

    :try_start_0
    const-string v0, "Tabs page"

    .line 1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2
    sput p1, Lcom/e39/ak/e39ibus/app/x2;->l0:I

    .line 3
    sget v0, Lcom/e39/ak/e39ibus/app/x2;->i0:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_5

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-ne p1, v0, :cond_3

    .line 4
    :try_start_1
    sget-boolean p1, Lcom/e39/ak/e39ibus/app/j2/e;->e0:Z

    if-eqz p1, :cond_0

    .line 5
    sput-boolean v2, Lcom/e39/ak/e39ibus/app/j2/e;->e0:Z
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 6
    :catch_0
    :cond_0
    :try_start_2
    sput-boolean v2, Lcom/e39/ak/e39ibus/app/j2/e;->d0:Z

    .line 7
    invoke-static {}, Lcom/e39/ak/e39ibus/app/o1;->a0()Z

    move-result p1

    if-eqz p1, :cond_2

    sget-boolean p1, Lcom/e39/ak/e39ibus/app/UsbService;->u:Z

    if-eqz p1, :cond_2

    sget-boolean p1, Lcom/e39/ak/e39ibus/app/o1;->a1:Z

    if-eqz p1, :cond_2

    .line 8
    sget-boolean p1, Lcom/e39/ak/e39ibus/app/j2/a;->J0:Z

    if-nez p1, :cond_1

    .line 9
    invoke-static {}, Lcom/e39/ak/e39ibus/app/j2/a;->W2()V

    .line 10
    :cond_1
    sget-boolean p1, Lcom/e39/ak/e39ibus/app/j2/a;->L0:Z

    if-nez p1, :cond_2

    .line 11
    invoke-static {}, Lcom/e39/ak/e39ibus/app/j2/a;->V2()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_5

    .line 12
    :cond_2
    :try_start_3
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/x2$b;->a:Lcom/e39/ak/e39ibus/app/x2;

    iget-object v0, p1, Lcom/e39/ak/e39ibus/app/x2;->m0:Landroid/content/SharedPreferences;

    const v2, 0x7f1204cd

    invoke-virtual {p1, v2}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    sput-boolean p1, Lcom/e39/ak/e39ibus/app/j2/a;->N0:Z

    .line 13
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/x2$b;->a:Lcom/e39/ak/e39ibus/app/x2;

    invoke-virtual {p1}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object p1

    new-instance v0, Lcom/e39/ak/e39ibus/app/x2$b$a;

    invoke-direct {v0, p0}, Lcom/e39/ak/e39ibus/app/x2$b$a;-><init>(Lcom/e39/ak/e39ibus/app/x2$b;)V

    invoke-virtual {p1, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1

    goto/16 :goto_2

    :catch_1
    move-exception p1

    .line 14
    :try_start_4
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    goto/16 :goto_2

    .line 15
    :cond_3
    sget p1, Lcom/e39/ak/e39ibus/app/x2;->l0:I

    sget v0, Lcom/e39/ak/e39ibus/app/x2;->j0:I
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_5

    const-string v3, "voltage"

    const-string v4, "oiltemp"

    const v5, 0x7f12022b

    if-ne p1, v0, :cond_9

    .line 16
    :try_start_5
    sget-boolean p1, Lcom/e39/ak/e39ibus/app/j2/e;->e0:Z

    if-eqz p1, :cond_4

    .line 17
    sput-boolean v2, Lcom/e39/ak/e39ibus/app/j2/e;->e0:Z
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_2

    .line 18
    :catch_2
    :cond_4
    :try_start_6
    sput-boolean v2, Lcom/e39/ak/e39ibus/app/j2/e;->d0:Z

    .line 19
    sput-boolean v2, Lcom/e39/ak/e39ibus/app/j2/e;->d0:Z

    .line 20
    invoke-static {}, Lcom/e39/ak/e39ibus/app/o1;->a0()Z

    move-result p1

    if-eqz p1, :cond_8

    .line 21
    sget-boolean p1, Lcom/e39/ak/e39ibus/app/j2/a;->J0:Z

    if-eqz p1, :cond_5

    .line 22
    invoke-static {}, Lcom/e39/ak/e39ibus/app/j2/a;->Z2()V

    .line 23
    :cond_5
    sget-boolean p1, Lcom/e39/ak/e39ibus/app/j2/a;->L0:Z

    if-eqz p1, :cond_6

    sget-object p1, Lcom/e39/ak/e39ibus/app/j2/a;->M0:Ljava/lang/String;

    invoke-static {p1, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_6

    sget-object p1, Lcom/e39/ak/e39ibus/app/j2/a;->M0:Ljava/lang/String;

    invoke-static {p1, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_6

    .line 24
    invoke-static {}, Lcom/e39/ak/e39ibus/app/j2/a;->a3()V

    .line 25
    :cond_6
    sget-boolean p1, Lcom/e39/ak/e39ibus/app/j2/a;->D0:Z

    if-eqz p1, :cond_7

    .line 26
    new-instance p1, Lcom/e39/ak/e39ibus/app/b2;

    invoke-direct {p1}, Lcom/e39/ak/e39ibus/app/b2;-><init>()V

    .line 27
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/e39/ak/e39ibus/app/x2$b$b;

    invoke-direct {v1, p0, p1}, Lcom/e39/ak/e39ibus/app/x2$b$b;-><init>(Lcom/e39/ak/e39ibus/app/x2$b;Lcom/e39/ak/e39ibus/app/b2;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 28
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    goto :goto_0

    .line 29
    :cond_7
    new-instance p1, Ljava/lang/Thread;

    new-instance v0, Lcom/e39/ak/e39ibus/app/x2$b$c;

    invoke-direct {v0, p0}, Lcom/e39/ak/e39ibus/app/x2$b$c;-><init>(Lcom/e39/ak/e39ibus/app/x2$b;)V

    invoke-direct {p1, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 30
    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    .line 31
    :cond_8
    :goto_0
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/x2$b;->a:Lcom/e39/ak/e39ibus/app/x2;

    invoke-virtual {p1}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object p1

    invoke-static {p1}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    .line 32
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/x2$b;->a:Lcom/e39/ak/e39ibus/app/x2;

    invoke-virtual {v0, v5}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    sput-boolean p1, Lcom/e39/ak/e39ibus/app/o1;->m1:Z

    goto/16 :goto_2

    .line 33
    :cond_9
    sget p1, Lcom/e39/ak/e39ibus/app/x2;->l0:I

    sget v0, Lcom/e39/ak/e39ibus/app/x2;->g0:I

    if-ne p1, v0, :cond_d

    .line 34
    sput-boolean v1, Lcom/e39/ak/e39ibus/app/j2/a;->N0:Z

    .line 35
    sget-boolean p1, Lcom/e39/ak/e39ibus/app/j2/e;->e0:Z

    if-nez p1, :cond_a

    sget-boolean p1, Lcom/e39/ak/e39ibus/app/UsbService;->u:Z

    if-eqz p1, :cond_a

    invoke-static {}, Lcom/e39/ak/e39ibus/app/o1;->a0()Z

    move-result p1

    if-eqz p1, :cond_a

    .line 36
    sput-boolean v1, Lcom/e39/ak/e39ibus/app/j2/e;->e0:Z

    .line 37
    sput-boolean v1, Lcom/e39/ak/e39ibus/app/j2/e;->d0:Z

    .line 38
    new-instance p1, Lcom/e39/ak/e39ibus/app/j2/e$m;

    invoke-direct {p1}, Lcom/e39/ak/e39ibus/app/j2/e$m;-><init>()V

    invoke-virtual {p1}, Ljava/lang/Thread;->start()V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_5

    .line 39
    :cond_a
    :try_start_7
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/x2$b;->a:Lcom/e39/ak/e39ibus/app/x2;

    invoke-virtual {p1}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object p1

    if-eqz p1, :cond_b

    .line 40
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/x2$b;->a:Lcom/e39/ak/e39ibus/app/x2;

    invoke-virtual {p1}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object p1

    new-instance v0, Lcom/e39/ak/e39ibus/app/x2$b$d;

    invoke-direct {v0, p0}, Lcom/e39/ak/e39ibus/app/x2$b$d;-><init>(Lcom/e39/ak/e39ibus/app/x2$b;)V

    invoke-virtual {p1, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_3

    goto :goto_1

    :catch_3
    move-exception p1

    .line 41
    :try_start_8
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 42
    :cond_b
    :goto_1
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/x2$b;->a:Lcom/e39/ak/e39ibus/app/x2;

    iget-object v0, p1, Lcom/e39/ak/e39ibus/app/x2;->m0:Landroid/content/SharedPreferences;

    invoke-virtual {p1, v5}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    sput-boolean p1, Lcom/e39/ak/e39ibus/app/o1;->m1:Z

    .line 43
    sget-boolean p1, Lcom/e39/ak/e39ibus/app/j2/a;->J0:Z

    if-eqz p1, :cond_c

    .line 44
    invoke-static {}, Lcom/e39/ak/e39ibus/app/j2/a;->Z2()V

    .line 45
    :cond_c
    sget-boolean p1, Lcom/e39/ak/e39ibus/app/j2/a;->L0:Z

    if-eqz p1, :cond_f

    sget-object p1, Lcom/e39/ak/e39ibus/app/j2/a;->M0:Ljava/lang/String;

    invoke-static {p1, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_f

    sget-object p1, Lcom/e39/ak/e39ibus/app/j2/a;->M0:Ljava/lang/String;

    invoke-static {p1, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_f

    .line 46
    invoke-static {}, Lcom/e39/ak/e39ibus/app/j2/a;->a3()V

    goto :goto_2

    .line 47
    :cond_d
    sget p1, Lcom/e39/ak/e39ibus/app/x2;->l0:I

    sget v0, Lcom/e39/ak/e39ibus/app/x2;->k0:I
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_5

    if-ne p1, v0, :cond_f

    .line 48
    :try_start_9
    sget-boolean p1, Lcom/e39/ak/e39ibus/app/j2/e;->e0:Z

    if-eqz p1, :cond_e

    .line 49
    sput-boolean v2, Lcom/e39/ak/e39ibus/app/j2/e;->e0:Z
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_4

    .line 50
    :catch_4
    :cond_e
    :try_start_a
    sput-boolean v2, Lcom/e39/ak/e39ibus/app/j2/e;->d0:Z
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_5

    :catch_5
    :cond_f
    :goto_2
    return-void
.end method
