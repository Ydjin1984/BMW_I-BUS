.class Lcom/e39/ak/e39ibus/app/MainActivity$u;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/MainActivity;->x0(Ljava/lang/String;Landroid/widget/ImageView;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Ljava/lang/String;

.field final synthetic c:Landroid/content/pm/PackageManager;

.field final synthetic d:Lcom/e39/ak/e39ibus/app/MainActivity;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/MainActivity;Ljava/lang/String;Landroid/content/pm/PackageManager;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/MainActivity$u;->d:Lcom/e39/ak/e39ibus/app/MainActivity;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/MainActivity$u;->b:Ljava/lang/String;

    iput-object p3, p0, Lcom/e39/ak/e39ibus/app/MainActivity$u;->c:Landroid/content/pm/PackageManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 1
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/MainActivity$u;->b:Ljava/lang/String;

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/MainActivity$u;->d:Lcom/e39/ak/e39ibus/app/MainActivity;

    const v1, 0x7f120010

    invoke-virtual {v0, v1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 2
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/MainActivity$u;->d:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-virtual {p1}, Landroidx/fragment/app/e;->z()Landroidx/fragment/app/n;

    move-result-object p1

    .line 3
    invoke-virtual {p1}, Landroidx/fragment/app/n;->l()Landroidx/fragment/app/x;

    move-result-object p1

    const v0, 0x7f090178

    .line 4
    new-instance v1, Lcom/e39/ak/e39ibus/app/s1/a;

    invoke-direct {v1}, Lcom/e39/ak/e39ibus/app/s1/a;-><init>()V

    invoke-virtual {p1, v0, v1}, Landroidx/fragment/app/x;->q(ILandroidx/fragment/app/Fragment;)Landroidx/fragment/app/x;

    move-result-object p1

    invoke-virtual {p1}, Landroidx/fragment/app/x;->i()I

    goto :goto_0

    .line 5
    :cond_0
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/MainActivity$u;->b:Ljava/lang/String;

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/MainActivity$u;->d:Lcom/e39/ak/e39ibus/app/MainActivity;

    const v1, 0x7f120011

    invoke-virtual {v0, v1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 6
    new-instance p1, Landroid/content/Intent;

    const-wide v0, 0x2d5ee4f338230125L    # 3.7915796027501634E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-wide v0, 0x2d5ee4db38230125L    # 3.7915346586571584E-90

    .line 7
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x16d

    .line 8
    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 9
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/MainActivity$u;->d:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-virtual {v0, p1}, Landroid/app/Activity;->sendBroadcast(Landroid/content/Intent;)V

    goto :goto_0

    .line 10
    :cond_1
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/MainActivity$u;->c:Landroid/content/pm/PackageManager;

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/MainActivity$u;->b:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    const/high16 v0, 0x10000000

    .line 11
    invoke-virtual {p1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 12
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/MainActivity$u;->d:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-virtual {v0, p1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    :goto_0
    return-void
.end method
