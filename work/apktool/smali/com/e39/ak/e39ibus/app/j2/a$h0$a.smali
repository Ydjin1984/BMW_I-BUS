.class Lcom/e39/ak/e39ibus/app/j2/a$h0$a;
.super Ljava/lang/Object;
.source "Bordcomputer.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/j2/a$h0;->onReceive(Landroid/content/Context;Landroid/content/Intent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Lcom/e39/ak/e39ibus/app/j2/a$h0;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/j2/a$h0;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/a$h0$a;->b:Lcom/e39/ak/e39ibus/app/j2/a$h0;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$h0$a;->b:Lcom/e39/ak/e39ibus/app/j2/a$h0;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$h0;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->a0()Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 2
    :try_start_0
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$h0$a;->b:Lcom/e39/ak/e39ibus/app/j2/a$h0;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$h0;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->a0()Landroid/view/View;

    move-result-object v0

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/k2;->a(Landroid/view/View;)V

    .line 3
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$h0$a;->b:Lcom/e39/ak/e39ibus/app/j2/a$h0;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$h0;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/j2/a;->Y3:Landroid/widget/RelativeLayout;

    .line 4
    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->a0()Landroid/view/View;

    move-result-object v0

    const v2, 0x7f090046

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    if-eqz v1, :cond_2

    .line 5
    sget-boolean v2, Lcom/e39/ak/e39ibus/app/j2/a;->Q0:Z

    if-nez v2, :cond_2

    .line 6
    sget-boolean v2, Lcom/e39/ak/e39ibus/app/j2/a;->O0:Z

    const/4 v3, 0x0

    if-eqz v2, :cond_1

    invoke-virtual {v0}, Landroid/widget/ImageView;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$h0$a;->b:Lcom/e39/ak/e39ibus/app/j2/a$h0;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$h0;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-boolean v0, v0, Lcom/e39/ak/e39ibus/app/j2/a;->i4:Z

    if-eqz v0, :cond_1

    .line 7
    :cond_0
    sput-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->m1:Z

    .line 8
    invoke-virtual {v1, v3}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 9
    invoke-virtual {v1, v3}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    goto :goto_0

    .line 10
    :cond_1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$h0$a;->b:Lcom/e39/ak/e39ibus/app/j2/a$h0;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$h0;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/j2/a;->y4:Landroid/content/SharedPreferences;

    const v4, 0x7f12022b

    invoke-virtual {v0, v4}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v0

    invoke-interface {v2, v0, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/e39/ak/e39ibus/app/o1;->m1:Z

    const/16 v0, 0x8

    .line 11
    invoke-virtual {v1, v0}, Landroid/widget/RelativeLayout;->setVisibility(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 12
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_2
    :goto_0
    return-void
.end method
