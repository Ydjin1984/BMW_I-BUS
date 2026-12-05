.class public final Lorg/acra/config/j;
.super Ljava/lang/Object;
.source "DialogConfigurationDsl.kt"


# annotations
.annotation build Lcom/faendir/kotlin/autodsl/DslInspect;
.end annotation


# static fields
.field static final synthetic a:[Le/w/f;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[",
            "Le/w/f<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private b:I

.field private final c:Le/u/c;

.field private final d:Le/u/c;

.field private final e:Le/u/c;

.field private final f:Le/u/c;

.field private final g:Le/u/c;

.field private final h:Le/u/c;

.field private final i:Le/u/c;

.field private final j:Le/u/c;

.field private final k:Le/u/c;

.field private final l:Le/u/c;


# direct methods
.method static constructor <clinit>()V
    .locals 6

    const-class v0, Lorg/acra/config/j;

    const/16 v1, 0xa

    new-array v1, v1, [Le/w/f;

    .line 1
    new-instance v2, Le/t/d/l;

    const-string v3, "enabled"

    const-string v4, "getEnabled()Ljava/lang/Boolean;"

    const/4 v5, 0x0

    invoke-direct {v2, v0, v3, v4, v5}, Le/t/d/l;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    invoke-static {v2}, Le/t/d/t;->c(Le/t/d/k;)Le/w/d;

    move-result-object v2

    aput-object v2, v1, v5

    .line 2
    new-instance v2, Le/t/d/l;

    const-string v3, "reportDialogClass"

    const-string v4, "getReportDialogClass()Ljava/lang/Class;"

    invoke-direct {v2, v0, v3, v4, v5}, Le/t/d/l;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    invoke-static {v2}, Le/t/d/t;->c(Le/t/d/k;)Le/w/d;

    move-result-object v2

    const/4 v3, 0x1

    aput-object v2, v1, v3

    .line 3
    new-instance v2, Le/t/d/l;

    const-string v3, "positiveButtonText"

    const-string v4, "getPositiveButtonText()Ljava/lang/String;"

    invoke-direct {v2, v0, v3, v4, v5}, Le/t/d/l;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    invoke-static {v2}, Le/t/d/t;->c(Le/t/d/k;)Le/w/d;

    move-result-object v2

    const/4 v3, 0x2

    aput-object v2, v1, v3

    .line 4
    new-instance v2, Le/t/d/l;

    const-string v3, "negativeButtonText"

    const-string v4, "getNegativeButtonText()Ljava/lang/String;"

    invoke-direct {v2, v0, v3, v4, v5}, Le/t/d/l;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    invoke-static {v2}, Le/t/d/t;->c(Le/t/d/k;)Le/w/d;

    move-result-object v2

    const/4 v3, 0x3

    aput-object v2, v1, v3

    .line 5
    new-instance v2, Le/t/d/l;

    const-string v3, "commentPrompt"

    const-string v4, "getCommentPrompt()Ljava/lang/String;"

    invoke-direct {v2, v0, v3, v4, v5}, Le/t/d/l;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    invoke-static {v2}, Le/t/d/t;->c(Le/t/d/k;)Le/w/d;

    move-result-object v2

    const/4 v3, 0x4

    aput-object v2, v1, v3

    .line 6
    new-instance v2, Le/t/d/l;

    const-string v3, "emailPrompt"

    const-string v4, "getEmailPrompt()Ljava/lang/String;"

    invoke-direct {v2, v0, v3, v4, v5}, Le/t/d/l;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    invoke-static {v2}, Le/t/d/t;->c(Le/t/d/k;)Le/w/d;

    move-result-object v2

    const/4 v3, 0x5

    aput-object v2, v1, v3

    .line 7
    new-instance v2, Le/t/d/l;

    const-string v3, "resIcon"

    const-string v4, "getResIcon()Ljava/lang/Integer;"

    invoke-direct {v2, v0, v3, v4, v5}, Le/t/d/l;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    invoke-static {v2}, Le/t/d/t;->c(Le/t/d/k;)Le/w/d;

    move-result-object v2

    const/4 v3, 0x6

    aput-object v2, v1, v3

    .line 8
    new-instance v2, Le/t/d/l;

    const-string v3, "text"

    const-string v4, "getText()Ljava/lang/String;"

    invoke-direct {v2, v0, v3, v4, v5}, Le/t/d/l;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    invoke-static {v2}, Le/t/d/t;->c(Le/t/d/k;)Le/w/d;

    move-result-object v2

    const/4 v3, 0x7

    aput-object v2, v1, v3

    .line 9
    new-instance v2, Le/t/d/l;

    const-string v3, "title"

    const-string v4, "getTitle()Ljava/lang/String;"

    invoke-direct {v2, v0, v3, v4, v5}, Le/t/d/l;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    invoke-static {v2}, Le/t/d/t;->c(Le/t/d/k;)Le/w/d;

    move-result-object v2

    const/16 v3, 0x8

    aput-object v2, v1, v3

    .line 10
    new-instance v2, Le/t/d/l;

    const-string v3, "resTheme"

    const-string v4, "getResTheme()Ljava/lang/Integer;"

    invoke-direct {v2, v0, v3, v4, v5}, Le/t/d/l;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    invoke-static {v2}, Le/t/d/t;->c(Le/t/d/k;)Le/w/d;

    move-result-object v0

    const/16 v2, 0x9

    aput-object v0, v1, v2

    sput-object v1, Lorg/acra/config/j;->a:[Le/w/f;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 2
    iput v0, p0, Lorg/acra/config/j;->b:I

    .line 3
    sget-object v0, Le/u/a;->a:Le/u/a;

    .line 4
    new-instance v0, Lorg/acra/config/j$b;

    const/4 v1, 0x0

    invoke-direct {v0, v1, p0}, Lorg/acra/config/j$b;-><init>(Ljava/lang/Object;Lorg/acra/config/j;)V

    .line 5
    iput-object v0, p0, Lorg/acra/config/j;->c:Le/u/c;

    .line 6
    new-instance v0, Lorg/acra/config/j$c;

    invoke-direct {v0, v1, p0}, Lorg/acra/config/j$c;-><init>(Ljava/lang/Object;Lorg/acra/config/j;)V

    .line 7
    iput-object v0, p0, Lorg/acra/config/j;->d:Le/u/c;

    .line 8
    new-instance v0, Lorg/acra/config/j$d;

    invoke-direct {v0, v1, p0}, Lorg/acra/config/j$d;-><init>(Ljava/lang/Object;Lorg/acra/config/j;)V

    .line 9
    iput-object v0, p0, Lorg/acra/config/j;->e:Le/u/c;

    .line 10
    new-instance v0, Lorg/acra/config/j$e;

    invoke-direct {v0, v1, p0}, Lorg/acra/config/j$e;-><init>(Ljava/lang/Object;Lorg/acra/config/j;)V

    .line 11
    iput-object v0, p0, Lorg/acra/config/j;->f:Le/u/c;

    .line 12
    new-instance v0, Lorg/acra/config/j$f;

    invoke-direct {v0, v1, p0}, Lorg/acra/config/j$f;-><init>(Ljava/lang/Object;Lorg/acra/config/j;)V

    .line 13
    iput-object v0, p0, Lorg/acra/config/j;->g:Le/u/c;

    .line 14
    new-instance v0, Lorg/acra/config/j$g;

    invoke-direct {v0, v1, p0}, Lorg/acra/config/j$g;-><init>(Ljava/lang/Object;Lorg/acra/config/j;)V

    .line 15
    iput-object v0, p0, Lorg/acra/config/j;->h:Le/u/c;

    .line 16
    new-instance v0, Lorg/acra/config/j$h;

    invoke-direct {v0, v1, p0}, Lorg/acra/config/j$h;-><init>(Ljava/lang/Object;Lorg/acra/config/j;)V

    .line 17
    iput-object v0, p0, Lorg/acra/config/j;->i:Le/u/c;

    .line 18
    new-instance v0, Lorg/acra/config/j$i;

    invoke-direct {v0, v1, p0}, Lorg/acra/config/j$i;-><init>(Ljava/lang/Object;Lorg/acra/config/j;)V

    .line 19
    iput-object v0, p0, Lorg/acra/config/j;->j:Le/u/c;

    .line 20
    new-instance v0, Lorg/acra/config/j$j;

    invoke-direct {v0, v1, p0}, Lorg/acra/config/j$j;-><init>(Ljava/lang/Object;Lorg/acra/config/j;)V

    .line 21
    iput-object v0, p0, Lorg/acra/config/j;->k:Le/u/c;

    .line 22
    new-instance v0, Lorg/acra/config/j$a;

    invoke-direct {v0, v1, p0}, Lorg/acra/config/j$a;-><init>(Ljava/lang/Object;Lorg/acra/config/j;)V

    .line 23
    iput-object v0, p0, Lorg/acra/config/j;->l:Le/u/c;

    return-void
.end method

.method public static final synthetic a(Lorg/acra/config/j;)I
    .locals 0

    .line 1
    iget p0, p0, Lorg/acra/config/j;->b:I

    return p0
.end method

.method public static final synthetic b(Lorg/acra/config/j;I)V
    .locals 0

    .line 1
    iput p1, p0, Lorg/acra/config/j;->b:I

    return-void
.end method


# virtual methods
.method public final A(Ljava/lang/Class;)Lorg/acra/config/j;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "+",
            "Landroid/app/Activity;",
            ">;)",
            "Lorg/acra/config/j;"
        }
    .end annotation

    const-string v0, "reportDialogClass"

    invoke-static {p1, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-virtual {p0, p1}, Lorg/acra/config/j;->r(Ljava/lang/Class;)V

    return-object p0
.end method

.method public final B(I)Lorg/acra/config/j;
    .locals 0

    .line 1
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/acra/config/j;->s(Ljava/lang/Integer;)V

    return-object p0
.end method

.method public final C(Ljava/lang/Integer;)Lorg/acra/config/j;
    .locals 0

    .line 1
    invoke-virtual {p0, p1}, Lorg/acra/config/j;->t(Ljava/lang/Integer;)V

    return-object p0
.end method

.method public final D(Ljava/lang/String;)Lorg/acra/config/j;
    .locals 0

    .line 1
    invoke-virtual {p0, p1}, Lorg/acra/config/j;->u(Ljava/lang/String;)V

    return-object p0
.end method

.method public final E(Ljava/lang/String;)Lorg/acra/config/j;
    .locals 0

    .line 1
    invoke-virtual {p0, p1}, Lorg/acra/config/j;->v(Ljava/lang/String;)V

    return-object p0
.end method

.method public final c()Lorg/acra/config/i;
    .locals 16

    .line 1
    const-class v0, Ljava/lang/String;

    invoke-virtual/range {p0 .. p0}, Lorg/acra/config/j;->i()Ljava/lang/Class;

    move-result-object v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-nez v1, :cond_1

    invoke-virtual/range {p0 .. p0}, Lorg/acra/config/j;->l()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v1, 0x1

    :goto_1
    if-eqz v1, :cond_4

    const-class v1, Lorg/acra/config/i;

    const/16 v4, 0xc

    new-array v5, v4, [Ljava/lang/Class;

    .line 2
    sget-object v6, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v6, v5, v3

    const-class v6, Ljava/lang/Class;

    aput-object v6, v5, v2

    const/4 v6, 0x2

    aput-object v0, v5, v6

    const/4 v7, 0x3

    aput-object v0, v5, v7

    const/4 v8, 0x4

    aput-object v0, v5, v8

    const/4 v9, 0x5

    aput-object v0, v5, v9

    sget-object v10, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v11, 0x6

    aput-object v10, v5, v11

    const/4 v12, 0x7

    aput-object v0, v5, v12

    const/16 v13, 0x8

    aput-object v0, v5, v13

    const-class v0, Ljava/lang/Integer;

    const/16 v14, 0x9

    aput-object v0, v5, v14

    const/16 v0, 0xa

    aput-object v10, v5, v0

    const-class v10, Le/t/d/g;

    const/16 v15, 0xb

    aput-object v10, v5, v15

    invoke-virtual {v1, v5}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v1

    new-array v4, v4, [Ljava/lang/Object;

    .line 3
    invoke-virtual/range {p0 .. p0}, Lorg/acra/config/j;->f()Ljava/lang/Boolean;

    move-result-object v5

    if-eqz v5, :cond_2

    invoke-virtual {v5}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5

    goto :goto_2

    :cond_2
    const/4 v5, 0x0

    :goto_2
    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    aput-object v5, v4, v3

    invoke-virtual/range {p0 .. p0}, Lorg/acra/config/j;->i()Ljava/lang/Class;

    move-result-object v5

    aput-object v5, v4, v2

    .line 4
    invoke-virtual/range {p0 .. p0}, Lorg/acra/config/j;->h()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v4, v6

    invoke-virtual/range {p0 .. p0}, Lorg/acra/config/j;->g()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v4, v7

    invoke-virtual/range {p0 .. p0}, Lorg/acra/config/j;->d()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v4, v8

    invoke-virtual/range {p0 .. p0}, Lorg/acra/config/j;->e()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v4, v9

    invoke-virtual/range {p0 .. p0}, Lorg/acra/config/j;->j()Ljava/lang/Integer;

    move-result-object v2

    if-eqz v2, :cond_3

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v3

    :cond_3
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v4, v11

    invoke-virtual/range {p0 .. p0}, Lorg/acra/config/j;->l()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v4, v12

    .line 5
    invoke-virtual/range {p0 .. p0}, Lorg/acra/config/j;->m()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v4, v13

    invoke-virtual/range {p0 .. p0}, Lorg/acra/config/j;->k()Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v4, v14

    move-object/from16 v2, p0

    iget v3, v2, Lorg/acra/config/j;->b:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v4, v0

    const/4 v0, 0x0

    aput-object v0, v4, v15

    .line 6
    invoke-virtual {v1, v4}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    const-string v1, "DialogConfiguration::cla\u2026_defaultsBitField0, null)"

    invoke-static {v0, v1}, Le/t/d/i;->e(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lorg/acra/config/i;

    return-object v0

    :cond_4
    move-object/from16 v2, p0

    .line 7
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "One of reportDialogClass, text must be assigned."

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final d()Ljava/lang/String;
    .locals 3

    .line 1
    iget-object v0, p0, Lorg/acra/config/j;->g:Le/u/c;

    sget-object v1, Lorg/acra/config/j;->a:[Le/w/f;

    const/4 v2, 0x4

    aget-object v1, v1, v2

    invoke-interface {v0, p0, v1}, Le/u/c;->b(Ljava/lang/Object;Le/w/f;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public final e()Ljava/lang/String;
    .locals 3

    .line 1
    iget-object v0, p0, Lorg/acra/config/j;->h:Le/u/c;

    sget-object v1, Lorg/acra/config/j;->a:[Le/w/f;

    const/4 v2, 0x5

    aget-object v1, v1, v2

    invoke-interface {v0, p0, v1}, Le/u/c;->b(Ljava/lang/Object;Le/w/f;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public final f()Ljava/lang/Boolean;
    .locals 3

    .line 1
    iget-object v0, p0, Lorg/acra/config/j;->c:Le/u/c;

    sget-object v1, Lorg/acra/config/j;->a:[Le/w/f;

    const/4 v2, 0x0

    aget-object v1, v1, v2

    invoke-interface {v0, p0, v1}, Le/u/c;->b(Ljava/lang/Object;Le/w/f;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    return-object v0
.end method

.method public final g()Ljava/lang/String;
    .locals 3

    .line 1
    iget-object v0, p0, Lorg/acra/config/j;->f:Le/u/c;

    sget-object v1, Lorg/acra/config/j;->a:[Le/w/f;

    const/4 v2, 0x3

    aget-object v1, v1, v2

    invoke-interface {v0, p0, v1}, Le/u/c;->b(Ljava/lang/Object;Le/w/f;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public final h()Ljava/lang/String;
    .locals 3

    .line 1
    iget-object v0, p0, Lorg/acra/config/j;->e:Le/u/c;

    sget-object v1, Lorg/acra/config/j;->a:[Le/w/f;

    const/4 v2, 0x2

    aget-object v1, v1, v2

    invoke-interface {v0, p0, v1}, Le/u/c;->b(Ljava/lang/Object;Le/w/f;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public final i()Ljava/lang/Class;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Class<",
            "+",
            "Landroid/app/Activity;",
            ">;"
        }
    .end annotation

    .line 1
    iget-object v0, p0, Lorg/acra/config/j;->d:Le/u/c;

    sget-object v1, Lorg/acra/config/j;->a:[Le/w/f;

    const/4 v2, 0x1

    aget-object v1, v1, v2

    invoke-interface {v0, p0, v1}, Le/u/c;->b(Ljava/lang/Object;Le/w/f;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Class;

    return-object v0
.end method

.method public final j()Ljava/lang/Integer;
    .locals 3

    .line 1
    iget-object v0, p0, Lorg/acra/config/j;->i:Le/u/c;

    sget-object v1, Lorg/acra/config/j;->a:[Le/w/f;

    const/4 v2, 0x6

    aget-object v1, v1, v2

    invoke-interface {v0, p0, v1}, Le/u/c;->b(Ljava/lang/Object;Le/w/f;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    return-object v0
.end method

.method public final k()Ljava/lang/Integer;
    .locals 3

    .line 1
    iget-object v0, p0, Lorg/acra/config/j;->l:Le/u/c;

    sget-object v1, Lorg/acra/config/j;->a:[Le/w/f;

    const/16 v2, 0x9

    aget-object v1, v1, v2

    invoke-interface {v0, p0, v1}, Le/u/c;->b(Ljava/lang/Object;Le/w/f;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    return-object v0
.end method

.method public final l()Ljava/lang/String;
    .locals 3

    .line 1
    iget-object v0, p0, Lorg/acra/config/j;->j:Le/u/c;

    sget-object v1, Lorg/acra/config/j;->a:[Le/w/f;

    const/4 v2, 0x7

    aget-object v1, v1, v2

    invoke-interface {v0, p0, v1}, Le/u/c;->b(Ljava/lang/Object;Le/w/f;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public final m()Ljava/lang/String;
    .locals 3

    .line 1
    iget-object v0, p0, Lorg/acra/config/j;->k:Le/u/c;

    sget-object v1, Lorg/acra/config/j;->a:[Le/w/f;

    const/16 v2, 0x8

    aget-object v1, v1, v2

    invoke-interface {v0, p0, v1}, Le/u/c;->b(Ljava/lang/Object;Le/w/f;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public final n(Ljava/lang/String;)V
    .locals 3

    .line 1
    iget-object v0, p0, Lorg/acra/config/j;->g:Le/u/c;

    sget-object v1, Lorg/acra/config/j;->a:[Le/w/f;

    const/4 v2, 0x4

    aget-object v1, v1, v2

    invoke-interface {v0, p0, v1, p1}, Le/u/c;->a(Ljava/lang/Object;Le/w/f;Ljava/lang/Object;)V

    return-void
.end method

.method public final o(Ljava/lang/String;)V
    .locals 3

    .line 1
    iget-object v0, p0, Lorg/acra/config/j;->h:Le/u/c;

    sget-object v1, Lorg/acra/config/j;->a:[Le/w/f;

    const/4 v2, 0x5

    aget-object v1, v1, v2

    invoke-interface {v0, p0, v1, p1}, Le/u/c;->a(Ljava/lang/Object;Le/w/f;Ljava/lang/Object;)V

    return-void
.end method

.method public final p(Ljava/lang/String;)V
    .locals 3

    .line 1
    iget-object v0, p0, Lorg/acra/config/j;->f:Le/u/c;

    sget-object v1, Lorg/acra/config/j;->a:[Le/w/f;

    const/4 v2, 0x3

    aget-object v1, v1, v2

    invoke-interface {v0, p0, v1, p1}, Le/u/c;->a(Ljava/lang/Object;Le/w/f;Ljava/lang/Object;)V

    return-void
.end method

.method public final q(Ljava/lang/String;)V
    .locals 3

    .line 1
    iget-object v0, p0, Lorg/acra/config/j;->e:Le/u/c;

    sget-object v1, Lorg/acra/config/j;->a:[Le/w/f;

    const/4 v2, 0x2

    aget-object v1, v1, v2

    invoke-interface {v0, p0, v1, p1}, Le/u/c;->a(Ljava/lang/Object;Le/w/f;Ljava/lang/Object;)V

    return-void
.end method

.method public final r(Ljava/lang/Class;)V
    .locals 3
    .annotation build Lcom/faendir/kotlin/autodsl/DslMandatory;
        group = "main"
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "+",
            "Landroid/app/Activity;",
            ">;)V"
        }
    .end annotation

    .line 1
    iget-object v0, p0, Lorg/acra/config/j;->d:Le/u/c;

    sget-object v1, Lorg/acra/config/j;->a:[Le/w/f;

    const/4 v2, 0x1

    aget-object v1, v1, v2

    invoke-interface {v0, p0, v1, p1}, Le/u/c;->a(Ljava/lang/Object;Le/w/f;Ljava/lang/Object;)V

    return-void
.end method

.method public final s(Ljava/lang/Integer;)V
    .locals 3

    .line 1
    iget-object v0, p0, Lorg/acra/config/j;->i:Le/u/c;

    sget-object v1, Lorg/acra/config/j;->a:[Le/w/f;

    const/4 v2, 0x6

    aget-object v1, v1, v2

    invoke-interface {v0, p0, v1, p1}, Le/u/c;->a(Ljava/lang/Object;Le/w/f;Ljava/lang/Object;)V

    return-void
.end method

.method public final t(Ljava/lang/Integer;)V
    .locals 3

    .line 1
    iget-object v0, p0, Lorg/acra/config/j;->l:Le/u/c;

    sget-object v1, Lorg/acra/config/j;->a:[Le/w/f;

    const/16 v2, 0x9

    aget-object v1, v1, v2

    invoke-interface {v0, p0, v1, p1}, Le/u/c;->a(Ljava/lang/Object;Le/w/f;Ljava/lang/Object;)V

    return-void
.end method

.method public final u(Ljava/lang/String;)V
    .locals 3
    .annotation build Lcom/faendir/kotlin/autodsl/DslMandatory;
        group = "main"
    .end annotation

    .line 1
    iget-object v0, p0, Lorg/acra/config/j;->j:Le/u/c;

    sget-object v1, Lorg/acra/config/j;->a:[Le/w/f;

    const/4 v2, 0x7

    aget-object v1, v1, v2

    invoke-interface {v0, p0, v1, p1}, Le/u/c;->a(Ljava/lang/Object;Le/w/f;Ljava/lang/Object;)V

    return-void
.end method

.method public final v(Ljava/lang/String;)V
    .locals 3

    .line 1
    iget-object v0, p0, Lorg/acra/config/j;->k:Le/u/c;

    sget-object v1, Lorg/acra/config/j;->a:[Le/w/f;

    const/16 v2, 0x8

    aget-object v1, v1, v2

    invoke-interface {v0, p0, v1, p1}, Le/u/c;->a(Ljava/lang/Object;Le/w/f;Ljava/lang/Object;)V

    return-void
.end method

.method public final w(Ljava/lang/String;)Lorg/acra/config/j;
    .locals 0

    .line 1
    invoke-virtual {p0, p1}, Lorg/acra/config/j;->n(Ljava/lang/String;)V

    return-object p0
.end method

.method public final x(Ljava/lang/String;)Lorg/acra/config/j;
    .locals 0

    .line 1
    invoke-virtual {p0, p1}, Lorg/acra/config/j;->o(Ljava/lang/String;)V

    return-object p0
.end method

.method public final y(Ljava/lang/String;)Lorg/acra/config/j;
    .locals 0

    .line 1
    invoke-virtual {p0, p1}, Lorg/acra/config/j;->p(Ljava/lang/String;)V

    return-object p0
.end method

.method public final z(Ljava/lang/String;)Lorg/acra/config/j;
    .locals 0

    .line 1
    invoke-virtual {p0, p1}, Lorg/acra/config/j;->q(Ljava/lang/String;)V

    return-object p0
.end method
