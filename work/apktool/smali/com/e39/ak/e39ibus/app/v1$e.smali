.class Lcom/e39/ak/e39ibus/app/v1$e;
.super Ljava/lang/Object;
.source "LightControl.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/v1;->b2(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Landroid/widget/ArrayAdapter;

.field final synthetic c:Ljava/lang/String;

.field final synthetic d:Lcom/e39/ak/e39ibus/app/v1;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/v1;Landroid/widget/ArrayAdapter;Ljava/lang/String;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/v1$e;->d:Lcom/e39/ak/e39ibus/app/v1;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/v1$e;->b:Landroid/widget/ArrayAdapter;

    iput-object p3, p0, Lcom/e39/ak/e39ibus/app/v1$e;->c:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    .line 1
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/v1$e;->b:Landroid/widget/ArrayAdapter;

    invoke-virtual {p1, p2}, Landroid/widget/ArrayAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    .line 2
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/v1$e;->c:Ljava/lang/String;

    const-wide v0, 0x2d5edd8638230125L    # 3.7880196560500555E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 3
    :try_start_0
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/v1$e;->d:Lcom/e39/ak/e39ibus/app/v1;

    invoke-virtual {p2}, Lcom/e39/ak/e39ibus/app/v1;->u2()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0, p1}, Lcom/e39/ak/e39ibus/app/v1;->Y1(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 4
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_0

    .line 5
    :cond_0
    new-instance p2, Landroid/content/Intent;

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/v1$e;->d:Lcom/e39/ak/e39ibus/app/v1;

    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v0

    const-class v1, Lcom/e39/ak/e39ibus/app/ListFileActivity;

    invoke-direct {p2, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-wide v0, 0x2d5edc7f38230125L    # 3.787527143697542E-90

    .line 6
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-wide v0, 0x2d5edc7a38230125L    # 3.7875177803448325E-90

    .line 7
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x1

    invoke-virtual {p2, p1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 8
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/v1$e;->d:Lcom/e39/ak/e39ibus/app/v1;

    invoke-virtual {p1, p2}, Landroidx/fragment/app/Fragment;->O1(Landroid/content/Intent;)V

    :goto_0
    return-void
.end method
