.class public final Lcom/github/anastr/speedviewlib/e/c/c$a;
.super Ljava/lang/Object;
.source "Indicator.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/github/anastr/speedviewlib/e/c/c;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Le/t/d/g;)V
    .locals 0

    .line 2
    invoke-direct {p0}, Lcom/github/anastr/speedviewlib/e/c/c$a;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(Landroid/content/Context;Lcom/github/anastr/speedviewlib/c;Lcom/github/anastr/speedviewlib/e/c/c$b;)Lcom/github/anastr/speedviewlib/e/c/c;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lcom/github/anastr/speedviewlib/c;",
            "Lcom/github/anastr/speedviewlib/e/c/c$b;",
            ")",
            "Lcom/github/anastr/speedviewlib/e/c/c<",
            "*>;"
        }
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Le/t/d/i;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "speedometer"

    invoke-static {p2, v0}, Le/t/d/i;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "indicator"

    invoke-static {p3, v0}, Le/t/d/i;->g(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    sget-object v0, Lcom/github/anastr/speedviewlib/e/c/b;->a:[I

    invoke-virtual {p3}, Ljava/lang/Enum;->ordinal()I

    move-result p3

    aget p3, v0, p3

    packed-switch p3, :pswitch_data_0

    .line 2
    new-instance p1, Le/h;

    invoke-direct {p1}, Le/h;-><init>()V

    throw p1

    :pswitch_0
    new-instance p3, Lcom/github/anastr/speedviewlib/e/c/f;

    invoke-direct {p3, p1}, Lcom/github/anastr/speedviewlib/e/c/f;-><init>(Landroid/content/Context;)V

    goto :goto_0

    .line 3
    :pswitch_1
    new-instance p3, Lcom/github/anastr/speedviewlib/e/c/d;

    invoke-direct {p3, p1}, Lcom/github/anastr/speedviewlib/e/c/d;-><init>(Landroid/content/Context;)V

    goto :goto_0

    .line 4
    :pswitch_2
    new-instance p3, Lcom/github/anastr/speedviewlib/e/c/e;

    const/high16 v0, 0x3e800000    # 0.25f

    invoke-direct {p3, p1, v0}, Lcom/github/anastr/speedviewlib/e/c/e;-><init>(Landroid/content/Context;F)V

    goto :goto_0

    .line 5
    :pswitch_3
    new-instance p3, Lcom/github/anastr/speedviewlib/e/c/e;

    const/high16 v0, 0x3f000000    # 0.5f

    invoke-direct {p3, p1, v0}, Lcom/github/anastr/speedviewlib/e/c/e;-><init>(Landroid/content/Context;F)V

    goto :goto_0

    .line 6
    :pswitch_4
    new-instance p3, Lcom/github/anastr/speedviewlib/e/c/e;

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-direct {p3, p1, v0}, Lcom/github/anastr/speedviewlib/e/c/e;-><init>(Landroid/content/Context;F)V

    goto :goto_0

    .line 7
    :pswitch_5
    new-instance p3, Lcom/github/anastr/speedviewlib/e/c/j;

    invoke-direct {p3, p1}, Lcom/github/anastr/speedviewlib/e/c/j;-><init>(Landroid/content/Context;)V

    goto :goto_0

    .line 8
    :pswitch_6
    new-instance p3, Lcom/github/anastr/speedviewlib/e/c/k;

    invoke-direct {p3, p1}, Lcom/github/anastr/speedviewlib/e/c/k;-><init>(Landroid/content/Context;)V

    goto :goto_0

    .line 9
    :pswitch_7
    new-instance p3, Lcom/github/anastr/speedviewlib/e/c/i;

    invoke-direct {p3, p1}, Lcom/github/anastr/speedviewlib/e/c/i;-><init>(Landroid/content/Context;)V

    goto :goto_0

    .line 10
    :pswitch_8
    new-instance p3, Lcom/github/anastr/speedviewlib/e/c/h;

    invoke-direct {p3, p1}, Lcom/github/anastr/speedviewlib/e/c/h;-><init>(Landroid/content/Context;)V

    goto :goto_0

    .line 11
    :pswitch_9
    new-instance p3, Lcom/github/anastr/speedviewlib/e/c/g;

    invoke-direct {p3, p1}, Lcom/github/anastr/speedviewlib/e/c/g;-><init>(Landroid/content/Context;)V

    .line 12
    :goto_0
    invoke-virtual {p3, p2}, Lcom/github/anastr/speedviewlib/e/c/c;->n(Lcom/github/anastr/speedviewlib/c;)Lcom/github/anastr/speedviewlib/e/c/c;

    move-result-object p1

    return-object p1

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
