.class public Lcom/e39/ak/e39ibus/app/y0;
.super Landroidx/fragment/app/Fragment;
.source "CD_Changer_Fragment.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# static fields
.field public static final c0:Ljava/lang/String;

.field public static final d0:Ljava/lang/String;

.field public static final e0:Ljava/lang/String;

.field public static final f0:Ljava/lang/String;

.field public static final g0:Ljava/lang/String;

.field static final h0:Ljava/lang/String;

.field static final i0:Ljava/lang/String;


# instance fields
.field j0:Lcom/e39/ak/e39ibus/app/x0;

.field k0:Landroid/widget/ImageButton;

.field l0:Landroid/widget/ImageButton;

.field m0:Landroid/widget/ImageButton;

.field n0:Landroid/widget/ImageButton;

.field o0:Landroid/widget/ImageButton;

.field p0:Landroid/widget/Button;

.field q0:Landroid/widget/Button;

.field r0:Landroid/widget/Button;

.field s0:Landroid/widget/Button;

.field t0:Landroid/widget/Button;

.field u0:Landroid/widget/Button;

.field v0:Landroid/widget/Button;

.field w0:Landroid/widget/Button;

.field x0:Landroid/widget/TextView;

.field y0:Landroid/content/BroadcastReceiver;


# direct methods
.method private static constructor <clinit>()V
    .locals 2

    const-wide v0, 0x2d5e84d538230125L    # 3.745500671396741E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/e39/ak/e39ibus/app/y0;->c0:Ljava/lang/String;

    const-wide v0, 0x2d5e84cf38230125L    # 3.7454894353734897E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/e39/ak/e39ibus/app/y0;->d0:Ljava/lang/String;

    const-wide v0, 0x2d5e84c238230125L    # 3.7454650906564453E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/e39/ak/e39ibus/app/y0;->e0:Ljava/lang/String;

    const-wide v0, 0x2d5e84b038230125L    # 3.7454313825866915E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/e39/ak/e39ibus/app/y0;->f0:Ljava/lang/String;

    const-wide v0, 0x2d5e84a738230125L    # 3.7454145285518146E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/e39/ak/e39ibus/app/y0;->g0:Ljava/lang/String;

    const-wide v0, 0x2d5e8b7f38230125L    # 3.748695447341183E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/e39/ak/e39ibus/app/y0;->h0:Ljava/lang/String;

    const-wide v0, 0x2d5e8b7638230125L    # 3.748678593306306E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/e39/ak/e39ibus/app/y0;->i0:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Landroidx/fragment/app/Fragment;-><init>()V

    .line 2
    new-instance v0, Lcom/e39/ak/e39ibus/app/y0$a;

    invoke-direct {v0, p0}, Lcom/e39/ak/e39ibus/app/y0$a;-><init>(Lcom/e39/ak/e39ibus/app/y0;)V

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/y0;->y0:Landroid/content/BroadcastReceiver;

    return-void
.end method

.method public static U1(Landroid/view/View;IIII)V
    .locals 1

    .line 1
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    instance-of v0, v0, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v0, :cond_0

    .line 2
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 3
    invoke-virtual {v0, p1, p2, p3, p4}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    .line 4
    invoke-virtual {p0}, Landroid/view/View;->requestLayout()V

    :cond_0
    return-void
.end method

