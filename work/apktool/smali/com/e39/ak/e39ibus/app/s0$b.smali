.class Lcom/e39/ak/e39ibus/app/s0$b;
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

.field final synthetic c:Landroid/widget/ImageView;

.field final synthetic d:Landroid/widget/ImageView;

.field final synthetic e:Lcom/e39/ak/e39ibus/app/s0;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/s0;Landroid/content/SharedPreferences;Landroid/widget/ImageView;Landroid/widget/ImageView;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/s0$b;->e:Lcom/e39/ak/e39ibus/app/s0;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/s0$b;->b:Landroid/content/SharedPreferences;

    iput-object p3, p0, Lcom/e39/ak/e39ibus/app/s0$b;->c:Landroid/widget/ImageView;

    iput-object p4, p0, Lcom/e39/ak/e39ibus/app/s0$b;->d:Landroid/widget/ImageView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 1
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/s0$b;->b:Landroid/content/SharedPreferences;

    const-string v0, "AngleEyes"

    const/4 v1, 0x0

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    if-nez p1, :cond_0

    .line 2
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/s0$b;->c:Landroid/widget/ImageView;

    const v1, 0x7f080216

    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 3
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/s0$b;->d:Landroid/widget/ImageView;

    const v1, 0x7f080217

    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 4
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/s0$b;->b:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const/4 v1, 0x1

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto :goto_0

    .line 5
    :cond_0
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/s0$b;->c:Landroid/widget/ImageView;

    const v2, 0x7f08021a

    invoke-virtual {p1, v2}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 6
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/s0$b;->d:Landroid/widget/ImageView;

    const v2, 0x7f08021b

    invoke-virtual {p1, v2}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 7
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/s0$b;->b:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    :goto_0
    return-void
.end method
