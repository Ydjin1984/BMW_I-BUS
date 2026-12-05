.class Lcom/e39/ak/e39ibus/app/ActivityE$l;
.super Ljava/lang/Object;
.source "ActivityE.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/ActivityE;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Lcom/e39/ak/e39ibus/app/e1;

.field final synthetic c:Lcom/e39/ak/e39ibus/app/ActivityE;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/ActivityE;Lcom/e39/ak/e39ibus/app/e1;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/ActivityE$l;->c:Lcom/e39/ak/e39ibus/app/ActivityE;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/ActivityE$l;->b:Lcom/e39/ak/e39ibus/app/e1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 5

    const-wide v0, 0x2d5e82b938230125L    # 3.7444894293041274E-90

    .line 1
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    .line 2
    new-instance v0, Landroid/content/Intent;

    const-wide v1, 0x2d5e82b138230125L    # 3.7444744479397924E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-wide v1, 0x2d5e829438230125L    # 3.744420140494078E-90

    .line 3
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/String;

    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/ActivityE$l;->c:Lcom/e39/ak/e39ibus/app/ActivityE;

    const v4, 0x7f1204ac

    invoke-virtual {v3, v4}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v2, v4

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[Ljava/lang/String;)Landroid/content/Intent;

    const-wide v1, 0x2d5e817938230125L    # 3.743890174730727E-90

    .line 4
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    const-wide v2, 0x2d5e815c38230125L    # 3.7438358672850124E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 5
    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 6
    :try_start_0
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/ActivityE$l;->c:Lcom/e39/ak/e39ibus/app/ActivityE;

    invoke-virtual {p1, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Landroid/content/ActivityNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 7
    invoke-virtual {p1}, Landroid/content/ActivityNotFoundException;->printStackTrace()V

    .line 8
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/ActivityE$l;->b:Lcom/e39/ak/e39ibus/app/e1;

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/ActivityE$l;->c:Lcom/e39/ak/e39ibus/app/ActivityE;

    const v1, 0x7f12032c

    invoke-virtual {v0, v1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/e39/ak/e39ibus/app/e1;->c(Ljava/lang/String;)V

    :goto_0
    return-void
.end method
