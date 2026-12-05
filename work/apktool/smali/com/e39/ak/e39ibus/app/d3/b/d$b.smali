.class Lcom/e39/ak/e39ibus/app/d3/b/d$b;
.super Lcom/e39/ak/e39ibus/app/d3/b/a;
.source "CP2102SerialDevice.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/e39/ak/e39ibus/app/d3/b/d;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "b"
.end annotation


# instance fields
.field private final e:J

.field final synthetic f:Lcom/e39/ak/e39ibus/app/d3/b/d;


# direct methods
.method private constructor <init>(Lcom/e39/ak/e39ibus/app/d3/b/d;)V
    .locals 2

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/d3/b/d$b;->f:Lcom/e39/ak/e39ibus/app/d3/b/d;

    invoke-direct {p0}, Lcom/e39/ak/e39ibus/app/d3/b/a;-><init>()V

    const-wide/16 v0, 0x2

    .line 2
    iput-wide v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/d$b;->e:J

    return-void
.end method

.method synthetic constructor <init>(Lcom/e39/ak/e39ibus/app/d3/b/d;Lcom/e39/ak/e39ibus/app/d3/b/d$a;)V
    .locals 0

    .line 3
    invoke-direct {p0, p1}, Lcom/e39/ak/e39ibus/app/d3/b/d$b;-><init>(Lcom/e39/ak/e39ibus/app/d3/b/d;)V

    return-void
.end method

