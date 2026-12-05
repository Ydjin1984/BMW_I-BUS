.class public Lcom/e39/ak/e39ibus/app/p028/b;
.super Ljava/lang/Object;
.source "ActivationModel.java"


# instance fields
.field private a:Ljava/lang/String;

.field private b:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private c:Ljava/lang/String;

.field private d:Ljava/lang/String;

.field private e:Ljava/lang/String;

.field private f:Ljava/lang/String;

.field private g:Ljava/lang/String;

.field private h:Ljava/lang/String;

.field private i:Ljava/lang/String;

.field private j:Ljava/lang/String;

.field private k:I


# direct methods
.method public constructor <init>(I)V
    .locals 2

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    .line 24
    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/p028/b;->a:Ljava/lang/String;

    .line 25
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/e39/ak/e39ibus/app/p028/b;->b:Ljava/util/ArrayList;

    .line 26
    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/p028/b;->c:Ljava/lang/String;

    .line 27
    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/p028/b;->d:Ljava/lang/String;

    .line 28
    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/p028/b;->e:Ljava/lang/String;

    .line 29
    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/p028/b;->f:Ljava/lang/String;

    .line 30
    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/p028/b;->g:Ljava/lang/String;

    .line 31
    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/p028/b;->h:Ljava/lang/String;

    .line 32
    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/p028/b;->i:Ljava/lang/String;

    .line 33
    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/p028/b;->j:Ljava/lang/String;

    const/4 v0, 0x0

    .line 34
    iput v0, p0, Lcom/e39/ak/e39ibus/app/p028/b;->k:I

    .line 35
    iput p1, p0, Lcom/e39/ak/e39ibus/app/p028/b;->k:I

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/util/ArrayList;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "I)V"
        }
    .end annotation

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    .line 2
    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/p028/b;->a:Ljava/lang/String;

    .line 3
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/e39/ak/e39ibus/app/p028/b;->b:Ljava/util/ArrayList;

    .line 4
    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/p028/b;->c:Ljava/lang/String;

    .line 5
    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/p028/b;->d:Ljava/lang/String;

    .line 6
    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/p028/b;->e:Ljava/lang/String;

    .line 7
    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/p028/b;->f:Ljava/lang/String;

    .line 8
    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/p028/b;->g:Ljava/lang/String;

    .line 9
    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/p028/b;->h:Ljava/lang/String;

    .line 10
    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/p028/b;->i:Ljava/lang/String;

    .line 11
    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/p028/b;->j:Ljava/lang/String;

    const/4 v0, 0x0

    .line 12
    iput v0, p0, Lcom/e39/ak/e39ibus/app/p028/b;->k:I

    .line 13
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/p028/b;->a:Ljava/lang/String;

    .line 14
    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/p028/b;->b:Ljava/util/ArrayList;

    .line 15
    iput-object p3, p0, Lcom/e39/ak/e39ibus/app/p028/b;->c:Ljava/lang/String;

    .line 16
    iput-object p8, p0, Lcom/e39/ak/e39ibus/app/p028/b;->e:Ljava/lang/String;

    .line 17
    iput-object p4, p0, Lcom/e39/ak/e39ibus/app/p028/b;->d:Ljava/lang/String;

    .line 18
    iput-object p5, p0, Lcom/e39/ak/e39ibus/app/p028/b;->f:Ljava/lang/String;

    .line 19
    iput-object p6, p0, Lcom/e39/ak/e39ibus/app/p028/b;->g:Ljava/lang/String;

    .line 20
    iput-object p7, p0, Lcom/e39/ak/e39ibus/app/p028/b;->h:Ljava/lang/String;

    .line 21
    iput-object p9, p0, Lcom/e39/ak/e39ibus/app/p028/b;->i:Ljava/lang/String;

    .line 22
    iput p10, p0, Lcom/e39/ak/e39ibus/app/p028/b;->k:I

    return-void
.end method


# virtual methods
.method public a()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/p028/b;->e:Ljava/lang/String;

    return-object v0
.end method

.method public b()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/p028/b;->j:Ljava/lang/String;

    return-object v0
.end method

.method public c()Ljava/util/ArrayList;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/p028/b;->b:Ljava/util/ArrayList;

    return-object v0
.end method

.method public d()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/p028/b;->g:Ljava/lang/String;

    return-object v0
.end method

.method public e()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/p028/b;->h:Ljava/lang/String;

    return-object v0
.end method

.method public f()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/p028/b;->i:Ljava/lang/String;

    return-object v0
.end method

.method public g()I
    .locals 1

    .line 1
    iget v0, p0, Lcom/e39/ak/e39ibus/app/p028/b;->k:I

    return v0
.end method

.method public h()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/p028/b;->c:Ljava/lang/String;

    return-object v0
.end method

.method public i()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/p028/b;->d:Ljava/lang/String;

    return-object v0
.end method

.method public j(Ljava/lang/String;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/p028/b;->j:Ljava/lang/String;

    return-void
.end method
