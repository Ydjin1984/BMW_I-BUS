.class public Lcom/e39/ak/e39ibus/app/d3/b/e$a;
.super Ljava/lang/Object;
.source "FTDISerialDevice.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/e39/ak/e39ibus/app/d3/b/e;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "a"
.end annotation


# instance fields
.field final synthetic a:Lcom/e39/ak/e39ibus/app/d3/b/e;


# direct methods
.method public constructor <init>(Lcom/e39/ak/e39ibus/app/d3/b/e;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/d3/b/e$a;->a:Lcom/e39/ak/e39ibus/app/d3/b/e;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a([B)V
    .locals 6

    .line 1
    array-length v0, p1

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 2
    aget-byte v1, p1, v0

    const/16 v2, 0x10

    and-int/2addr v1, v2

    const/4 v3, 0x1

    if-ne v1, v2, :cond_1

    const/4 v1, 0x1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    .line 3
    :goto_0
    aget-byte v4, p1, v0

    const/16 v5, 0x20

    and-int/2addr v4, v5

    if-ne v4, v5, :cond_2

    const/4 v4, 0x1

    goto :goto_1

    :cond_2
    const/4 v4, 0x0

    .line 4
    :goto_1
    iget-object v5, p0, Lcom/e39/ak/e39ibus/app/d3/b/e$a;->a:Lcom/e39/ak/e39ibus/app/d3/b/e;

    invoke-static {v5}, Lcom/e39/ak/e39ibus/app/d3/b/e;->C(Lcom/e39/ak/e39ibus/app/d3/b/e;)Z

    move-result v5

    if-eqz v5, :cond_5

    .line 5
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/d3/b/e$a;->a:Lcom/e39/ak/e39ibus/app/d3/b/e;

    invoke-static {p1, v1}, Lcom/e39/ak/e39ibus/app/d3/b/e;->G(Lcom/e39/ak/e39ibus/app/d3/b/e;Z)Z

    .line 6
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/d3/b/e$a;->a:Lcom/e39/ak/e39ibus/app/d3/b/e;

    invoke-static {p1, v4}, Lcom/e39/ak/e39ibus/app/d3/b/e;->I(Lcom/e39/ak/e39ibus/app/d3/b/e;Z)Z

    .line 7
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/d3/b/e$a;->a:Lcom/e39/ak/e39ibus/app/d3/b/e;

    invoke-static {p1}, Lcom/e39/ak/e39ibus/app/d3/b/e;->J(Lcom/e39/ak/e39ibus/app/d3/b/e;)Z

    move-result p1

    if-eqz p1, :cond_3

    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/d3/b/e$a;->a:Lcom/e39/ak/e39ibus/app/d3/b/e;

    invoke-static {p1}, Lcom/e39/ak/e39ibus/app/d3/b/e;->K(Lcom/e39/ak/e39ibus/app/d3/b/e;)Lcom/e39/ak/e39ibus/app/d3/b/j$b;

    move-result-object p1

    if-eqz p1, :cond_3

    .line 8
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/d3/b/e$a;->a:Lcom/e39/ak/e39ibus/app/d3/b/e;

    invoke-static {p1}, Lcom/e39/ak/e39ibus/app/d3/b/e;->K(Lcom/e39/ak/e39ibus/app/d3/b/e;)Lcom/e39/ak/e39ibus/app/d3/b/j$b;

    move-result-object p1

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/d3/b/e$a;->a:Lcom/e39/ak/e39ibus/app/d3/b/e;

    invoke-static {v1}, Lcom/e39/ak/e39ibus/app/d3/b/e;->E(Lcom/e39/ak/e39ibus/app/d3/b/e;)Z

    move-result v1

    invoke-interface {p1, v1}, Lcom/e39/ak/e39ibus/app/d3/b/j$b;->a(Z)V

    .line 9
    :cond_3
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/d3/b/e$a;->a:Lcom/e39/ak/e39ibus/app/d3/b/e;

    invoke-static {p1}, Lcom/e39/ak/e39ibus/app/d3/b/e;->L(Lcom/e39/ak/e39ibus/app/d3/b/e;)Z

    move-result p1

    if-eqz p1, :cond_4

    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/d3/b/e$a;->a:Lcom/e39/ak/e39ibus/app/d3/b/e;

    invoke-static {p1}, Lcom/e39/ak/e39ibus/app/d3/b/e;->M(Lcom/e39/ak/e39ibus/app/d3/b/e;)Lcom/e39/ak/e39ibus/app/d3/b/j$c;

    move-result-object p1

    if-eqz p1, :cond_4

    .line 10
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/d3/b/e$a;->a:Lcom/e39/ak/e39ibus/app/d3/b/e;

    invoke-static {p1}, Lcom/e39/ak/e39ibus/app/d3/b/e;->M(Lcom/e39/ak/e39ibus/app/d3/b/e;)Lcom/e39/ak/e39ibus/app/d3/b/j$c;

    move-result-object p1

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/d3/b/e$a;->a:Lcom/e39/ak/e39ibus/app/d3/b/e;

    invoke-static {v1}, Lcom/e39/ak/e39ibus/app/d3/b/e;->H(Lcom/e39/ak/e39ibus/app/d3/b/e;)Z

    move-result v1

    invoke-interface {p1, v1}, Lcom/e39/ak/e39ibus/app/d3/b/j$c;->a(Z)V

    .line 11
    :cond_4
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/d3/b/e$a;->a:Lcom/e39/ak/e39ibus/app/d3/b/e;

    invoke-static {p1, v0}, Lcom/e39/ak/e39ibus/app/d3/b/e;->D(Lcom/e39/ak/e39ibus/app/d3/b/e;Z)Z

    return-void

    .line 12
    :cond_5
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/e$a;->a:Lcom/e39/ak/e39ibus/app/d3/b/e;

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/d3/b/e;->J(Lcom/e39/ak/e39ibus/app/d3/b/e;)Z

    move-result v0

    if-eqz v0, :cond_6

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/e$a;->a:Lcom/e39/ak/e39ibus/app/d3/b/e;

    .line 13
    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/d3/b/e;->E(Lcom/e39/ak/e39ibus/app/d3/b/e;)Z

    move-result v0

    if-eq v1, v0, :cond_6

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/e$a;->a:Lcom/e39/ak/e39ibus/app/d3/b/e;

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/d3/b/e;->K(Lcom/e39/ak/e39ibus/app/d3/b/e;)Lcom/e39/ak/e39ibus/app/d3/b/j$b;

    move-result-object v0

    if-eqz v0, :cond_6

    .line 14
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/e$a;->a:Lcom/e39/ak/e39ibus/app/d3/b/e;

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/d3/b/e;->E(Lcom/e39/ak/e39ibus/app/d3/b/e;)Z

    move-result v1

    xor-int/2addr v1, v3

    invoke-static {v0, v1}, Lcom/e39/ak/e39ibus/app/d3/b/e;->G(Lcom/e39/ak/e39ibus/app/d3/b/e;Z)Z

    .line 15
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/e$a;->a:Lcom/e39/ak/e39ibus/app/d3/b/e;

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/d3/b/e;->K(Lcom/e39/ak/e39ibus/app/d3/b/e;)Lcom/e39/ak/e39ibus/app/d3/b/j$b;

    move-result-object v0

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/d3/b/e$a;->a:Lcom/e39/ak/e39ibus/app/d3/b/e;

    invoke-static {v1}, Lcom/e39/ak/e39ibus/app/d3/b/e;->E(Lcom/e39/ak/e39ibus/app/d3/b/e;)Z

    move-result v1

    invoke-interface {v0, v1}, Lcom/e39/ak/e39ibus/app/d3/b/j$b;->a(Z)V

    .line 16
    :cond_6
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/e$a;->a:Lcom/e39/ak/e39ibus/app/d3/b/e;

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/d3/b/e;->L(Lcom/e39/ak/e39ibus/app/d3/b/e;)Z

    move-result v0

    if-eqz v0, :cond_7

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/e$a;->a:Lcom/e39/ak/e39ibus/app/d3/b/e;

    .line 17
    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/d3/b/e;->H(Lcom/e39/ak/e39ibus/app/d3/b/e;)Z

    move-result v0

    if-eq v4, v0, :cond_7

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/e$a;->a:Lcom/e39/ak/e39ibus/app/d3/b/e;

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/d3/b/e;->M(Lcom/e39/ak/e39ibus/app/d3/b/e;)Lcom/e39/ak/e39ibus/app/d3/b/j$c;

    move-result-object v0

    if-eqz v0, :cond_7

    .line 18
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/e$a;->a:Lcom/e39/ak/e39ibus/app/d3/b/e;

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/d3/b/e;->H(Lcom/e39/ak/e39ibus/app/d3/b/e;)Z

    move-result v1

    xor-int/2addr v1, v3

    invoke-static {v0, v1}, Lcom/e39/ak/e39ibus/app/d3/b/e;->I(Lcom/e39/ak/e39ibus/app/d3/b/e;Z)Z

    .line 19
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/e$a;->a:Lcom/e39/ak/e39ibus/app/d3/b/e;

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/d3/b/e;->M(Lcom/e39/ak/e39ibus/app/d3/b/e;)Lcom/e39/ak/e39ibus/app/d3/b/j$c;

    move-result-object v0

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/d3/b/e$a;->a:Lcom/e39/ak/e39ibus/app/d3/b/e;

    invoke-static {v1}, Lcom/e39/ak/e39ibus/app/d3/b/e;->H(Lcom/e39/ak/e39ibus/app/d3/b/e;)Z

    move-result v1

    invoke-interface {v0, v1}, Lcom/e39/ak/e39ibus/app/d3/b/j$c;->a(Z)V

    .line 20
    :cond_7
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/e$a;->a:Lcom/e39/ak/e39ibus/app/d3/b/e;

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/d3/b/e;->N(Lcom/e39/ak/e39ibus/app/d3/b/e;)Lcom/e39/ak/e39ibus/app/d3/b/j$f;

    move-result-object v0

    if-eqz v0, :cond_8

    .line 21
    aget-byte v0, p1, v3

    const/4 v1, 0x4

    and-int/2addr v0, v1

    if-ne v0, v1, :cond_8

    .line 22
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/e$a;->a:Lcom/e39/ak/e39ibus/app/d3/b/e;

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/d3/b/e;->N(Lcom/e39/ak/e39ibus/app/d3/b/e;)Lcom/e39/ak/e39ibus/app/d3/b/j$f;

    move-result-object v0

    invoke-interface {v0}, Lcom/e39/ak/e39ibus/app/d3/b/j$f;->a()V

    .line 23
    :cond_8
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/e$a;->a:Lcom/e39/ak/e39ibus/app/d3/b/e;

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/d3/b/e;->O(Lcom/e39/ak/e39ibus/app/d3/b/e;)Lcom/e39/ak/e39ibus/app/d3/b/j$d;

    move-result-object v0

    if-eqz v0, :cond_9

    .line 24
    aget-byte v0, p1, v3

    const/16 v1, 0x8

    and-int/2addr v0, v1

    if-ne v0, v1, :cond_9

    .line 25
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/e$a;->a:Lcom/e39/ak/e39ibus/app/d3/b/e;

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/d3/b/e;->O(Lcom/e39/ak/e39ibus/app/d3/b/e;)Lcom/e39/ak/e39ibus/app/d3/b/j$d;

    move-result-object v0

    invoke-interface {v0}, Lcom/e39/ak/e39ibus/app/d3/b/j$d;->a()V

    .line 26
    :cond_9
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/e$a;->a:Lcom/e39/ak/e39ibus/app/d3/b/e;

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/d3/b/e;->P(Lcom/e39/ak/e39ibus/app/d3/b/e;)Lcom/e39/ak/e39ibus/app/d3/b/j$e;

    move-result-object v0

    if-eqz v0, :cond_a

    .line 27
    aget-byte v0, p1, v3

    const/4 v1, 0x2

    and-int/2addr v0, v1

    if-ne v0, v1, :cond_a

    .line 28
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/e$a;->a:Lcom/e39/ak/e39ibus/app/d3/b/e;

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/d3/b/e;->P(Lcom/e39/ak/e39ibus/app/d3/b/e;)Lcom/e39/ak/e39ibus/app/d3/b/j$e;

    move-result-object v0

    invoke-interface {v0}, Lcom/e39/ak/e39ibus/app/d3/b/j$e;->a()V

    .line 29
    :cond_a
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/e$a;->a:Lcom/e39/ak/e39ibus/app/d3/b/e;

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/d3/b/e;->F(Lcom/e39/ak/e39ibus/app/d3/b/e;)Lcom/e39/ak/e39ibus/app/d3/b/j$a;

    move-result-object v0

    if-eqz v0, :cond_b

    .line 30
    aget-byte p1, p1, v3

    and-int/2addr p1, v2

    if-ne p1, v2, :cond_b

    .line 31
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/d3/b/e$a;->a:Lcom/e39/ak/e39ibus/app/d3/b/e;

    invoke-static {p1}, Lcom/e39/ak/e39ibus/app/d3/b/e;->F(Lcom/e39/ak/e39ibus/app/d3/b/e;)Lcom/e39/ak/e39ibus/app/d3/b/j$a;

    move-result-object p1

    invoke-interface {p1}, Lcom/e39/ak/e39ibus/app/d3/b/j$a;->a()V

    :cond_b
    return-void
.end method
