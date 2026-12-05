.class public Lcom/e39/ak/e39ibus/app/r1/c;
.super Landroidx/fragment/app/Fragment;
.source "FaultMemory.java"


# static fields
.field public static c0:Z = false

.field public static d0:Z = false

.field public static e0:Z = false

.field public static f0:Z = false

.field public static g0:Z = false

.field public static h0:Z = false

.field public static i0:Z = false

.field public static j0:Z = false

.field public static k0:Z = false

.field public static l0:Z = false

.field public static m0:Z = false


# instance fields
.field A0:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field B0:Lcom/e39/ak/e39ibus/app/e1;

.field C0:Lcom/e39/ak/e39ibus/app/r1/b/h;

.field D0:Ljava/lang/String;

.field E0:Ljava/lang/String;

.field F0:Ljava/lang/String;

.field G0:Landroid/content/BroadcastReceiver;

.field final n0:Ljava/lang/String;

.field o0:Ljava/lang/String;

.field p0:Ljava/lang/String;

.field q0:Ljava/lang/String;

.field private r0:Landroid/widget/Spinner;

.field s0:Landroid/widget/Button;

.field t0:Landroid/widget/Button;

.field u0:Landroid/widget/Button;

.field v0:Landroidx/appcompat/widget/SwitchCompat;

.field w0:Lcom/google/android/material/floatingactionbutton/FloatingActionButton;

.field x0:Landroid/content/SharedPreferences;

.field y0:Landroid/widget/ScrollView;

.field z0:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/e39/ak/e39ibus/app/r1/b/k;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Landroidx/fragment/app/Fragment;-><init>()V

    const-string v0, "FaultMemory"

    .line 2
    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/r1/c;->n0:Ljava/lang/String;

    const-string v0, "00"

    .line 3
    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/r1/c;->o0:Ljava/lang/String;

    const-string v0, ""

    .line 4
    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/r1/c;->p0:Ljava/lang/String;

    .line 5
    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/r1/c;->q0:Ljava/lang/String;

    const-string v0, "_____________________________________________"

    .line 6
    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/r1/c;->D0:Ljava/lang/String;

    const-string v0, "FaultDialog"

    .line 7
    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/r1/c;->E0:Ljava/lang/String;

    const-string v0, "FaultDialogDeepOBD"

    .line 8
    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/r1/c;->F0:Ljava/lang/String;

    .line 9
    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/c$r;

    invoke-direct {v0, p0}, Lcom/e39/ak/e39ibus/app/r1/c$r;-><init>(Lcom/e39/ak/e39ibus/app/r1/c;)V

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/r1/c;->G0:Landroid/content/BroadcastReceiver;

    return-void
.end method

