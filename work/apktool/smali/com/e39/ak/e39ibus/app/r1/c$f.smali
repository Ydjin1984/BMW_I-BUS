.class Lcom/e39/ak/e39ibus/app/r1/c$f;
.super Ljava/lang/Object;
.source "FaultMemory.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/r1/c;->Z1([Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Lcom/e39/ak/e39ibus/app/r1/c;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/r1/c;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/r1/c$f;->b:Lcom/e39/ak/e39ibus/app/r1/c;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    .line 1
    new-instance p2, Lcom/e39/ak/e39ibus/app/i1;

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/r1/c$f;->b:Lcom/e39/ak/e39ibus/app/r1/c;

    const v1, 0x7f12000a

    invoke-virtual {v0, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/r1/c$f;->b:Lcom/e39/ak/e39ibus/app/r1/c;

    invoke-virtual {v1}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v1

    invoke-direct {p2, v0, v1}, Lcom/e39/ak/e39ibus/app/i1;-><init>(Ljava/lang/String;Landroid/content/Context;)V

    .line 2
    invoke-virtual {p2}, Lcom/e39/ak/e39ibus/app/i1;->b()V

    .line 3
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    return-void
.end method
