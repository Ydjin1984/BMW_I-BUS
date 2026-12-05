.class Lcom/e39/ak/e39ibus/app/r1/a$b;
.super Ljava/lang/Object;
.source "CheckControlFragment.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/r1/a;->z0(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Lcom/e39/ak/e39ibus/app/r1/a;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/r1/a;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/r1/a$b;->b:Lcom/e39/ak/e39ibus/app/r1/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 1
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/r1/a$b;->b:Lcom/e39/ak/e39ibus/app/r1/a;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/r1/a;->c0:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->clear()V

    .line 2
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/r1/a$b;->b:Lcom/e39/ak/e39ibus/app/r1/a;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/r1/a;->g0:Landroid/widget/TextView;

    const-wide v0, 0x2d5ed33638230125L    # 3.7830758058195005E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 3
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/r1/a$b;->b:Lcom/e39/ak/e39ibus/app/r1/a;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/r1/a;->e0:Landroid/widget/TextView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 4
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/r1/a$b;->b:Lcom/e39/ak/e39ibus/app/r1/a;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/r1/a;->f0:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 5
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/r1/a$b;->b:Lcom/e39/ak/e39ibus/app/r1/a;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/r1/a;->h0:Landroid/widget/ImageView;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 6
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/r1/a$b;->b:Lcom/e39/ak/e39ibus/app/r1/a;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/r1/a;->j0:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-wide v0, 0x2d5ed33138230125L    # 3.783066442466791E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    const-wide v1, 0x2d5ed31c38230125L    # 3.7830271163854117E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method
