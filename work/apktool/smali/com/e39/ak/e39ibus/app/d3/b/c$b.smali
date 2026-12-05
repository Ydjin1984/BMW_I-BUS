.class Lcom/e39/ak/e39ibus/app/d3/b/c$b;
.super Lcom/e39/ak/e39ibus/app/d3/b/a;
.source "CH34xSerialDevice.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/e39/ak/e39ibus/app/d3/b/c;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "b"
.end annotation


# instance fields
.field private final e:J

.field final synthetic f:Lcom/e39/ak/e39ibus/app/d3/b/c;


# direct methods
.method private constructor <init>(Lcom/e39/ak/e39ibus/app/d3/b/c;)V
    .locals 2

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/d3/b/c$b;->f:Lcom/e39/ak/e39ibus/app/d3/b/c;

    invoke-direct {p0}, Lcom/e39/ak/e39ibus/app/d3/b/a;-><init>()V

    const-wide/16 v0, 0x1

    .line 2
    iput-wide v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/c$b;->e:J

    return-void
.end method

.method synthetic constructor <init>(Lcom/e39/ak/e39ibus/app/d3/b/c;Lcom/e39/ak/e39ibus/app/d3/b/c$a;)V
    .locals 0

    .line 3
    invoke-direct {p0, p1}, Lcom/e39/ak/e39ibus/app/d3/b/c$b;-><init>(Lcom/e39/ak/e39ibus/app/d3/b/c;)V

    return-void
.end method


