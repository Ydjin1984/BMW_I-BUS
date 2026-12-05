.class Lcom/e39/ak/e39ibus/app/t1/d$e;
.super Ljava/lang/Object;
.source "V7StatusFragment.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/t1/d;->T1()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Landroid/widget/ArrayAdapter;

.field final synthetic c:Lcom/e39/ak/e39ibus/app/t1/d;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/t1/d;Landroid/widget/ArrayAdapter;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/t1/d$e;->c:Lcom/e39/ak/e39ibus/app/t1/d;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/t1/d$e;->b:Landroid/widget/ArrayAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    .line 1
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/t1/d$e;->b:Landroid/widget/ArrayAdapter;

    invoke-virtual {p1, p2}, Landroid/widget/ArrayAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    .line 2
    new-instance p2, Landroid/content/Intent;

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/t1/d$e;->c:Lcom/e39/ak/e39ibus/app/t1/d;

    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v0

    const-class v1, Lcom/e39/ak/e39ibus/app/ListFileActivity;

    invoke-direct {p2, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-wide v0, 0x2d5ed89338230125L    # 3.7856469824734975E-90

    .line 3
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-wide v0, 0x2d5ed88e38230125L    # 3.785637619120788E-90

    .line 4
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x1

    invoke-virtual {p2, p1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 5
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/t1/d$e;->c:Lcom/e39/ak/e39ibus/app/t1/d;

    invoke-virtual {p1, p2, v0}, Landroidx/fragment/app/Fragment;->Q1(Landroid/content/Intent;I)V

    return-void
.end method
