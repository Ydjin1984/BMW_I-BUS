.class Lcom/e39/ak/e39ibus/app/j2/a$s0$b;
.super Ljava/lang/Object;
.source "Bordcomputer.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/j2/a$s0;->onReceive(Landroid/content/Context;Landroid/content/Intent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Lcom/e39/ak/e39ibus/app/j2/a$s0;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/j2/a$s0;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/a$s0$b;->b:Lcom/e39/ak/e39ibus/app/j2/a$s0;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$s0$b;->b:Lcom/e39/ak/e39ibus/app/j2/a$s0;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$s0;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/j2/a;->j4:Landroid/widget/TextView;

    const-wide v2, 0x2d5e0f4338230125L    # 3.6891370334273306E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/e39/ak/e39ibus/app/j2/a;->b3(Landroid/widget/TextView;Ljava/lang/String;)V

    return-void
.end method