# virtual methods
.method public a()V
    .locals 2

    .line 1
    iget-boolean v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/a;->b:Z

    if-nez v0, :cond_1

    .line 2
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/c$b;->f:Lcom/e39/ak/e39ibus/app/d3/b/c;

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/d3/b/c;->C(Lcom/e39/ak/e39ibus/app/d3/b/c;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 3
    invoke-virtual {p0}, Lcom/e39/ak/e39ibus/app/d3/b/c$b;->c()Z

    move-result v0

    .line 4
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/d3/b/c$b;->f:Lcom/e39/ak/e39ibus/app/d3/b/c;

    invoke-static {v1}, Lcom/e39/ak/e39ibus/app/d3/b/c;->D(Lcom/e39/ak/e39ibus/app/d3/b/c;)Z

    move-result v1

    if-eq v1, v0, :cond_0

    .line 5
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/c$b;->f:Lcom/e39/ak/e39ibus/app/d3/b/c;

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/d3/b/c;->D(Lcom/e39/ak/e39ibus/app/d3/b/c;)Z

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    invoke-static {v0, v1}, Lcom/e39/ak/e39ibus/app/d3/b/c;->E(Lcom/e39/ak/e39ibus/app/d3/b/c;Z)Z

    .line 6
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/c$b;->f:Lcom/e39/ak/e39ibus/app/d3/b/c;

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/d3/b/c;->F(Lcom/e39/ak/e39ibus/app/d3/b/c;)Lcom/e39/ak/e39ibus/app/d3/b/j$b;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 7
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/c$b;->f:Lcom/e39/ak/e39ibus/app/d3/b/c;

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/d3/b/c;->F(Lcom/e39/ak/e39ibus/app/d3/b/c;)Lcom/e39/ak/e39ibus/app/d3/b/j$b;

    move-result-object v0

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/d3/b/c$b;->f:Lcom/e39/ak/e39ibus/app/d3/b/c;

    invoke-static {v1}, Lcom/e39/ak/e39ibus/app/d3/b/c;->D(Lcom/e39/ak/e39ibus/app/d3/b/c;)Z

    move-result v1

    invoke-interface {v0, v1}, Lcom/e39/ak/e39ibus/app/d3/b/j$b;->a(Z)V

    .line 8
    :cond_0
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/c$b;->f:Lcom/e39/ak/e39ibus/app/d3/b/c;

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/d3/b/c;->G(Lcom/e39/ak/e39ibus/app/d3/b/c;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 9
    invoke-virtual {p0}, Lcom/e39/ak/e39ibus/app/d3/b/c$b;->d()Z

    move-result v0

    .line 10
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/d3/b/c$b;->f:Lcom/e39/ak/e39ibus/app/d3/b/c;

    invoke-static {v1}, Lcom/e39/ak/e39ibus/app/d3/b/c;->H(Lcom/e39/ak/e39ibus/app/d3/b/c;)Z

    move-result v1

    if-eq v1, v0, :cond_4

    .line 11
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/c$b;->f:Lcom/e39/ak/e39ibus/app/d3/b/c;

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/d3/b/c;->H(Lcom/e39/ak/e39ibus/app/d3/b/c;)Z

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    invoke-static {v0, v1}, Lcom/e39/ak/e39ibus/app/d3/b/c;->I(Lcom/e39/ak/e39ibus/app/d3/b/c;Z)Z

    .line 12
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/c$b;->f:Lcom/e39/ak/e39ibus/app/d3/b/c;

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/d3/b/c;->J(Lcom/e39/ak/e39ibus/app/d3/b/c;)Lcom/e39/ak/e39ibus/app/d3/b/j$c;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 13
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/c$b;->f:Lcom/e39/ak/e39ibus/app/d3/b/c;

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/d3/b/c;->J(Lcom/e39/ak/e39ibus/app/d3/b/c;)Lcom/e39/ak/e39ibus/app/d3/b/j$c;

    move-result-object v0

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/d3/b/c$b;->f:Lcom/e39/ak/e39ibus/app/d3/b/c;

    invoke-static {v1}, Lcom/e39/ak/e39ibus/app/d3/b/c;->H(Lcom/e39/ak/e39ibus/app/d3/b/c;)Z

    move-result v1

    invoke-interface {v0, v1}, Lcom/e39/ak/e39ibus/app/d3/b/j$c;->a(Z)V

    goto :goto_0

    .line 14
    :cond_1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/c$b;->f:Lcom/e39/ak/e39ibus/app/d3/b/c;

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/d3/b/c;->C(Lcom/e39/ak/e39ibus/app/d3/b/c;)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/c$b;->f:Lcom/e39/ak/e39ibus/app/d3/b/c;

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/d3/b/c;->F(Lcom/e39/ak/e39ibus/app/d3/b/c;)Lcom/e39/ak/e39ibus/app/d3/b/j$b;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 15
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/c$b;->f:Lcom/e39/ak/e39ibus/app/d3/b/c;

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/d3/b/c;->F(Lcom/e39/ak/e39ibus/app/d3/b/c;)Lcom/e39/ak/e39ibus/app/d3/b/j$b;

    move-result-object v0

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/d3/b/c$b;->f:Lcom/e39/ak/e39ibus/app/d3/b/c;

    invoke-static {v1}, Lcom/e39/ak/e39ibus/app/d3/b/c;->D(Lcom/e39/ak/e39ibus/app/d3/b/c;)Z

    move-result v1

    invoke-interface {v0, v1}, Lcom/e39/ak/e39ibus/app/d3/b/j$b;->a(Z)V

    .line 16
    :cond_2
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/c$b;->f:Lcom/e39/ak/e39ibus/app/d3/b/c;

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/d3/b/c;->G(Lcom/e39/ak/e39ibus/app/d3/b/c;)Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/c$b;->f:Lcom/e39/ak/e39ibus/app/d3/b/c;

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/d3/b/c;->J(Lcom/e39/ak/e39ibus/app/d3/b/c;)Lcom/e39/ak/e39ibus/app/d3/b/j$c;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 17
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/c$b;->f:Lcom/e39/ak/e39ibus/app/d3/b/c;

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/d3/b/c;->J(Lcom/e39/ak/e39ibus/app/d3/b/c;)Lcom/e39/ak/e39ibus/app/d3/b/j$c;

    move-result-object v0

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/d3/b/c$b;->f:Lcom/e39/ak/e39ibus/app/d3/b/c;

    invoke-static {v1}, Lcom/e39/ak/e39ibus/app/d3/b/c;->H(Lcom/e39/ak/e39ibus/app/d3/b/c;)Z

    move-result v1

    invoke-interface {v0, v1}, Lcom/e39/ak/e39ibus/app/d3/b/j$c;->a(Z)V

    :cond_3
    const/4 v0, 0x0

    .line 18
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/a;->b:Z

    :cond_4
    :goto_0
    return-void
.end method

.method public c()Z
    .locals 2

    .line 1
    monitor-enter p0

    const-wide/16 v0, 0x1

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
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/c$b;->f:Lcom/e39/ak/e39ibus/app/d3/b/c;

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/d3/b/c;->K(Lcom/e39/ak/e39ibus/app/d3/b/c;)Z

    move-result v0

    return v0

    .line 6
    :goto_1
    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v0
.end method

.method public d()Z
    .locals 2

    .line 1
    monitor-enter p0

    const-wide/16 v0, 0x1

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
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/c$b;->f:Lcom/e39/ak/e39ibus/app/d3/b/c;

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/d3/b/c;->L(Lcom/e39/ak/e39ibus/app/d3/b/c;)Z

    move-result v0

    return v0

    .line 6
    :goto_1
    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v0
.end method
