.class public Lcom/e39/ak/e39ibus/app/p1;
.super Ljava/lang/Object;
.source "IBUSMessageHandling.java"


# static fields
.field public static final A:Ljava/lang/String;

.field public static final B:Ljava/lang/String;

.field static final C:Ljava/lang/String;

.field static final D:Ljava/lang/String;

.field static final E:Ljava/lang/String;

.field static final F:Ljava/lang/String;

.field static final G:Ljava/lang/String;

.field static final H:Ljava/lang/String;

.field public static I:Z

.field public static final a:Ljava/lang/String;

.field public static final b:Ljava/lang/String;

.field public static final c:Ljava/lang/String;

.field public static final d:Ljava/lang/String;

.field public static final e:Ljava/lang/String;

.field public static final f:Ljava/lang/String;

.field public static final g:Ljava/lang/String;

.field public static final h:Ljava/lang/String;

.field public static final i:Ljava/lang/String;

.field public static final j:Ljava/lang/String;

.field public static final k:Ljava/lang/String;

.field public static final l:Ljava/lang/String;

.field public static final m:Ljava/lang/String;

.field public static final n:Ljava/lang/String;

.field public static final o:Ljava/lang/String;

.field public static final p:Ljava/lang/String;

.field public static final q:Ljava/lang/String;

.field public static final r:Ljava/lang/String;

.field public static final s:Ljava/lang/String;

.field public static final t:Ljava/lang/String;

.field public static final u:Ljava/lang/String;

.field public static final v:Ljava/lang/String;

.field public static final w:Ljava/lang/String;

.field public static final x:Ljava/lang/String;

.field public static final y:Ljava/lang/String;

.field public static final z:Ljava/lang/String;


# instance fields
.field J:Landroid/os/Handler;

.field K:Landroid/content/Context;

.field L:Lcom/e39/ak/e39ibus/app/x0;

.field M:Landroid/content/SharedPreferences;

.field N:Lcom/e39/ak/e39ibus/app/g3/a;

.field O:Lcom/e39/ak/e39ibus/app/e1;

.field P:I

.field Q:Lcom/e39/ak/e39ibus/app/y1;

.field R:Landroid/os/CountDownTimer;

.field private S:Lcom/e39/ak/e39ibus/app/f3/b;