.method private V1(Landroid/view/View;)V
    .locals 0

    if-eqz p1, :cond_0

    .line 1
    invoke-virtual {p1, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_0
    return-void
.end method


# virtual methods
.method public L0()V
    .locals 3

    .line 1
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->L0()V

    const-wide v0, 0x2d5e845338230125L    # 3.745257224226297E-90

    .line 2
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    const-wide v1, 0x2d5e844538230125L    # 3.7452310068387107E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 3
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v0

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/y0;->y0:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Landroid/app/Activity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    return-void
.end method

.method public Q0()V
    .locals 5

    .line 1
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->Q0()V

    const-wide v0, 0x2d5e85b138230125L    # 3.745912658915954E-90

    .line 2
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    const-wide v1, 0x2d5e85ab38230125L    # 3.7459014228927026E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 3
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    const-wide v1, 0x2d5e85a338230125L    # 3.7458864415283676E-90

    .line 4
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 5
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v0

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/y0;->y0:Landroid/content/BroadcastReceiver;

    new-instance v2, Landroid/content/IntentFilter;

    const-wide v3, 0x2d5e847b38230125L    # 3.745332131047972E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/Activity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 6
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/y0;->j0:Lcom/e39/ak/e39ibus/app/x0;

    invoke-virtual {v0}, Lcom/e39/ak/e39ibus/app/x0;->o()V

    .line 7
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/e39/ak/e39ibus/app/y0$d;

    invoke-direct {v1, p0}, Lcom/e39/ak/e39ibus/app/y0$d;-><init>(Lcom/e39/ak/e39ibus/app/y0;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 8
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public T1(Landroid/view/View;)V
    .locals 1
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "ClickableViewAccessibility"
        }
    .end annotation

    const v0, 0x7f09012b

    .line 1
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageButton;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/y0;->k0:Landroid/widget/ImageButton;

    const v0, 0x7f09012d

    .line 2
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageButton;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/y0;->l0:Landroid/widget/ImageButton;

    const v0, 0x7f09012c

    .line 3
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageButton;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/y0;->m0:Landroid/widget/ImageButton;

    const v0, 0x7f09012a

    .line 4
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageButton;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/y0;->n0:Landroid/widget/ImageButton;

    const v0, 0x7f09012f

    .line 5
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageButton;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/y0;->o0:Landroid/widget/ImageButton;

    const v0, 0x7f090122

    .line 6
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/y0;->p0:Landroid/widget/Button;

    const v0, 0x7f090123

    .line 7
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/y0;->q0:Landroid/widget/Button;

    const v0, 0x7f090124

    .line 8
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/y0;->r0:Landroid/widget/Button;

    const v0, 0x7f090125

    .line 9
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/y0;->s0:Landroid/widget/Button;

    const v0, 0x7f090126

    .line 10
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/y0;->t0:Landroid/widget/Button;

    const v0, 0x7f090127

    .line 11
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/y0;->u0:Landroid/widget/Button;

    const v0, 0x7f090131

    .line 12
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/y0;->v0:Landroid/widget/Button;

    const v0, 0x7f09012e

    .line 13
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/y0;->w0:Landroid/widget/Button;

    const v0, 0x7f090130

    .line 14
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/y0;->x0:Landroid/widget/TextView;

    .line 15
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/y0;->k0:Landroid/widget/ImageButton;

    invoke-direct {p0, p1}, Lcom/e39/ak/e39ibus/app/y0;->V1(Landroid/view/View;)V

    .line 16
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/y0;->l0:Landroid/widget/ImageButton;

    invoke-direct {p0, p1}, Lcom/e39/ak/e39ibus/app/y0;->V1(Landroid/view/View;)V

    .line 17
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/y0;->m0:Landroid/widget/ImageButton;

    invoke-direct {p0, p1}, Lcom/e39/ak/e39ibus/app/y0;->V1(Landroid/view/View;)V

    .line 18
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/y0;->n0:Landroid/widget/ImageButton;

    new-instance v0, Lcom/e39/ak/e39ibus/app/y0$b;

    invoke-direct {v0, p0}, Lcom/e39/ak/e39ibus/app/y0$b;-><init>(Lcom/e39/ak/e39ibus/app/y0;)V

    invoke-virtual {p1, v0}, Landroid/widget/ImageButton;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 19
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/y0;->o0:Landroid/widget/ImageButton;

    new-instance v0, Lcom/e39/ak/e39ibus/app/y0$c;

    invoke-direct {v0, p0}, Lcom/e39/ak/e39ibus/app/y0$c;-><init>(Lcom/e39/ak/e39ibus/app/y0;)V

    invoke-virtual {p1, v0}, Landroid/widget/ImageButton;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 20
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/y0;->p0:Landroid/widget/Button;

    invoke-direct {p0, p1}, Lcom/e39/ak/e39ibus/app/y0;->V1(Landroid/view/View;)V

    .line 21
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/y0;->q0:Landroid/widget/Button;

    invoke-direct {p0, p1}, Lcom/e39/ak/e39ibus/app/y0;->V1(Landroid/view/View;)V

    .line 22
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/y0;->r0:Landroid/widget/Button;

    invoke-direct {p0, p1}, Lcom/e39/ak/e39ibus/app/y0;->V1(Landroid/view/View;)V

    .line 23
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/y0;->s0:Landroid/widget/Button;

    invoke-direct {p0, p1}, Lcom/e39/ak/e39ibus/app/y0;->V1(Landroid/view/View;)V

    .line 24
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/y0;->t0:Landroid/widget/Button;

    invoke-direct {p0, p1}, Lcom/e39/ak/e39ibus/app/y0;->V1(Landroid/view/View;)V

    .line 25
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/y0;->u0:Landroid/widget/Button;

    invoke-direct {p0, p1}, Lcom/e39/ak/e39ibus/app/y0;->V1(Landroid/view/View;)V

    .line 26
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/y0;->v0:Landroid/widget/Button;

    invoke-direct {p0, p1}, Lcom/e39/ak/e39ibus/app/y0;->V1(Landroid/view/View;)V

    .line 27
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/y0;->w0:Landroid/widget/Button;

    invoke-direct {p0, p1}, Lcom/e39/ak/e39ibus/app/y0;->V1(Landroid/view/View;)V

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 4

    .line 1
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    const/4 v0, 0x0

    const v1, 0x7f1201c2

    packed-switch p1, :pswitch_data_0

    :pswitch_0
    goto/16 :goto_0

    .line 2
    :pswitch_1
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/y0;->j0:Lcom/e39/ak/e39ibus/app/x0;

    invoke-virtual {p1}, Lcom/e39/ak/e39ibus/app/x0;->p()V

    .line 3
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object p1

    invoke-static {p1}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-virtual {p0, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    const-wide v2, 0x2d5e84f038230125L    # 3.7455512335013716E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-interface {p1, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-wide v1, 0x2d5e84ef38230125L    # 3.7455493608308298E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 4
    sget-object p1, Lcom/e39/ak/e39ibus/app/f1/a;->d:[I

    invoke-static {p1}, Lcom/e39/ak/e39ibus/app/o1;->l0([I)[I

    move-result-object p1

    invoke-static {p1, v0}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    .line 5
    new-instance p1, Lcom/e39/ak/e39ibus/app/e1;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v0

    invoke-direct {p1, v0}, Lcom/e39/ak/e39ibus/app/e1;-><init>(Landroid/content/Context;)V

    const v0, 0x7f1200cf

    invoke-virtual {p0, v0}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/e39/ak/e39ibus/app/e1;->c(Ljava/lang/String;)V

    .line 6
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object p1

    invoke-static {p1}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-wide v0, 0x2d5e84ea38230125L    # 3.7455399974781204E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    const-wide v1, 0x2d5e84df38230125L    # 3.7455193981021597E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto/16 :goto_0

    .line 7
    :pswitch_2
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/y0;->j0:Lcom/e39/ak/e39ibus/app/x0;

    iget-boolean v0, p1, Lcom/e39/ak/e39ibus/app/x0;->c:Z

    if-eqz v0, :cond_0

    .line 8
    invoke-virtual {p1}, Lcom/e39/ak/e39ibus/app/x0;->k()V

    goto/16 :goto_0

    .line 9
    :cond_0
    invoke-virtual {p1}, Lcom/e39/ak/e39ibus/app/x0;->l()V

    goto/16 :goto_0

    .line 10
    :pswitch_3
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/y0;->j0:Lcom/e39/ak/e39ibus/app/x0;

    invoke-virtual {p1}, Lcom/e39/ak/e39ibus/app/x0;->j()V

    goto/16 :goto_0

    .line 11
    :pswitch_4
    sget-boolean p1, Lcom/e39/ak/e39ibus/app/x0;->a:Z

    if-eqz p1, :cond_1

    .line 12
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/y0;->j0:Lcom/e39/ak/e39ibus/app/x0;

    invoke-virtual {p1}, Lcom/e39/ak/e39ibus/app/x0;->i()V

    goto/16 :goto_0

    .line 13
    :cond_1
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/y0;->j0:Lcom/e39/ak/e39ibus/app/x0;

    invoke-virtual {p1}, Lcom/e39/ak/e39ibus/app/x0;->m()V

    .line 14
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object p1

    invoke-static {p1}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-virtual {p0, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    const-wide v2, 0x2d5e844238230125L    # 3.745225388827085E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-interface {p1, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-wide v1, 0x2d5e843938230125L    # 3.745208534792208E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 15
    sget-object p1, Lcom/e39/ak/e39ibus/app/f1/a;->e:[I

    invoke-static {p1}, Lcom/e39/ak/e39ibus/app/o1;->l0([I)[I

    move-result-object p1

    invoke-static {p1, v0}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    .line 16
    new-instance p1, Lcom/e39/ak/e39ibus/app/e1;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v0

    invoke-direct {p1, v0}, Lcom/e39/ak/e39ibus/app/e1;-><init>(Landroid/content/Context;)V

    const v0, 0x7f1200ce

    invoke-virtual {p0, v0}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/e39/ak/e39ibus/app/e1;->c(Ljava/lang/String;)V

    .line 17
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object p1

    invoke-static {p1}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-wide v0, 0x2d5e843438230125L    # 3.7451991714394988E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    const-wide v1, 0x2d5e842938230125L    # 3.745178572063538E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto/16 :goto_0

    .line 18
    :pswitch_5
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/y0;->j0:Lcom/e39/ak/e39ibus/app/x0;

    invoke-virtual {p1}, Lcom/e39/ak/e39ibus/app/x0;->h()V

    goto/16 :goto_0

    .line 19
    :pswitch_6
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/y0;->j0:Lcom/e39/ak/e39ibus/app/x0;

    const/4 v0, 0x6

    invoke-virtual {p1, v0}, Lcom/e39/ak/e39ibus/app/x0;->a(I)Ljava/lang/String;

    move-result-object p1

    const-wide v0, 0x2d5e84f938230125L    # 3.7455680875362485E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2

    .line 20
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/y0;->x0:Landroid/widget/TextView;

    const-wide v0, 0x2d5e84f838230125L    # 3.7455662148657066E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_0

    .line 21
    :pswitch_7
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/y0;->j0:Lcom/e39/ak/e39ibus/app/x0;

    const/4 v0, 0x5

    invoke-virtual {p1, v0}, Lcom/e39/ak/e39ibus/app/x0;->a(I)Ljava/lang/String;

    move-result-object p1

    const-wide v0, 0x2d5e840638230125L    # 3.7451130285945724E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2

    .line 22
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/y0;->x0:Landroid/widget/TextView;

    const-wide v0, 0x2d5e840138230125L    # 3.745103665241863E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_0

    .line 23
    :pswitch_8
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/y0;->j0:Lcom/e39/ak/e39ibus/app/x0;

    const/4 v0, 0x4

    invoke-virtual {p1, v0}, Lcom/e39/ak/e39ibus/app/x0;->a(I)Ljava/lang/String;

    move-result-object p1

    const-wide v0, 0x2d5e840f38230125L    # 3.7451298826294493E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2

    .line 24
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/y0;->x0:Landroid/widget/TextView;

    const-wide v0, 0x2d5e840e38230125L    # 3.7451280099589075E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 25
    :pswitch_9
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/y0;->j0:Lcom/e39/ak/e39ibus/app/x0;

    const/4 v0, 0x3

    invoke-virtual {p1, v0}, Lcom/e39/ak/e39ibus/app/x0;->a(I)Ljava/lang/String;

    move-result-object p1

    const-wide v0, 0x2d5e841438230125L    # 3.7451392459821587E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2

    .line 26
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/y0;->x0:Landroid/widget/TextView;

    const-wide v0, 0x2d5e841738230125L    # 3.7451448639937843E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 27
    :pswitch_a
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/y0;->j0:Lcom/e39/ak/e39ibus/app/x0;

    const/4 v0, 0x2

    invoke-virtual {p1, v0}, Lcom/e39/ak/e39ibus/app/x0;->a(I)Ljava/lang/String;

    move-result-object p1

    const-wide v0, 0x2d5e841d38230125L    # 3.7451561000170356E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2

    .line 28
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/y0;->x0:Landroid/widget/TextView;

    const-wide v0, 0x2d5e841c38230125L    # 3.7451542273464937E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 29
    :pswitch_b
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/y0;->j0:Lcom/e39/ak/e39ibus/app/x0;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcom/e39/ak/e39ibus/app/x0;->a(I)Ljava/lang/String;

    move-result-object p1

    const-wide v0, 0x2d5e842a38230125L    # 3.74518044473408E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2

    .line 30
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/y0;->x0:Landroid/widget/TextView;

    const-wide v0, 0x2d5e842538230125L    # 3.7451710813813706E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_2
    :goto_0
    return-void

    :pswitch_data_0
    .packed-switch 0x7f090122
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_0
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method public z0(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 1

    const p3, 0x7f0c0045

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

    const p3, 0x7f12004e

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

    invoke-static {p1, v0, p2, v0, v0}, Lcom/e39/ak/e39ibus/app/y0;->U1(Landroid/view/View;IIII)V

    .line 5
    new-instance p2, Lcom/e39/ak/e39ibus/app/x0;

    invoke-direct {p2}, Lcom/e39/ak/e39ibus/app/x0;-><init>()V

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/y0;->j0:Lcom/e39/ak/e39ibus/app/x0;

    .line 6
    invoke-virtual {p0, p1}, Lcom/e39/ak/e39ibus/app/y0;->T1(Landroid/view/View;)V

    return-object p1
.end method
