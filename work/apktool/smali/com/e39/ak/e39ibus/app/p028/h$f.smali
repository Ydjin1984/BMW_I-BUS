.class Lcom/e39/ak/e39ibus/app/p028/h$f;
.super Ljava/lang/Object;
.source "UpdateCheck.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/p028/h;->h(Lcom/e39/ak/e39ibus/app/p028/b;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Lcom/e39/ak/e39ibus/app/p028/h;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/p028/h;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/p028/h$f;->b:Lcom/e39/ak/e39ibus/app/p028/h;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 1
    sget-boolean v0, Lcom/e39/ak/e39ibus/app/o1;->s:Z

    if-nez v0, :cond_0

    .line 2
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/p028/h$f;->b:Lcom/e39/ak/e39ibus/app/p028/h;

    invoke-virtual {v0}, Lcom/e39/ak/e39ibus/app/p028/h;->f()V

    :cond_0
    return-void
.end method