.method static synthetic T1(Lcom/e39/ak/e39ibus/app/r1/c;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lcom/e39/ak/e39ibus/app/r1/c;->Y1()V

    return-void
.end method

.method static synthetic U1(Lcom/e39/ak/e39ibus/app/r1/c;[Ljava/lang/String;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1}, Lcom/e39/ak/e39ibus/app/r1/c;->Z1([Ljava/lang/String;)V

    return-void
.end method

.method static synthetic V1(Lcom/e39/ak/e39ibus/app/r1/c;Landroid/content/Intent;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1}, Lcom/e39/ak/e39ibus/app/r1/c;->c2(Landroid/content/Intent;)V

    return-void
.end method

.method private Y1()V
    .locals 5

    .line 1
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const v1, 0x7f12000a

    .line 2
    invoke-virtual {p0, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    const v1, 0x7f12038e

    .line 3
    invoke-virtual {p0, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    const v1, 0x7f12058f

    .line 4
    invoke-virtual {p0, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/e39/ak/e39ibus/app/r1/c$a;

    invoke-direct {v2, p0}, Lcom/e39/ak/e39ibus/app/r1/c$a;-><init>(Lcom/e39/ak/e39ibus/app/r1/c;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    const/high16 v1, 0x1040000

    .line 5
    invoke-virtual {p0, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lcom/e39/ak/e39ibus/app/r1/c$b;

    invoke-direct {v3, p0}, Lcom/e39/ak/e39ibus/app/r1/c$b;-><init>(Lcom/e39/ak/e39ibus/app/r1/c;)V

    invoke-virtual {v0, v2, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 6
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v2

    invoke-static {v2}, Landroidx/preference/j;->b(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v2

    const-string v3, "AvailableECUs"

    const-string v4, ""

    .line 7
    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_0

    .line 8
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_0

    const v3, 0x7f12039d

    .line 9
    invoke-virtual {p0, v3}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Lcom/e39/ak/e39ibus/app/r1/c$c;

    invoke-direct {v4, p0, v2}, Lcom/e39/ak/e39ibus/app/r1/c$c;-><init>(Lcom/e39/ak/e39ibus/app/r1/c;Landroid/content/SharedPreferences;)V

    invoke-virtual {v0, v3, v4}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 10
    :cond_0
    invoke-virtual {p0, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/e39/ak/e39ibus/app/r1/c$d;

    invoke-direct {v2, p0}, Lcom/e39/ak/e39ibus/app/r1/c$d;-><init>(Lcom/e39/ak/e39ibus/app/r1/c;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 11
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private Z1([Ljava/lang/String;)V
    .locals 4

    .line 1
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const v1, 0x7f12000a

    .line 2
    invoke-virtual {p0, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 3
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const v2, 0x7f12038f

    invoke-virtual {p0, v2}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ":\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    .line 4
    :goto_0
    array-length v3, p1

    if-ge v2, v3, :cond_1

    .line 5
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v1, p1, v2

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 6
    array-length v3, p1

    add-int/lit8 v3, v3, -0x1

    if-eq v2, v3, :cond_0

    .line 7
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", "

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 8
    :cond_1
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    const p1, 0x7f120521

    .line 9
    invoke-virtual {p0, p1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object p1

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/c$e;

    invoke-direct {v1, p0}, Lcom/e39/ak/e39ibus/app/r1/c$e;-><init>(Lcom/e39/ak/e39ibus/app/r1/c;)V

    invoke-virtual {v0, p1, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    const p1, 0x7f1203e1

    .line 10
    invoke-virtual {p0, p1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object p1

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/c$f;

    invoke-direct {v1, p0}, Lcom/e39/ak/e39ibus/app/r1/c$f;-><init>(Lcom/e39/ak/e39ibus/app/r1/c;)V

    invoke-virtual {v0, p1, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 11
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private declared-synchronized c2(Landroid/content/Intent;)V
    .locals 7

    monitor-enter p0

    .line 1
    :try_start_0
    new-instance v0, Landroid/widget/TableLayout;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/TableLayout;-><init>(Landroid/content/Context;)V

    .line 2
    new-instance v1, Landroid/widget/TableRow;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/widget/TableRow;-><init>(Landroid/content/Context;)V

    .line 3
    new-instance v2, Landroid/widget/TextView;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 4
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lcom/e39/ak/e39ibus/app/r1/c;->z0:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    const/high16 v3, 0x41a00000    # 20.0f

    .line 5
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 6
    sget-boolean v4, Lcom/e39/ak/e39ibus/app/r1/c;->m0:Z

    if-eqz v4, :cond_0

    const-string v4, "ECU_NAME"

    .line 7
    invoke-virtual {p1, v4}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 8
    :cond_0
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/r1/c;->C0:Lcom/e39/ak/e39ibus/app/r1/b/h;

    iget-object v4, p0, Lcom/e39/ak/e39ibus/app/r1/c;->p0:Ljava/lang/String;

    invoke-virtual {p1, v4}, Lcom/e39/ak/e39ibus/app/r1/b/h;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 9
    :goto_0
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const v5, 0x7f1200f6

    invoke-virtual {p0, v5}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ": "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 10
    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 11
    invoke-virtual {v1, v2}, Landroid/widget/TableRow;->addView(Landroid/view/View;)V

    .line 12
    invoke-virtual {v0, v1}, Landroid/widget/TableLayout;->addView(Landroid/view/View;)V

    .line 13
    new-instance p1, Landroid/widget/TableRow;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v1

    invoke-direct {p1, v1}, Landroid/widget/TableRow;-><init>(Landroid/content/Context;)V

    .line 14
    new-instance v1, Landroid/widget/TextView;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 15
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lcom/e39/ak/e39ibus/app/r1/c;->z0:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 16
    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v5, 0x17

    const v6, 0x7f060019

    if-lt v4, v5, :cond_1

    .line 17
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v5

    invoke-virtual {v5}, Landroid/app/Activity;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v5

    invoke-virtual {v4, v6, v5}, Landroid/content/res/Resources;->getColor(ILandroid/content/res/Resources$Theme;)I

    move-result v4

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_1

    .line 18
    :cond_1
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4, v6}, Landroid/content/res/Resources;->getColor(I)I

    move-result v4

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 19
    :goto_1
    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 20
    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/r1/c;->z0:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v4, 0x1

    if-ne v3, v4, :cond_2

    .line 21
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const v2, 0x7f12010b

    invoke-virtual {p0, v2}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_2

    .line 22
    :cond_2
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const v2, 0x7f12010d

    invoke-virtual {p0, v2}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 23
    :goto_2
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 24
    invoke-virtual {p1, v1}, Landroid/widget/TableRow;->addView(Landroid/view/View;)V

    .line 25
    invoke-virtual {v0, p1}, Landroid/widget/TableLayout;->addView(Landroid/view/View;)V

    .line 26
    new-instance p1, Ljava/lang/Thread;

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/c$s;

    invoke-direct {v1, p0, v0}, Lcom/e39/ak/e39ibus/app/r1/c$s;-><init>(Lcom/e39/ak/e39ibus/app/r1/c;Landroid/widget/TableLayout;)V

    invoke-direct {p1, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 27
    invoke-virtual {p1}, Ljava/lang/Thread;->start()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 28
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method


# virtual methods
.method public A0()V
    .locals 2

    .line 1
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->A0()V

    const/4 v0, 0x0

    .line 2
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/r1/c;->m0:Z

    const-string v0, "FaultMemory"

    const-string v1, "onDestroy"

    .line 3
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public L0()V
    .locals 2

    .line 1
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->L0()V

    const/4 v0, 0x0

    .line 2
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/r1/c;->c0:Z

    .line 3
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/r1/c;->e0:Z

    .line 4
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v0

    invoke-static {v0}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v0

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/r1/c;->G0:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Lb/o/a/a;->e(Landroid/content/BroadcastReceiver;)V

    .line 5
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v0

    const-string v1, "I-BUS_App"

    invoke-static {v0, v1}, Lcom/e39/ak/e39ibus/app/h1;->a(Landroid/app/Activity;Ljava/lang/String;)V

    const-string v0, "FaultMemory"

    const-string v1, "onPause"

    .line 6
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public Q0()V
    .locals 3

    .line 1
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->Q0()V

    const-string v0, "FaultMemory"

    const-string v1, "onResume"

    .line 2
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    .line 3
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/r1/c;->g0:Z

    .line 4
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/r1/c;->j0:Z

    .line 5
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/r1/c;->k0:Z

    .line 6
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/r1/c;->c0:Z

    const/4 v1, 0x1

    .line 7
    sput-boolean v1, Lcom/e39/ak/e39ibus/app/r1/c;->e0:Z

    .line 8
    sget-boolean v1, Lcom/e39/ak/e39ibus/app/j2/a;->J0:Z

    if-eqz v1, :cond_0

    .line 9
    invoke-static {}, Lcom/e39/ak/e39ibus/app/j2/a;->Z2()V

    .line 10
    :cond_0
    sget-boolean v1, Lcom/e39/ak/e39ibus/app/j2/a;->L0:Z

    if-eqz v1, :cond_1

    .line 11
    invoke-static {}, Lcom/e39/ak/e39ibus/app/j2/a;->a3()V

    .line 12
    :cond_1
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/r1/c;->x0:Landroid/content/SharedPreferences;

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/r1/c;->E0:Ljava/lang/String;

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_2

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_2

    .line 13
    invoke-virtual {p0}, Lcom/e39/ak/e39ibus/app/r1/c;->W1()V

    .line 14
    :cond_2
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    const-string v1, "IBUS_FAULTS"

    .line 15
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "IBUS_IDENTITY"

    .line 16
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 17
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v1

    invoke-static {v1}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v1

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/r1/c;->G0:Landroid/content/BroadcastReceiver;

    invoke-virtual {v1, v2, v0}, Lb/o/a/a;->c(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)V

    .line 18
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v0

    const-string v1, "I-BUS_App_Control"

    invoke-static {v0, v1}, Lcom/e39/ak/e39ibus/app/h1;->a(Landroid/app/Activity;Ljava/lang/String;)V

    return-void
.end method

.method public W1()V
    .locals 3

    .line 1
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 2
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f120017

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 3
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f120117

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 4
    new-instance v1, Landroid/widget/CheckBox;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/widget/CheckBox;-><init>(Landroid/content/Context;)V

    const v2, 0x7f1204a8

    .line 5
    invoke-virtual {p0, v2}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/CheckBox;->setText(Ljava/lang/CharSequence;)V

    .line 6
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    .line 7
    new-instance v2, Lcom/e39/ak/e39ibus/app/r1/c$g;

    invoke-direct {v2, p0}, Lcom/e39/ak/e39ibus/app/r1/c$g;-><init>(Lcom/e39/ak/e39ibus/app/r1/c;)V

    invoke-virtual {v1, v2}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 8
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f120521

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/e39/ak/e39ibus/app/r1/c$h;

    invoke-direct {v2, p0}, Lcom/e39/ak/e39ibus/app/r1/c$h;-><init>(Lcom/e39/ak/e39ibus/app/r1/c;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 9
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method public X1()V
    .locals 3

    .line 1
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 2
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f120017

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 3
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f120118

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 4
    new-instance v1, Landroid/widget/CheckBox;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/widget/CheckBox;-><init>(Landroid/content/Context;)V

    const v2, 0x7f1204a8

    .line 5
    invoke-virtual {p0, v2}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/CheckBox;->setText(Ljava/lang/CharSequence;)V

    .line 6
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    .line 7
    new-instance v2, Lcom/e39/ak/e39ibus/app/r1/c$i;

    invoke-direct {v2, p0}, Lcom/e39/ak/e39ibus/app/r1/c$i;-><init>(Lcom/e39/ak/e39ibus/app/r1/c;)V

    invoke-virtual {v1, v2}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 8
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f120521

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/e39/ak/e39ibus/app/r1/c$j;

    invoke-direct {v2, p0}, Lcom/e39/ak/e39ibus/app/r1/c$j;-><init>(Lcom/e39/ak/e39ibus/app/r1/c;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 9
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method public a2([Ljava/lang/String;)V
    .locals 5

    .line 1
    new-instance v0, Landroid/widget/ArrayAdapter;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v1

    const v2, 0x1090011

    invoke-direct {v0, v1, v2}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I)V

    .line 2
    sget-boolean v1, Lcom/e39/ak/e39ibus/app/r1/c;->m0:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    .line 3
    array-length v1, p1

    if-lez v1, :cond_0

    .line 4
    array-length v1, p1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_2

    aget-object v4, p1, v3

    .line 5
    invoke-virtual {v0, v4}, Landroid/widget/ArrayAdapter;->add(Ljava/lang/Object;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 6
    :cond_0
    sget-object p1, Lcom/e39/ak/e39ibus/app/r1/b/g;->a:[Lcom/e39/ak/e39ibus/app/r1/b/g;

    array-length v1, p1

    const/4 v3, 0x0

    :goto_1
    if-ge v3, v1, :cond_2

    aget-object v4, p1, v3

    .line 7
    iget-object v4, v4, Lcom/e39/ak/e39ibus/app/r1/b/g;->b:Ljava/lang/String;

    invoke-virtual {v0, v4}, Landroid/widget/ArrayAdapter;->add(Ljava/lang/Object;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_1
    const-string p1, "DSP"

    .line 8
    invoke-virtual {v0, p1}, Landroid/widget/ArrayAdapter;->add(Ljava/lang/Object;)V

    const-string p1, "GM"

    .line 9
    invoke-virtual {v0, p1}, Landroid/widget/ArrayAdapter;->add(Ljava/lang/Object;)V

    const-string p1, "LCM/LSZ"

    .line 10
    invoke-virtual {v0, p1}, Landroid/widget/ArrayAdapter;->add(Ljava/lang/Object;)V

    const-string p1, "PDC"

    .line 11
    invoke-virtual {v0, p1}, Landroid/widget/ArrayAdapter;->add(Ljava/lang/Object;)V

    .line 12
    :cond_2
    new-instance p1, Lcom/e39/ak/e39ibus/app/r1/c$q;

    invoke-direct {p1, p0}, Lcom/e39/ak/e39ibus/app/r1/c$q;-><init>(Lcom/e39/ak/e39ibus/app/r1/c;)V

    invoke-virtual {v0, p1}, Landroid/widget/ArrayAdapter;->sort(Ljava/util/Comparator;)V

    const p1, 0x7f12009f

    .line 13
    invoke-virtual {p0, p1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1, v2}, Landroid/widget/ArrayAdapter;->insert(Ljava/lang/Object;I)V

    .line 14
    sget-boolean p1, Lcom/e39/ak/e39ibus/app/r1/c;->m0:Z

    if-eqz p1, :cond_3

    const p1, 0x7f12000a

    .line 15
    invoke-virtual {p0, p1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x1

    invoke-virtual {v0, p1, v1}, Landroid/widget/ArrayAdapter;->insert(Ljava/lang/Object;I)V

    .line 16
    :cond_3
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/r1/c;->r0:Landroid/widget/Spinner;

    invoke-virtual {p1, v0}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    return-void
.end method

.method b2()V
    .locals 8

    .line 1
    :try_start_0
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/r1/c;->y0:Landroid/widget/ScrollView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TableLayout;

    const-string v2, ""

    const/4 v3, 0x0

    .line 2
    :goto_0
    invoke-virtual {v0}, Landroid/widget/TableLayout;->getChildCount()I

    move-result v4

    if-ge v3, v4, :cond_2

    .line 3
    invoke-virtual {v0, v3}, Landroid/widget/TableLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/TableRow;

    const/4 v5, 0x0

    .line 4
    :goto_1
    invoke-virtual {v4}, Landroid/widget/TableRow;->getChildCount()I

    move-result v6

    if-ge v5, v6, :cond_1

    .line 5
    invoke-virtual {v4, v5}, Landroid/widget/TableRow;->getChildAt(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/TextView;

    .line 6
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 7
    invoke-virtual {v4}, Landroid/widget/TableRow;->getChildCount()I

    move-result v6

    add-int/lit8 v6, v6, -0x1

    if-eq v5, v6, :cond_0

    .line 8
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\t"

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_2

    .line 9
    :cond_0
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\n"

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :goto_2
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 10
    :cond_2
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/Activity;->getFilesDir()Ljava/io/File;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const v4, 0x7f120116

    invoke-virtual {p0, v4}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "_"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/e39/ak/e39ibus/app/r1/c;->p0:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ".txt"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 11
    new-instance v1, Lcom/e39/ak/e39ibus/app/t2/a;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v3

    invoke-direct {v1, v3}, Lcom/e39/ak/e39ibus/app/t2/a;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1, v0, v2}, Lcom/e39/ak/e39ibus/app/t2/a;->b(Ljava/io/File;Ljava/lang/String;)Z

    .line 12
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.SEND"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 13
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/16 v3, 0x18

    const-string v4, "android.intent.extra.STREAM"

    if-lt v2, v3, :cond_3

    .line 14
    :try_start_1
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v2

    const-string v3, "com.e39.ak.e39ibus.app.provider"

    invoke-static {v2, v3, v0}, Landroidx/core/content/FileProvider;->f(Landroid/content/Context;Ljava/lang/String;Ljava/io/File;)Landroid/net/Uri;

    move-result-object v0

    .line 15
    invoke-virtual {v1, v4, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    goto :goto_3

    .line 16
    :cond_3
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "file://"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    .line 17
    invoke-virtual {v1, v4, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    :goto_3
    const-string v2, "text/plain"

    .line 18
    invoke-virtual {v1, v2}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    const-string v2, "Share File"

    .line 19
    invoke-static {v1, v2}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object v1

    .line 20
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v2

    invoke-virtual {v2}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    const/high16 v3, 0x10000

    invoke-virtual {v2, v1, v3}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object v2

    .line 21
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_4
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/content/pm/ResolveInfo;

    .line 22
    iget-object v3, v3, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v3, v3, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    .line 23
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v4

    const/4 v5, 0x3

    invoke-virtual {v4, v3, v0, v5}, Landroid/app/Activity;->grantUriPermission(Ljava/lang/String;Landroid/net/Uri;I)V

    goto :goto_4

    .line 24
    :cond_4
    invoke-virtual {p0, v1}, Landroidx/fragment/app/Fragment;->O1(Landroid/content/Intent;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_5

    :catch_0
    move-exception v0

    .line 25
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_5
    return-void
.end method

.method public z0(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 2

    const p3, 0x7f0c0050

    const/4 v0, 0x0

    .line 1
    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    const-string p2, "FaultMemory"

    const-string p3, "onCreate"

    .line 2
    invoke-static {p2, p3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 3
    :try_start_0
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object p2

    check-cast p2, Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-virtual {p2}, Landroidx/appcompat/app/e;->J()Landroidx/appcompat/app/a;

    move-result-object p2

    const p3, 0x7f120116

    invoke-virtual {p0, p3}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Landroidx/appcompat/app/a;->y(Ljava/lang/CharSequence;)V
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p2

    .line 4
    invoke-virtual {p2}, Ljava/lang/NullPointerException;->printStackTrace()V

    :goto_0
    const p2, 0x7f09017e

    .line 5
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/Spinner;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/r1/c;->r0:Landroid/widget/Spinner;

    const p2, 0x7f090370

    .line 6
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/Button;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/r1/c;->s0:Landroid/widget/Button;

    const p2, 0x7f090384

    .line 7
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/Button;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/r1/c;->t0:Landroid/widget/Button;

    const p2, 0x7f0903c8

    .line 8
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/Button;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/r1/c;->u0:Landroid/widget/Button;

    const p2, 0x7f0901dc

    .line 9
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroidx/appcompat/widget/SwitchCompat;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/r1/c;->v0:Landroidx/appcompat/widget/SwitchCompat;

    const p2, 0x7f0903e9

    .line 10
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Lcom/google/android/material/floatingactionbutton/FloatingActionButton;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/r1/c;->w0:Lcom/google/android/material/floatingactionbutton/FloatingActionButton;

    const p2, 0x7f0901da

    .line 11
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ScrollView;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/r1/c;->y0:Landroid/widget/ScrollView;

    .line 12
    new-instance p2, Lcom/e39/ak/e39ibus/app/e1;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object p3

    invoke-direct {p2, p3}, Lcom/e39/ak/e39ibus/app/e1;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/r1/c;->B0:Lcom/e39/ak/e39ibus/app/e1;

    .line 13
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object p2

    invoke-static {p2}, Landroidx/preference/j;->b(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p2

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/r1/c;->x0:Landroid/content/SharedPreferences;

    const-string p3, "AvailableECUs"

    const-string v1, ""

    .line 14
    invoke-interface {p2, p3, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_1

    .line 15
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p3

    if-nez p3, :cond_0

    const-string p3, ";"

    .line 16
    invoke-virtual {p2, p3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p2}, Lcom/e39/ak/e39ibus/app/r1/c;->a2([Ljava/lang/String;)V

    goto :goto_1

    :cond_0
    new-array p2, v0, [Ljava/lang/String;

    .line 17
    invoke-virtual {p0, p2}, Lcom/e39/ak/e39ibus/app/r1/c;->a2([Ljava/lang/String;)V

    .line 18
    :cond_1
    :goto_1
    sget-object p2, Lcom/e39/ak/e39ibus/app/MainActivity;->x:Ljava/lang/String;

    const-string p3, "Light"

    invoke-virtual {p2, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_2

    .line 19
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/r1/c;->r0:Landroid/widget/Spinner;

    const p3, 0x7f060068

    invoke-virtual {p2, p3}, Landroid/widget/Spinner;->setPopupBackgroundResource(I)V

    .line 20
    :cond_2
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/r1/c;->s0:Landroid/widget/Button;

    new-instance p3, Lcom/e39/ak/e39ibus/app/r1/c$k;

    invoke-direct {p3, p0}, Lcom/e39/ak/e39ibus/app/r1/c$k;-><init>(Lcom/e39/ak/e39ibus/app/r1/c;)V

    invoke-virtual {p2, p3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 21
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/r1/c;->t0:Landroid/widget/Button;

    new-instance p3, Lcom/e39/ak/e39ibus/app/r1/c$l;

    invoke-direct {p3, p0}, Lcom/e39/ak/e39ibus/app/r1/c$l;-><init>(Lcom/e39/ak/e39ibus/app/r1/c;)V

    invoke-virtual {p2, p3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 22
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/r1/c;->u0:Landroid/widget/Button;

    new-instance p3, Lcom/e39/ak/e39ibus/app/r1/c$m;

    invoke-direct {p3, p0}, Lcom/e39/ak/e39ibus/app/r1/c$m;-><init>(Lcom/e39/ak/e39ibus/app/r1/c;)V

    invoke-virtual {p2, p3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 23
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/r1/c;->w0:Lcom/google/android/material/floatingactionbutton/FloatingActionButton;

    new-instance p3, Lcom/e39/ak/e39ibus/app/r1/c$n;

    invoke-direct {p3, p0}, Lcom/e39/ak/e39ibus/app/r1/c$n;-><init>(Lcom/e39/ak/e39ibus/app/r1/c;)V

    invoke-virtual {p2, p3}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 24
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/r1/c;->v0:Landroidx/appcompat/widget/SwitchCompat;

    new-instance p3, Lcom/e39/ak/e39ibus/app/r1/c$o;

    invoke-direct {p3, p0}, Lcom/e39/ak/e39ibus/app/r1/c$o;-><init>(Lcom/e39/ak/e39ibus/app/r1/c;)V

    invoke-virtual {p2, p3}, Landroid/widget/CompoundButton;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 25
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/r1/c;->r0:Landroid/widget/Spinner;

    new-instance p3, Lcom/e39/ak/e39ibus/app/r1/c$p;

    invoke-direct {p3, p0}, Lcom/e39/ak/e39ibus/app/r1/c$p;-><init>(Lcom/e39/ak/e39ibus/app/r1/c;)V

    invoke-virtual {p2, p3}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    .line 26
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/r1/c;->x0:Landroid/content/SharedPreferences;

    const p3, 0x7f120211

    invoke-virtual {p0, p3}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object p3

    const-string v0, "0"

    invoke-interface {p2, p3, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/r1/c;->o0:Ljava/lang/String;

    .line 27
    sget-boolean p2, Lcom/e39/ak/e39ibus/app/o1;->k3:Z

    if-eqz p2, :cond_3

    .line 28
    invoke-static {}, Lcom/e39/ak/e39ibus/app/o1;->e()V

    :cond_3
    return-object p1
.end method