.method private c()[B
    .locals 2

    .line 1
    monitor-enter p0

    const-wide/16 v0, 0x2

    .line 2
    :try_start_0
    invoke-virtual {p0, v0, v1}, Ljava/lang/Object;->wait(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    goto :goto_1

    :catch_0
    move-exception v0

    .line 3
    :try_start_1
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 4
    :goto_0
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 5
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/d$b;->f:Lcom/e39/ak/e39ibus/app/d3/b/d;

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/d3/b/d;->K(Lcom/e39/ak/e39ibus/app/d3/b/d;)[B

    move-result-object v0

    return-object v0

    .line 6
    :goto_1
    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v0
.end method


# virtual methods
.method public a()V
    .locals 6

    .line 1
    iget-boolean v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/a;->b:Z

    const/4 v1, 0x0

    if-nez v0, :cond_3

    .line 2
    invoke-direct {p0}, Lcom/e39/ak/e39ibus/app/d3/b/d$b;->c()[B

    move-result-object v0

    .line 3
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/d3/b/d$b;->f:Lcom/e39/ak/e39ibus/app/d3/b/d;

    invoke-static {v2}, Lcom/e39/ak/e39ibus/app/d3/b/d;->C(Lcom/e39/ak/e39ibus/app/d3/b/d;)Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_1

    .line 4
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/d3/b/d$b;->f:Lcom/e39/ak/e39ibus/app/d3/b/d;

    invoke-static {v2}, Lcom/e39/ak/e39ibus/app/d3/b/d;->D(Lcom/e39/ak/e39ibus/app/d3/b/d;)Z

    move-result v2

    aget-byte v4, v0, v1

    const/16 v5, 0x10

    and-int/2addr v4, v5

    if-ne v4, v5, :cond_0

    const/4 v4, 0x1

    goto :goto_0

    :cond_0
    const/4 v4, 0x0

    :goto_0
    if-eq v2, v4, :cond_1

    .line 5
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/d3/b/d$b;->f:Lcom/e39/ak/e39ibus/app/d3/b/d;

    invoke-static {v2}, Lcom/e39/ak/e39ibus/app/d3/b/d;->D(Lcom/e39/ak/e39ibus/app/d3/b/d;)Z

    move-result v4

    xor-int/2addr v4, v3

    invoke-static {v2, v4}, Lcom/e39/ak/e39ibus/app/d3/b/d;->E(Lcom/e39/ak/e39ibus/app/d3/b/d;Z)Z

    .line 6
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/d3/b/d$b;->f:Lcom/e39/ak/e39ibus/app/d3/b/d;

    invoke-static {v2}, Lcom/e39/ak/e39ibus/app/d3/b/d;->F(Lcom/e39/ak/e39ibus/app/d3/b/d;)Lcom/e39/ak/e39ibus/app/d3/b/j$b;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 7
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/d3/b/d$b;->f:Lcom/e39/ak/e39ibus/app/d3/b/d;

    invoke-static {v2}, Lcom/e39/ak/e39ibus/app/d3/b/d;->F(Lcom/e39/ak/e39ibus/app/d3/b/d;)Lcom/e39/ak/e39ibus/app/d3/b/j$b;

    move-result-object v2

    iget-object v4, p0, Lcom/e39/ak/e39ibus/app/d3/b/d$b;->f:Lcom/e39/ak/e39ibus/app/d3/b/d;

    invoke-static {v4}, Lcom/e39/ak/e39ibus/app/d3/b/d;->D(Lcom/e39/ak/e39ibus/app/d3/b/d;)Z

    move-result v4

    invoke-interface {v2, v4}, Lcom/e39/ak/e39ibus/app/d3/b/j$b;->a(Z)V

    .line 8
    :cond_1
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/d3/b/d$b;->f:Lcom/e39/ak/e39ibus/app/d3/b/d;

    invoke-static {v2}, Lcom/e39/ak/e39ibus/app/d3/b/d;->G(Lcom/e39/ak/e39ibus/app/d3/b/d;)Z

    move-result v2

    if-eqz v2, :cond_6

    .line 9
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/d3/b/d$b;->f:Lcom/e39/ak/e39ibus/app/d3/b/d;

    invoke-static {v2}, Lcom/e39/ak/e39ibus/app/d3/b/d;->H(Lcom/e39/ak/e39ibus/app/d3/b/d;)Z

    move-result v2

    aget-byte v0, v0, v1

    const/16 v4, 0x20

    and-int/2addr v0, v4

    if-ne v0, v4, :cond_2

    const/4 v1, 0x1

    :cond_2
    if-eq v2, v1, :cond_6

    .line 10
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/d$b;->f:Lcom/e39/ak/e39ibus/app/d3/b/d;

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/d3/b/d;->H(Lcom/e39/ak/e39ibus/app/d3/b/d;)Z

    move-result v1

    xor-int/2addr v1, v3

    invoke-static {v0, v1}, Lcom/e39/ak/e39ibus/app/d3/b/d;->I(Lcom/e39/ak/e39ibus/app/d3/b/d;Z)Z

    .line 11
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/d$b;->f:Lcom/e39/ak/e39ibus/app/d3/b/d;

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/d3/b/d;->J(Lcom/e39/ak/e39ibus/app/d3/b/d;)Lcom/e39/ak/e39ibus/app/d3/b/j$c;

    move-result-object v0

    if-eqz v0, :cond_6

    .line 12
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/d$b;->f:Lcom/e39/ak/e39ibus/app/d3/b/d;

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/d3/b/d;->J(Lcom/e39/ak/e39ibus/app/d3/b/d;)Lcom/e39/ak/e39ibus/app/d3/b/j$c;

    move-result-object v0

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/d3/b/d$b;->f:Lcom/e39/ak/e39ibus/app/d3/b/d;

    invoke-static {v1}, Lcom/e39/ak/e39ibus/app/d3/b/d;->H(Lcom/e39/ak/e39ibus/app/d3/b/d;)Z

    move-result v1

    invoke-interface {v0, v1}, Lcom/e39/ak/e39ibus/app/d3/b/j$c;->a(Z)V

    goto :goto_1

    .line 13
    :cond_3
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/d$b;->f:Lcom/e39/ak/e39ibus/app/d3/b/d;

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/d3/b/d;->C(Lcom/e39/ak/e39ibus/app/d3/b/d;)Z

    move-result v0

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/d$b;->f:Lcom/e39/ak/e39ibus/app/d3/b/d;

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/d3/b/d;->F(Lcom/e39/ak/e39ibus/app/d3/b/d;)Lcom/e39/ak/e39ibus/app/d3/b/j$b;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 14
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/d$b;->f:Lcom/e39/ak/e39ibus/app/d3/b/d;

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/d3/b/d;->F(Lcom/e39/ak/e39ibus/app/d3/b/d;)Lcom/e39/ak/e39ibus/app/d3/b/j$b;

    move-result-object v0

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/d3/b/d$b;->f:Lcom/e39/ak/e39ibus/app/d3/b/d;

    invoke-static {v2}, Lcom/e39/ak/e39ibus/app/d3/b/d;->D(Lcom/e39/ak/e39ibus/app/d3/b/d;)Z

    move-result v2

    invoke-interface {v0, v2}, Lcom/e39/ak/e39ibus/app/d3/b/j$b;->a(Z)V

    .line 15
    :cond_4
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/d$b;->f:Lcom/e39/ak/e39ibus/app/d3/b/d;

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/d3/b/d;->G(Lcom/e39/ak/e39ibus/app/d3/b/d;)Z

    move-result v0

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/d$b;->f:Lcom/e39/ak/e39ibus/app/d3/b/d;

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/d3/b/d;->J(Lcom/e39/ak/e39ibus/app/d3/b/d;)Lcom/e39/ak/e39ibus/app/d3/b/j$c;

    move-result-object v0

    if-eqz v0, :cond_5

    .line 16
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/d$b;->f:Lcom/e39/ak/e39ibus/app/d3/b/d;

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/d3/b/d;->J(Lcom/e39/ak/e39ibus/app/d3/b/d;)Lcom/e39/ak/e39ibus/app/d3/b/j$c;

    move-result-object v0

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/d3/b/d$b;->f:Lcom/e39/ak/e39ibus/app/d3/b/d;

    invoke-static {v2}, Lcom/e39/ak/e39ibus/app/d3/b/d;->H(Lcom/e39/ak/e39ibus/app/d3/b/d;)Z

    move-result v2

    invoke-interface {v0, v2}, Lcom/e39/ak/e39ibus/app/d3/b/j$c;->a(Z)V

    .line 17
    :cond_5
    iput-boolean v1, p0, Lcom/e39/ak/e39ibus/app/d3/b/a;->b:Z

    :cond_6
    :goto_1
    return-void
.end method
