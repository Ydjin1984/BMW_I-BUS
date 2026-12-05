.class Lcom/e39/ak/e39ibus/app/p028/h$a;
.super Ljava/lang/Object;
.source "UpdateCheck.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/p028/h;->k(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Ljava/lang/String;

.field final synthetic c:Lcom/e39/ak/e39ibus/app/p028/h;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/p028/h;Ljava/lang/String;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/p028/h$a;->c:Lcom/e39/ak/e39ibus/app/p028/h;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/p028/h$a;->b:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/p028/h$a;->c:Lcom/e39/ak/e39ibus/app/p028/h;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/p028/h;->g:Lcom/e39/ak/e39ibus/app/e1;

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/p028/h$a;->b:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/e39/ak/e39ibus/app/e1;->c(Ljava/lang/String;)V

    return-void
.end method
