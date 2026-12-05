.class Lcom/e39/ak/e39ibus/app/j2/b$z;
.super Ljava/lang/Object;
.source "Control.java"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/j2/b;->z0(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Lcom/e39/ak/e39ibus/app/j2/b;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/j2/b;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/b$z;->b:Lcom/e39/ak/e39ibus/app/j2/b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLongClick(Landroid/view/View;)Z
    .locals 4

    .line 1
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/b$z;->b:Lcom/e39/ak/e39ibus/app/j2/b;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/j2/b;->O0:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/b$z;->b:Lcom/e39/ak/e39ibus/app/j2/b;

    const v1, 0x7f1202af

    invoke-virtual {v0, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 2
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/b$z;->b:Lcom/e39/ak/e39ibus/app/j2/b;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/j2/b;->P0:Lcom/e39/ak/e39ibus/app/e1;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/j2/b$z;->b:Lcom/e39/ak/e39ibus/app/j2/b;

    const v3, 0x7f120583

    invoke-virtual {v2, v3}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/j2/b$z;->b:Lcom/e39/ak/e39ibus/app/j2/b;

    invoke-virtual {v2}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f030052

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v2

    aget-object v1, v2, v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/e39/ak/e39ibus/app/e1;->c(Ljava/lang/String;)V

    const/4 p1, 0x1

    return p1
.end method
