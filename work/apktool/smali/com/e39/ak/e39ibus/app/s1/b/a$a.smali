.class Lcom/e39/ak/e39ibus/app/s1/b/a$a;
.super Ljava/lang/Object;
.source "GridViewAdapter.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/s1/b/a;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:I

.field final synthetic c:Lcom/e39/ak/e39ibus/app/s1/b/a;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/s1/b/a;I)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/s1/b/a$a;->c:Lcom/e39/ak/e39ibus/app/s1/b/a;

    iput p2, p0, Lcom/e39/ak/e39ibus/app/s1/b/a$a;->b:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 1
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/s1/b/a$a;->c:Lcom/e39/ak/e39ibus/app/s1/b/a;

    invoke-static {p1}, Lcom/e39/ak/e39ibus/app/s1/b/a;->a(Lcom/e39/ak/e39ibus/app/s1/b/a;)Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p1

    .line 2
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/s1/b/a$a;->c:Lcom/e39/ak/e39ibus/app/s1/b/a;

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/s1/b/a;->a(Lcom/e39/ak/e39ibus/app/s1/b/a;)Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/s1/b/a$a;->c:Lcom/e39/ak/e39ibus/app/s1/b/a;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/s1/b/a;->b:Ljava/util/ArrayList;

    iget v2, p0, Lcom/e39/ak/e39ibus/app/s1/b/a$a;->b:I

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/e39/ak/e39ibus/app/s1/c;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/s1/c;->a:Ljava/lang/String;

    invoke-virtual {p1, v1}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
