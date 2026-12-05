.class Lcom/e39/ak/e39ibus/app/p028/e$d;
.super Ljava/lang/Object;
.source "FirmwareUpdateCheck.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/p028/e;->m(Lcom/e39/ak/e39ibus/app/p028/b;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Lcom/e39/ak/e39ibus/app/p028/b;

.field final synthetic c:Lcom/e39/ak/e39ibus/app/p028/e;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/p028/e;Lcom/e39/ak/e39ibus/app/p028/b;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/p028/e$d;->c:Lcom/e39/ak/e39ibus/app/p028/e;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/p028/e$d;->b:Lcom/e39/ak/e39ibus/app/p028/b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 1
    sget-boolean v0, Lcom/e39/ak/e39ibus/app/o1;->s:Z

    if-nez v0, :cond_0

    .line 2
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/p028/e$d;->c:Lcom/e39/ak/e39ibus/app/p028/e;

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/p028/e$d;->b:Lcom/e39/ak/e39ibus/app/p028/b;

    invoke-virtual {v0, v1}, Lcom/e39/ak/e39ibus/app/p028/e;->k(Lcom/e39/ak/e39ibus/app/p028/b;)V

    :cond_0
    return-void
.end method