.field T:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const-wide v0, 0x2d5ec53038230125L    # 3.7763529185741625E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/e39/ak/e39ibus/app/p1;->a:Ljava/lang/String;

    const-wide v0, 0x2d5ec50f38230125L    # 3.7762911204462806E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/e39/ak/e39ibus/app/p1;->b:Ljava/lang/String;

    const-wide v0, 0x2d5ec5e638230125L    # 3.776693744612784E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/e39/ak/e39ibus/app/p1;->c:Ljava/lang/String;

    const-wide v0, 0x2d5ec5c238230125L    # 3.7766263284732766E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/e39/ak/e39ibus/app/p1;->d:Ljava/lang/String;

    const-wide v0, 0x2d5ec59838230125L    # 3.7765476763105177E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/e39/ak/e39ibus/app/p1;->e:Ljava/lang/String;

    const-wide v0, 0x2d5ec47138230125L    # 3.775995238500664E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/e39/ak/e39ibus/app/p1;->f:Ljava/lang/String;

    const-wide v0, 0x2d5ec44d38230125L    # 3.7759278223611565E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/e39/ak/e39ibus/app/p1;->g:Ljava/lang/String;

    const-wide v0, 0x2d5ec42438230125L    # 3.7758510428689395E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/e39/ak/e39ibus/app/p1;->h:Ljava/lang/String;

    const-wide v0, 0x2d5ec40038230125L    # 3.775783626729432E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/e39/ak/e39ibus/app/p1;->i:Ljava/lang/String;

    const-wide v0, 0x2d5ec4dc38230125L    # 3.776195614248645E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/e39/ak/e39ibus/app/p1;->j:Ljava/lang/String;

    const-wide v0, 0x2d5ec4bb38230125L    # 3.776133816120763E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/e39/ak/e39ibus/app/p1;->k:Ljava/lang/String;

    const-wide v0, 0x2d5ec49138230125L    # 3.776055163958004E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/e39/ak/e39ibus/app/p1;->l:Ljava/lang/String;

    const-wide v0, 0x2d5ecb6938230125L    # 3.7793360827473724E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/e39/ak/e39ibus/app/p1;->m:Ljava/lang/String;

    const-wide v0, 0x2d5ecb4638230125L    # 3.7792705392784067E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/e39/ak/e39ibus/app/p1;->n:Ljava/lang/String;

    const-wide v0, 0x2d5ecb2038230125L    # 3.7791993777978154E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/e39/ak/e39ibus/app/p1;->o:Ljava/lang/String;

    const-wide v0, 0x2d5ecbf938230125L    # 3.7796057473054027E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/e39/ak/e39ibus/app/p1;->p:Ljava/lang/String;

    const-wide v0, 0x2d5ecbd738230125L    # 3.779542076506979E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/e39/ak/e39ibus/app/p1;->q:Ljava/lang/String;

    const-wide v0, 0x2d5ecbad38230125L    # 3.77946342434422E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/e39/ak/e39ibus/app/p1;->r:Ljava/lang/String;

    const-wide v0, 0x2d5ecb8b38230125L    # 3.7793997535457962E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/e39/ak/e39ibus/app/p1;->s:Ljava/lang/String;

    const-wide v0, 0x2d5eca6338230125L    # 3.7788454430654007E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/e39/ak/e39ibus/app/p1;->t:Ljava/lang/String;

    const-wide v0, 0x2d5eca3b38230125L    # 3.7787705362437256E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/e39/ak/e39ibus/app/p1;->u:Ljava/lang/String;

    const-wide v0, 0x2d5eca1738230125L    # 3.778703120104218E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/e39/ak/e39ibus/app/p1;->v:Ljava/lang/String;

    const-wide v0, 0x2d5ecaed38230125L    # 3.7791038716001797E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/e39/ak/e39ibus/app/p1;->w:Ljava/lang/String;

    const-wide v0, 0x2d5ecac938230125L    # 3.779036455460672E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/e39/ak/e39ibus/app/p1;->x:Ljava/lang/String;

    const-wide v0, 0x2d5ecaa438230125L    # 3.7789671666506227E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/e39/ak/e39ibus/app/p1;->y:Ljava/lang/String;

    const-wide v0, 0x2d5ec97c38230125L    # 3.778412856170227E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/e39/ak/e39ibus/app/p1;->z:Ljava/lang/String;

    const-wide v0, 0x2d5ec95a38230125L    # 3.7783491853718033E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/e39/ak/e39ibus/app/p1;->A:Ljava/lang/String;

    const-wide v0, 0x2d5ec93038230125L    # 3.7782705332090445E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/e39/ak/e39ibus/app/p1;->B:Ljava/lang/String;

    const-wide v0, 0x2d5ec90c38230125L    # 3.778203117069537E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/e39/ak/e39ibus/app/p1;->C:Ljava/lang/String;

    const-wide v0, 0x2d5ec9e838230125L    # 3.77861510458875E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/e39/ak/e39ibus/app/p1;->D:Ljava/lang/String;

    const-wide v0, 0x2d5ec9c638230125L    # 3.778551433790326E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/e39/ak/e39ibus/app/p1;->E:Ljava/lang/String;

    const-wide v0, 0x2d5ec99838230125L    # 3.7784652909453997E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/e39/ak/e39ibus/app/p1;->F:Ljava/lang/String;

    const-wide v0, 0x2d5ec87738230125L    # 3.7779240891587972E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/e39/ak/e39ibus/app/p1;->G:Ljava/lang/String;

    const-wide v0, 0x2d5ec84f38230125L    # 3.777849182337122E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/e39/ak/e39ibus/app/p1;->H:Ljava/lang/String;

    const/4 v0, 0x0

    .line 1
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/p1;->I:Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/os/Handler;)V
    .locals 7

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    new-instance v6, Lcom/e39/ak/e39ibus/app/p1$a;

    const-wide/16 v2, 0x7d0

    const-wide/16 v4, 0x3e8

    move-object v0, v6

    move-object v1, p0

    invoke-direct/range {v0 .. v5}, Lcom/e39/ak/e39ibus/app/p1$a;-><init>(Lcom/e39/ak/e39ibus/app/p1;JJ)V

    iput-object v6, p0, Lcom/e39/ak/e39ibus/app/p1;->R:Landroid/os/CountDownTimer;

    const-wide v0, 0x2d5ec33338230125L    # 3.775399729268347E-90

    .line 3
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/p1;->T:Ljava/lang/String;

    .line 4
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/p1;->K:Landroid/content/Context;

    .line 5
    new-instance v0, Lcom/e39/ak/e39ibus/app/x0;

    invoke-direct {v0}, Lcom/e39/ak/e39ibus/app/x0;-><init>()V

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/p1;->L:Lcom/e39/ak/e39ibus/app/x0;

    .line 6
    invoke-static {p1}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/p1;->M:Landroid/content/SharedPreferences;

    .line 7
    new-instance v0, Lcom/e39/ak/e39ibus/app/f3/b;

    invoke-direct {v0}, Lcom/e39/ak/e39ibus/app/f3/b;-><init>()V

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/p1;->S:Lcom/e39/ak/e39ibus/app/f3/b;

    .line 8
    new-instance v1, Lcom/e39/ak/e39ibus/app/g3/a;

    invoke-direct {v1, v0, p1}, Lcom/e39/ak/e39ibus/app/g3/a;-><init>(Lcom/e39/ak/e39ibus/app/f3/b;Landroid/content/Context;)V

    iput-object v1, p0, Lcom/e39/ak/e39ibus/app/p1;->N:Lcom/e39/ak/e39ibus/app/g3/a;

    .line 9
    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/p1;->J:Landroid/os/Handler;

    .line 10
    new-instance p1, Lcom/e39/ak/e39ibus/app/e1;

    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/p1;->K:Landroid/content/Context;

    invoke-direct {p1, p2}, Lcom/e39/ak/e39ibus/app/e1;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/p1;->O:Lcom/e39/ak/e39ibus/app/e1;

    return-void
.end method

