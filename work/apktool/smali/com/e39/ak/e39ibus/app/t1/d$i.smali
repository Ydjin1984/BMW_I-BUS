.class Lcom/e39/ak/e39ibus/app/t1/d$i;
.super Ljava/lang/Object;
.source "V7StatusFragment.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/t1/d;->X1()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Lcom/e39/ak/e39ibus/app/t1/d;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/t1/d;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/t1/d$i;->b:Lcom/e39/ak/e39ibus/app/t1/d;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 1
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    const-wide p1, 0x2d5ed88038230125L    # 3.785611401733202E-90

    .line 2
    invoke-static {p1, p2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    sput-object p1, Lcom/e39/ak/e39ibus/app/t1/c;->c:Ljava/lang/String;

    .line 3
    new-instance p1, Lcom/e39/ak/e39ibus/app/p028/e;

    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/t1/d$i;->b:Lcom/e39/ak/e39ibus/app/t1/d;

    invoke-virtual {p2}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object p2

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/t1/d$i;->b:Lcom/e39/ak/e39ibus/app/t1/d;

    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v0

    invoke-direct {p1, p2, v0}, Lcom/e39/ak/e39ibus/app/p028/e;-><init>(Landroid/content/Context;Landroid/app/Activity;)V

    invoke-virtual {p1}, Lcom/e39/ak/e39ibus/app/p028/e;->n()V

    return-void
.end method
