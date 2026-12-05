.class Lcom/e39/ak/e39ibus/app/s0$d;
.super Ljava/lang/Object;
.source "ActiveLights.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/s0;->a(Landroid/app/Activity;Landroid/view/View;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Landroid/content/SharedPreferences;

.field final synthetic c:Landroid/app/Activity;

.field final synthetic d:Lcom/e39/ak/e39ibus/app/s0;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/s0;Landroid/content/SharedPreferences;Landroid/app/Activity;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/s0$d;->d:Lcom/e39/ak/e39ibus/app/s0;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/s0$d;->b:Landroid/content/SharedPreferences;

    iput-object p3, p0, Lcom/e39/ak/e39ibus/app/s0$d;->c:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 1
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/s0$d;->b:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/s0$d;->b:Landroid/content/SharedPreferences;

    const-string v1, "InnerParkLights"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    xor-int/2addr v0, v2

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 2
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/s0$d;->b:Landroid/content/SharedPreferences;

    invoke-interface {p1, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    .line 3
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/s0$d;->c:Landroid/app/Activity;

    const-string v1, "Innere Standlichter hinten deaktiviert!"

    invoke-static {p1, v1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    goto :goto_0

    .line 4
    :cond_0
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/s0$d;->c:Landroid/app/Activity;

    const-string v1, "Innere Standlichter hinten aktiviert!"

    invoke-static {p1, v1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :goto_0
    return-void
.end method