.method static synthetic a(Lcom/e39/ak/e39ibus/app/p1;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lcom/e39/ak/e39ibus/app/p1;->c()V

    return-void
.end method

.method static synthetic b(Lcom/e39/ak/e39ibus/app/p1;I)Ljava/lang/String;
    .locals 0

    .line 1
    invoke-direct {p0, p1}, Lcom/e39/ak/e39ibus/app/p1;->d(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private c()V
    .locals 5

    .line 1
    sget-object v0, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/p1;->K:Landroid/content/Context;

    const v2, 0x7f12017b

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 2
    sget-object v0, Lcom/e39/ak/e39ibus/app/MainActivity;->x:Ljava/lang/String;

    const-wide v1, 0x2d5ec6af38230125L    # 3.7770701513917014E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    const v2, 0x7f120255

    if-nez v0, :cond_1

    sget-boolean v0, Lcom/e39/ak/e39ibus/app/o1$n;->d:Z

    if-nez v0, :cond_1

    sget-boolean v0, Lcom/e39/ak/e39ibus/app/o1$n;->e:Z

    if-nez v0, :cond_1

    .line 3
    sget-object v0, Lcom/e39/ak/e39ibus/app/MainActivity;->x:Ljava/lang/String;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/p1;->T:Ljava/lang/String;

    const-wide v3, 0x2d5ec6a538230125L    # 3.7770514246862826E-90

    .line 4
    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/e39/ak/e39ibus/app/MainActivity;->x:Ljava/lang/String;

    .line 5
    sget-object v0, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-direct {p0, v2}, Lcom/e39/ak/e39ibus/app/p1;->d(I)Ljava/lang/String;

    move-result-object v2

    const-wide v3, 0x2d5ec6a338230125L    # 3.777047679345199E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 6
    sget-boolean v0, Lcom/e39/ak/e39ibus/app/o1;->s:Z

    if-nez v0, :cond_0

    .line 7
    new-instance v0, Landroid/content/Intent;

    const-wide v1, 0x2d5ec69938230125L    # 3.77702895263978E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 8
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/p1;->K:Landroid/content/Context;

    invoke-static {v1}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v1

    invoke-virtual {v1, v0}, Lb/o/a/a;->d(Landroid/content/Intent;)Z

    goto :goto_0

    .line 9
    :cond_0
    sput-boolean v1, Lcom/e39/ak/e39ibus/app/j2/a;->B0:Z

    goto :goto_0

    .line 10
    :cond_1
    sget-object v0, Lcom/e39/ak/e39ibus/app/MainActivity;->x:Ljava/lang/String;

    const-wide v3, 0x2d5ec57038230125L    # 3.7764727694888427E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    sget-boolean v0, Lcom/e39/ak/e39ibus/app/o1$n;->d:Z

    if-nez v0, :cond_2

    sget-boolean v0, Lcom/e39/ak/e39ibus/app/o1$n;->e:Z

    if-eqz v0, :cond_4

    .line 11
    :cond_2
    sget-object v0, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-direct {p0, v2}, Lcom/e39/ak/e39ibus/app/p1;->d(I)Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/p1;->T:Ljava/lang/String;

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 12
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/p1;->T:Ljava/lang/String;

    sput-object v0, Lcom/e39/ak/e39ibus/app/MainActivity;->x:Ljava/lang/String;

    .line 13
    sget-boolean v0, Lcom/e39/ak/e39ibus/app/o1;->s:Z

    if-nez v0, :cond_3

    .line 14
    new-instance v0, Landroid/content/Intent;

    const-wide v1, 0x2d5ec56e38230125L    # 3.776469024147759E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 15
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/p1;->K:Landroid/content/Context;

    invoke-static {v1}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v1

    invoke-virtual {v1, v0}, Lb/o/a/a;->d(Landroid/content/Intent;)Z

    goto :goto_0

    .line 16
    :cond_3
    sput-boolean v1, Lcom/e39/ak/e39ibus/app/j2/a;->B0:Z

    :cond_4
    :goto_0
    return-void
.end method

.method private d(I)Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/p1;->K:Landroid/content/Context;

    invoke-virtual {v0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method public e(Ljava/lang/String;)V
    .locals 2

    .line 1
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/e39/ak/e39ibus/app/p1$b;

    invoke-direct {v1, p0, p1}, Lcom/e39/ak/e39ibus/app/p1$b;-><init>(Lcom/e39/ak/e39ibus/app/p1;Ljava/lang/String;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 2
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public f(Landroid/content/Context;)Z
    .locals 2

    .line 1
    invoke-static {p1}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    const-wide v0, 0x2d5ec77d38230125L    # 3.777455921523328E-90

    .line 2
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    return p1
.end method

.method public g(I[I)V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/p1;->J:Landroid/os/Handler;

    if-eqz v0, :cond_0

    .line 2
    new-instance v0, Landroid/os/Message;

    invoke-direct {v0}, Landroid/os/Message;-><init>()V

    .line 3
    iput-object p2, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 4
    iput p1, v0, Landroid/os/Message;->what:I

    .line 5
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/p1;->J:Landroid/os/Handler;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    goto :goto_0

    :cond_0
    const-wide p1, 0x2d5ec54138230125L    # 3.7763847539733744E-90

    .line 6
    invoke-static {p1, p2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    const-wide v0, 0x2d5ec53838230125L    # 3.7763678999384976E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method

.method public h(Ljava/lang/String;[IZ)V
    .locals 11

    .line 1
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-wide v1, 0x2d5ec31a38230125L    # 3.7753529125048003E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 2
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/p1;->K:Landroid/content/Context;

    invoke-static {v1}, Landroid/appwidget/AppWidgetManager;->getInstance(Landroid/content/Context;)Landroid/appwidget/AppWidgetManager;

    move-result-object v1

    new-instance v2, Landroid/content/ComponentName;

    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/p1;->K:Landroid/content/Context;

    const-class v4, Lcom/e39/ak/e39ibus/app/Widget/IBUSAppWidget;

    invoke-direct {v2, v3, v4}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v1, v2}, Landroid/appwidget/AppWidgetManager;->getAppWidgetIds(Landroid/content/ComponentName;)[I

    move-result-object v1

    const-wide v2, 0x2d5ec3ec38230125L    # 3.7757461733185944E-90

    .line 3
    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[I)Landroid/content/Intent;

    .line 4
    new-instance v1, Landroid/content/Intent;

    const-wide v2, 0x2d5ec3e338230125L    # 3.7757293192837175E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    if-eqz p3, :cond_0

    .line 5
    iget-object p3, p0, Lcom/e39/ak/e39ibus/app/p1;->K:Landroid/content/Context;

    invoke-virtual {p3, v0}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    .line 6
    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result p3

    const v0, -0x5d720756

    const/4 v2, -0x1

    const/4 v3, 0x2

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-eq p3, v0, :cond_3

    const v0, 0x130d0

    if-eq p3, v0, :cond_2

    const v0, 0x85b4ef8

    if-eq p3, v0, :cond_1

    goto :goto_0

    :cond_1
    const-wide v6, 0x2d5ec3b338230125L    # 3.7756394310977074E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4

    const/4 p1, 0x2

    goto :goto_1

    :cond_2
    const-wide v6, 0x2d5ec3bf38230125L    # 3.77566190314421E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4

    const/4 p1, 0x0

    goto :goto_1

    :cond_3
    const-wide v6, 0x2d5ec3bb38230125L    # 3.7756544124620425E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4

    const/4 p1, 0x1

    goto :goto_1

    :cond_4
    :goto_0
    const/4 p1, -0x1

    :goto_1
    if-eqz p1, :cond_18

    const p3, 0x7f12023a

    if-eq p1, v5, :cond_17

    if-eq p1, v3, :cond_5

    goto/16 :goto_10

    .line 7
    :cond_5
    array-length p1, p2

    const/16 v0, 0xb

    const v2, 0x7f12016e

    const v3, 0x7f1201b3

    const v6, 0x7f1201af

    if-le p1, v0, :cond_f

    .line 8
    invoke-static {p2}, Lcom/e39/ak/e39ibus/app/o1;->F0([I)I

    move-result p1

    .line 9
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/p1;->M:Landroid/content/SharedPreferences;

    invoke-direct {p0, v6}, Lcom/e39/ak/e39ibus/app/p1;->d(I)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p2, v0, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p2

    if-lez p2, :cond_6

    .line 10
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/p1;->M:Landroid/content/SharedPreferences;

    invoke-direct {p0, v6}, Lcom/e39/ak/e39ibus/app/p1;->d(I)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p2, v0, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p2

    goto :goto_2

    :cond_6
    const/4 p2, 0x0

    .line 11
    :goto_2
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/p1;->M:Landroid/content/SharedPreferences;

    invoke-direct {p0, v3}, Lcom/e39/ak/e39ibus/app/p1;->d(I)Ljava/lang/String;

    move-result-object v7

    invoke-interface {v0, v7, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    if-lez v0, :cond_7

    .line 12
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/p1;->M:Landroid/content/SharedPreferences;

    invoke-direct {p0, v3}, Lcom/e39/ak/e39ibus/app/p1;->d(I)Ljava/lang/String;

    move-result-object v7

    invoke-interface {v0, v7, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    goto :goto_3

    :cond_7
    const/4 v0, 0x0

    .line 13
    :goto_3
    iget-object v7, p0, Lcom/e39/ak/e39ibus/app/p1;->M:Landroid/content/SharedPreferences;

    invoke-direct {p0, v2}, Lcom/e39/ak/e39ibus/app/p1;->d(I)Ljava/lang/String;

    move-result-object v8

    invoke-interface {v7, v8, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v7

    if-lez v7, :cond_8

    .line 14
    iget-object v7, p0, Lcom/e39/ak/e39ibus/app/p1;->M:Landroid/content/SharedPreferences;

    invoke-direct {p0, v2}, Lcom/e39/ak/e39ibus/app/p1;->d(I)Ljava/lang/String;

    move-result-object v8

    invoke-interface {v7, v8, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v7

    goto :goto_4

    :cond_8
    const/4 v7, 0x0

    .line 15
    :goto_4
    iget v8, p0, Lcom/e39/ak/e39ibus/app/p1;->P:I

    if-ge p1, v8, :cond_9

    sub-int v9, v8, p1

    add-int/2addr p2, v9

    sub-int v9, v8, p1

    add-int/2addr v0, v9

    sub-int/2addr v8, p1

    add-int/2addr v7, v8

    .line 16
    :cond_9
    iget-object v8, p0, Lcom/e39/ak/e39ibus/app/p1;->M:Landroid/content/SharedPreferences;

    invoke-interface {v8}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v8

    invoke-direct {p0, v6}, Lcom/e39/ak/e39ibus/app/p1;->d(I)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v8, v6, p2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v6

    invoke-interface {v6}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 17
    iget-object v6, p0, Lcom/e39/ak/e39ibus/app/p1;->M:Landroid/content/SharedPreferences;

    invoke-interface {v6}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v6

    invoke-direct {p0, v3}, Lcom/e39/ak/e39ibus/app/p1;->d(I)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v6, v3, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 18
    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/p1;->M:Landroid/content/SharedPreferences;

    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-direct {p0, v2}, Lcom/e39/ak/e39ibus/app/p1;->d(I)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v3, v2, v7}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    const-wide v2, 0x2d5ec10438230125L    # 3.774352906435438E-90

    .line 19
    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v8, 0x2d5ec1fe38230125L    # 3.7748210740709073E-90

    invoke-static {v8, v9}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v6, p0, Lcom/e39/ak/e39ibus/app/p1;->P:I

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-wide v8, 0x2d5ec1f938230125L    # 3.774811710718198E-90

    invoke-static {v8, v9}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const-wide v2, 0x2d5ec1f738230125L    # 3.774807965377114E-90

    .line 20
    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v8, 0x2d5ec1e938230125L    # 3.774781747989528E-90

    invoke-static {v8, v9}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-wide v8, 0x2d5ec1eb38230125L    # 3.7747854933306116E-90

    invoke-static {v8, v9}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-wide v8, 0x2d5ec1e438230125L    # 3.7747723846368185E-90

    invoke-static {v8, v9}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 21
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/p1;->M:Landroid/content/SharedPreferences;

    const v3, 0x7f1201fd

    invoke-direct {p0, v3}, Lcom/e39/ak/e39ibus/app/p1;->d(I)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_6
    .catch Ljava/lang/Error; {:try_start_0 .. :try_end_0} :catch_5

    if-eqz v2, :cond_16

    if-eqz p2, :cond_a

    if-nez v0, :cond_b

    :cond_a
    const/4 p2, 0x1

    const/4 v0, 0x1

    .line 22
    :cond_b
    :try_start_1
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/p1;->M:Landroid/content/SharedPreferences;

    const v3, 0x7f1201ac

    invoke-direct {p0, v3}, Lcom/e39/ak/e39ibus/app/p1;->d(I)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v2, v6, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    if-le v2, v5, :cond_c

    .line 23
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/p1;->M:Landroid/content/SharedPreferences;

    invoke-direct {p0, v3}, Lcom/e39/ak/e39ibus/app/p1;->d(I)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v3, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    goto :goto_5

    :cond_c
    const/4 v2, 0x1

    .line 24
    :goto_5
    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/p1;->M:Landroid/content/SharedPreferences;

    const v6, 0x7f1201b0

    invoke-direct {p0, v6}, Lcom/e39/ak/e39ibus/app/p1;->d(I)Ljava/lang/String;

    move-result-object v7

    invoke-interface {v3, v7, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    if-le v3, v5, :cond_d

    .line 25
    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/p1;->M:Landroid/content/SharedPreferences;

    invoke-direct {p0, v6}, Lcom/e39/ak/e39ibus/app/p1;->d(I)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v3, v6, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v5

    :cond_d
    int-to-float v3, p2

    int-to-float v6, v2

    div-float/2addr v3, v6

    const/high16 v6, 0x447a0000    # 1000.0f

    mul-float v3, v3, v6

    .line 26
    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    int-to-float v3, v3

    const/high16 v7, 0x41200000    # 10.0f

    div-float/2addr v3, v7

    int-to-float v0, v0

    int-to-float v5, v5

    div-float/2addr v0, v5

    mul-float v0, v0, v6

    .line 27
    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    int-to-float v0, v0

    div-float/2addr v0, v7

    .line 28
    div-int/2addr v2, p2

    mul-int v2, v2, p1

    .line 29
    invoke-static {v3}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object p2

    .line 30
    invoke-static {v0}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v5

    .line 31
    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    .line 32
    sget-object v7, Lcom/e39/ak/e39ibus/app/o1;->S0:Ljava/lang/String;

    const-wide v8, 0x2d5ec1e138230125L    # 3.774766766625193E-90

    invoke-static {v8, v9}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_e

    sget-object v7, Lcom/e39/ak/e39ibus/app/o1;->S0:Ljava/lang/String;

    const-wide v8, 0x2d5ec1e038230125L    # 3.774764893954651E-90

    invoke-static {v8, v9}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_e

    const-wide v7, 0x2d5ec1dd38230125L    # 3.7747592759430253E-90

    .line 33
    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v7

    const-wide v8, 0x2d5ec1df38230125L    # 3.774763021284109E-90

    invoke-static {v8, v9}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {p2, v7, v8}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p2

    const-wide v7, 0x2d5ec1d938230125L    # 3.774751785260858E-90

    .line 34
    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v7

    const-wide v8, 0x2d5ec1db38230125L    # 3.7747555306019416E-90

    invoke-static {v8, v9}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v5, v7, v8}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v5

    const-wide v7, 0x2d5ec1d538230125L    # 3.7747442945786903E-90

    .line 35
    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v7

    const-wide v8, 0x2d5ec1d738230125L    # 3.774748039919774E-90

    invoke-static {v8, v9}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v7, v8}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v6

    :cond_e
    const-wide v7, 0x2d5ec1d138230125L    # 3.774736803896523E-90

    .line 36
    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v1, v7, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-wide v7, 0x2d5ec1af38230125L    # 3.774673133098099E-90

    .line 37
    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v1, v7, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-wide v7, 0x2d5ec18538230125L    # 3.77459448093534E-90

    .line 38
    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v1, v7, v6}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-wide v7, 0x2d5ec06338230125L    # 3.774051406478196E-90

    .line 39
    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v7

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v9, 0x2d5ec05738230125L    # 3.7740289344316933E-90

    invoke-static {v9, v10}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v9, 0x2d5ec04c38230125L    # 3.7740083350557327E-90

    invoke-static {v9, v10}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v8, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v9, 0x2d5ec04738230125L    # 3.7739989717030233E-90

    invoke-static {v9, v10}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v8, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v7, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 40
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/p1;->M:Landroid/content/SharedPreferences;

    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    const-wide v5, 0x2d5ec03e38230125L    # 3.7739821176681464E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-static {v3}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v3

    invoke-interface {p2, v5, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    invoke-interface {p2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 41
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/p1;->M:Landroid/content/SharedPreferences;

    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    const-wide v5, 0x2d5ec02a38230125L    # 3.773944664257309E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-static {v0}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p2, v3, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    invoke-interface {p2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 42
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/p1;->M:Landroid/content/SharedPreferences;

    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    const-wide v5, 0x2d5ec01638230125L    # 3.7739072108464713E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-interface {p2, v0, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    invoke-interface {p2}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/Error; {:try_start_1 .. :try_end_1} :catch_5

    goto/16 :goto_a

    :catch_0
    move-exception p2

    .line 43
    :try_start_2
    invoke-virtual {p2}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_6
    .catch Ljava/lang/Error; {:try_start_2 .. :try_end_2} :catch_5

    goto/16 :goto_a

    .line 44
    :cond_f
    :try_start_3
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/p1;->M:Landroid/content/SharedPreferences;

    const-wide v7, 0x2d5ec00538230125L    # 3.7738753754472594E-90

    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p2

    const-wide v7, 0x2d5ec0f138230125L    # 3.7743173256951424E-90

    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, p2, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-wide v7, 0x2d5ec0f338230125L    # 3.774321071036226E-90

    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p2

    const-wide v7, 0x2d5ec0ed38230125L    # 3.774309835012975E-90

    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, p2, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Float;->valueOf(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    .line 45
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/p1;->M:Landroid/content/SharedPreferences;

    const-wide v7, 0x2d5ec0ef38230125L    # 3.7743135803540586E-90

    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    const-wide v7, 0x2d5ec0e238230125L    # 3.774289235637014E-90

    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v7

    invoke-interface {p2, v0, v7}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_3
    .catch Ljava/lang/Error; {:try_start_3 .. :try_end_3} :catch_5

    const/high16 v0, 0x42c80000    # 100.0f

    div-float v0, p1, v0

    int-to-float v7, p2

    mul-float v0, v0, v7

    float-to-int v0, v0

    const-wide v7, 0x2d5ec0dc38230125L    # 3.774277999613763E-90

    .line 46
    :try_start_4
    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v7

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v9, 0x2d5ec0d638230125L    # 3.7742667635905117E-90

    invoke-static {v9, v10}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-wide v9, 0x2d5ec0d338230125L    # 3.774261145578886E-90

    invoke-static {v9, v10}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v8, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-wide p1, 0x2d5ec0cf38230125L    # 3.7742536548967186E-90

    invoke-static {p1, p2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v8, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v7, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 47
    sget-object p1, Lcom/e39/ak/e39ibus/app/j2/a;->y0:Ljava/lang/String;

    const-wide v7, 0x2d5ec0cb38230125L    # 3.774246164214551E-90

    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_11

    .line 48
    sget-boolean p1, Lcom/e39/ak/e39ibus/app/o1;->t2:Z

    if-eqz p1, :cond_10

    int-to-float p1, v0

    const p2, 0x3e87418d

    mul-float p1, p1, p2

    .line 49
    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    goto :goto_6

    :cond_10
    int-to-float p1, v0

    const p2, 0x3e613f8e

    mul-float p1, p1, p2

    .line 50
    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_2
    .catch Ljava/lang/Error; {:try_start_4 .. :try_end_4} :catch_5

    goto :goto_6

    :cond_11
    move p1, v0

    .line 51
    :goto_6
    :try_start_5
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p2

    sput-object p2, Lcom/e39/ak/e39ibus/app/o1;->J:Ljava/lang/String;

    .line 52
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/p1;->M:Landroid/content/SharedPreferences;

    invoke-direct {p0, v6}, Lcom/e39/ak/e39ibus/app/p1;->d(I)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p2, v0, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p2

    if-lez p2, :cond_12

    .line 53
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/p1;->M:Landroid/content/SharedPreferences;

    invoke-direct {p0, v6}, Lcom/e39/ak/e39ibus/app/p1;->d(I)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p2, v0, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p2

    goto :goto_7

    :cond_12
    const/4 p2, 0x1

    .line 54
    :goto_7
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/p1;->M:Landroid/content/SharedPreferences;

    invoke-direct {p0, v3}, Lcom/e39/ak/e39ibus/app/p1;->d(I)Ljava/lang/String;

    move-result-object v7

    invoke-interface {v0, v7, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    if-lez v0, :cond_13

    .line 55
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/p1;->M:Landroid/content/SharedPreferences;

    invoke-direct {p0, v3}, Lcom/e39/ak/e39ibus/app/p1;->d(I)Ljava/lang/String;

    move-result-object v7

    invoke-interface {v0, v7, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    goto :goto_8

    :cond_13
    const/4 v0, 0x1

    .line 56
    :goto_8
    iget-object v7, p0, Lcom/e39/ak/e39ibus/app/p1;->M:Landroid/content/SharedPreferences;

    invoke-direct {p0, v2}, Lcom/e39/ak/e39ibus/app/p1;->d(I)Ljava/lang/String;

    move-result-object v8

    invoke-interface {v7, v8, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v7

    if-lez v7, :cond_14

    .line 57
    iget-object v7, p0, Lcom/e39/ak/e39ibus/app/p1;->M:Landroid/content/SharedPreferences;

    invoke-direct {p0, v2}, Lcom/e39/ak/e39ibus/app/p1;->d(I)Ljava/lang/String;

    move-result-object v8

    invoke-interface {v7, v8, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v5

    .line 58
    :cond_14
    iget v7, p0, Lcom/e39/ak/e39ibus/app/p1;->P:I

    if-ge p1, v7, :cond_15

    sub-int v8, v7, p1

    add-int/2addr p2, v8

    sub-int v8, v7, p1

    add-int/2addr v0, v8

    sub-int/2addr v7, p1

    add-int/2addr v5, v7

    .line 59
    :cond_15
    iget-object v7, p0, Lcom/e39/ak/e39ibus/app/p1;->M:Landroid/content/SharedPreferences;

    invoke-interface {v7}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v7

    invoke-direct {p0, v6}, Lcom/e39/ak/e39ibus/app/p1;->d(I)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v7, v6, p2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    invoke-interface {p2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 60
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/p1;->M:Landroid/content/SharedPreferences;

    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    invoke-direct {p0, v3}, Lcom/e39/ak/e39ibus/app/p1;->d(I)Ljava/lang/String;

    move-result-object v3

    invoke-interface {p2, v3, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    invoke-interface {p2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 61
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/p1;->M:Landroid/content/SharedPreferences;

    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    invoke-direct {p0, v2}, Lcom/e39/ak/e39ibus/app/p1;->d(I)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p2, v0, v5}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    invoke-interface {p2}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_1
    .catch Ljava/lang/Error; {:try_start_5 .. :try_end_5} :catch_5

    goto :goto_a

    :catch_1
    move-exception p2

    move v0, p1

    move-object p1, p2

    goto :goto_9

    :catch_2
    move-exception p1

    goto :goto_9

    :catch_3
    move-exception p1

    const/4 v0, 0x0

    .line 62
    :goto_9
    :try_start_6
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    move p1, v0

    .line 63
    :cond_16
    :goto_a
    iput p1, p0, Lcom/e39/ak/e39ibus/app/p1;->P:I

    .line 64
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/p1;->M:Landroid/content/SharedPreferences;

    const-wide v2, 0x2d5ec0c738230125L    # 3.7742386735323835E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p2, v0, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p2

    add-int/2addr p1, p2

    const-wide v2, 0x2d5ec0b738230125L    # 3.7742087108037135E-90

    .line 65
    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, p2, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 66
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/p1;->M:Landroid/content/SharedPreferences;

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/p1;->K:Landroid/content/Context;

    invoke-virtual {v0, p3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p3

    invoke-interface {p2, p3, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p2

    if-eqz p2, :cond_27

    .line 67
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/p1;->M:Landroid/content/SharedPreferences;

    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    const-wide v2, 0x2d5ec09238230125L    # 3.774139421993664E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p3

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    invoke-interface {p2, p3, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto/16 :goto_10

    .line 68
    :cond_17
    invoke-static {p2}, Lcom/e39/ak/e39ibus/app/o1;->G0([I)I

    move-result p1

    const-wide v2, 0x2d5ec13f38230125L    # 3.7744633939974088E-90

    .line 69
    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, p2, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 70
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/p1;->M:Landroid/content/SharedPreferences;

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/p1;->K:Landroid/content/Context;

    invoke-virtual {v0, p3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p3

    invoke-interface {p2, p3, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p2

    if-eqz p2, :cond_27

    .line 71
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/p1;->M:Landroid/content/SharedPreferences;

    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    const-wide v2, 0x2d5ec11738230125L    # 3.7743884871757337E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p3

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    invoke-interface {p2, p3, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto/16 :goto_10

    .line 72
    :cond_18
    invoke-static {p2}, Lcom/e39/ak/e39ibus/app/o1;->m([I)Ljava/lang/String;

    move-result-object p1

    .line 73
    new-instance p3, Lcom/e39/ak/e39ibus/app/b2;

    invoke-direct {p3}, Lcom/e39/ak/e39ibus/app/b2;-><init>()V

    .line 74
    invoke-static {p2, p1}, Lcom/e39/ak/e39ibus/app/o1;->W([ILjava/lang/String;)Ljava/lang/String;

    .line 75
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v6, 0x4

    const/4 v7, 0x3

    sparse-switch v0, :sswitch_data_0

    goto :goto_b

    :sswitch_0
    const-wide v8, 0x2d5ec3a138230125L    # 3.7756057230279537E-90

    invoke-static {v8, v9}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_19

    const/4 v2, 0x0

    goto :goto_b

    :sswitch_1
    const-wide v8, 0x2d5ec27f38230125L    # 3.7750626485708094E-90

    invoke-static {v8, v9}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_19

    const/4 v2, 0x3

    goto :goto_b

    :sswitch_2
    const-wide v8, 0x2d5ec38838230125L    # 3.7755589062644067E-90

    invoke-static {v8, v9}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_19

    const/4 v2, 0x2

    goto :goto_b

    :sswitch_3
    const-wide v8, 0x2d5ec39538230125L    # 3.775583250981451E-90

    invoke-static {v8, v9}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_19

    const/4 v2, 0x1

    goto :goto_b

    :sswitch_4
    const-wide v8, 0x2d5ec27538230125L    # 3.7750439218653906E-90

    invoke-static {v8, v9}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_19

    const/4 v2, 0x4

    :cond_19
    :goto_b
    if-eqz v2, :cond_25

    if-eq v2, v5, :cond_22

    if-eq v2, v3, :cond_1f

    if-eq v2, v7, :cond_1d

    if-eq v2, v6, :cond_1a

    goto/16 :goto_10

    .line 76
    :cond_1a
    sget-boolean v0, Lcom/e39/ak/e39ibus/app/j2/a;->D0:Z

    if-eqz v0, :cond_1b

    .line 77
    invoke-virtual {p3, p2, p1}, Lcom/e39/ak/e39ibus/app/b2;->c([ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_c

    .line 78
    :cond_1b
    invoke-static {p2, p1}, Lcom/e39/ak/e39ibus/app/o1;->W([ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 79
    :goto_c
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_27

    const-wide p2, 0x2d5ec17738230125L    # 3.774568263547754E-90

    invoke-static {p2, p3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_1c

    const-wide p2, 0x2d5ec17138230125L    # 3.7745570275245026E-90

    invoke-static {p2, p3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_27

    :cond_1c
    const-wide p2, 0x2d5ec17338230125L    # 3.7745607728655864E-90

    .line 80
    invoke-static {p2, p3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, p2, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 81
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/p1;->M:Landroid/content/SharedPreferences;

    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    const-wide v2, 0x2d5ec14f38230125L    # 3.774493356726079E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p3

    invoke-interface {p2, p3, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto/16 :goto_10

    .line 82
    :cond_1d
    sget-boolean v0, Lcom/e39/ak/e39ibus/app/j2/a;->D0:Z

    if-eqz v0, :cond_1e

    .line 83
    invoke-virtual {p3, p2, p1}, Lcom/e39/ak/e39ibus/app/b2;->c([ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_d

    .line 84
    :cond_1e
    invoke-static {p2, p1}, Lcom/e39/ak/e39ibus/app/o1;->W([ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 85
    :goto_d
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_27

    const-wide p2, 0x2d5ec2aa38230125L    # 3.77514317340411E-90

    .line 86
    invoke-static {p2, p3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, p2, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 87
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/p1;->M:Landroid/content/SharedPreferences;

    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    const-wide v2, 0x2d5ec28038230125L    # 3.7750645212413512E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p3

    invoke-interface {p2, p3, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto/16 :goto_10

    .line 88
    :cond_1f
    sget-boolean v0, Lcom/e39/ak/e39ibus/app/j2/a;->D0:Z

    if-eqz v0, :cond_20

    .line 89
    invoke-virtual {p3, p2, p1}, Lcom/e39/ak/e39ibus/app/b2;->c([ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_e

    .line 90
    :cond_20
    invoke-static {p2, p1}, Lcom/e39/ak/e39ibus/app/o1;->W([ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 91
    :goto_e
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_27

    const-wide p2, 0x2d5ec2e438230125L    # 3.775251788295539E-90

    invoke-static {p2, p3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_21

    const-wide p2, 0x2d5ec2e638230125L    # 3.7752555336366227E-90

    invoke-static {p2, p3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_27

    :cond_21
    const-wide p2, 0x2d5ec2e038230125L    # 3.7752442976133714E-90

    .line 92
    invoke-static {p2, p3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, p2, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_6
    .catch Ljava/lang/Error; {:try_start_6 .. :try_end_6} :catch_5

    .line 93
    :try_start_7
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/p1;->M:Landroid/content/SharedPreferences;

    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    const-wide v2, 0x2d5ec2be38230125L    # 3.7751806268149476E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p3

    invoke-interface {p2, p3, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_4
    .catch Ljava/lang/Error; {:try_start_7 .. :try_end_7} :catch_5

    goto/16 :goto_10

    .line 94
    :cond_22
    :try_start_8
    sget-boolean v0, Lcom/e39/ak/e39ibus/app/j2/a;->D0:Z

    if-eqz v0, :cond_23

    .line 95
    invoke-virtual {p3, p2, p1}, Lcom/e39/ak/e39ibus/app/b2;->c([ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_f

    .line 96
    :cond_23
    invoke-static {p2, p1}, Lcom/e39/ak/e39ibus/app/o1;->W([ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    :goto_f
    const-wide p2, 0x2d5ec22638230125L    # 3.7748959808925823E-90

    .line 97
    invoke-static {p2, p3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, p2, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 98
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_27

    const-wide p2, 0x2d5ec2fc38230125L    # 3.775296732388544E-90

    invoke-static {p2, p3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_24

    const-wide p2, 0x2d5ec2fe38230125L    # 3.7753004777296277E-90

    invoke-static {p2, p3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_6
    .catch Ljava/lang/Error; {:try_start_8 .. :try_end_8} :catch_5

    if-eqz p2, :cond_27

    .line 99
    :cond_24
    :try_start_9
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/p1;->M:Landroid/content/SharedPreferences;

    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    const-wide v2, 0x2d5ec2f838230125L    # 3.7752892417063765E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p3

    invoke-interface {p2, p3, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_4
    .catch Ljava/lang/Error; {:try_start_9 .. :try_end_9} :catch_5

    goto :goto_10

    .line 100
    :cond_25
    :try_start_a
    sget-boolean p3, Lcom/e39/ak/e39ibus/app/j2/a;->D0:Z

    if-eqz p3, :cond_26

    const-wide p1, 0x2d5ec26c38230125L    # 3.7750270678305137E-90

    .line 101
    invoke-static {p1, p2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    sget p2, Lcom/e39/ak/e39ibus/app/o1;->e2:I

    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, p1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    goto :goto_10

    :cond_26
    const-wide v2, 0x2d5ec24b38230125L    # 3.7749652697026318E-90

    .line 102
    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p3

    invoke-static {p2, p1}, Lcom/e39/ak/e39ibus/app/o1;->W([ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p3, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 103
    :catch_4
    :cond_27
    :goto_10
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/p1;->K:Landroid/content/Context;

    invoke-static {p1}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object p1

    invoke-virtual {p1, v1}, Lb/o/a/a;->d(Landroid/content/Intent;)Z
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_6
    .catch Ljava/lang/Error; {:try_start_a .. :try_end_a} :catch_5

    goto :goto_12

    :catch_5
    move-exception p1

    goto :goto_11

    :catch_6
    move-exception p1

    .line 104
    :goto_11
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    :goto_12
    return-void

    :sswitch_data_0
    .sparse-switch
        -0x5c8d8f4b -> :sswitch_4
        -0x15682bea -> :sswitch_3
        -0x15682be9 -> :sswitch_2
        0x4b1491d -> :sswitch_1
        0x76966d54 -> :sswitch_0
    .end sparse-switch
.end method
