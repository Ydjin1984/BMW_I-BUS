.class Lcom/e39/ak/e39ibus/app/r1/c$o;
.super Ljava/lang/Object;
.source "FaultMemory.java"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/r1/c;->z0(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/e39/ak/e39ibus/app/r1/c;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/r1/c;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/r1/c$o;->a:Lcom/e39/ak/e39ibus/app/r1/c;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 2

    const/4 p1, 0x0

    if-eqz p2, :cond_0

    const/4 p2, 0x1

    .line 1
    sput-boolean p2, Lcom/e39/ak/e39ibus/app/r1/c;->m0:Z

    .line 2
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/r1/c$o;->a:Lcom/e39/ak/e39ibus/app/r1/c;

    iget-object v0, p2, Lcom/e39/ak/e39ibus/app/r1/c;->x0:Landroid/content/SharedPreferences;

    iget-object p2, p2, Lcom/e39/ak/e39ibus/app/r1/c;->F0:Ljava/lang/String;

    invoke-interface {v0, p2, p1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p2

    if-nez p2, :cond_1

    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/r1/c$o;->a:Lcom/e39/ak/e39ibus/app/r1/c;

    invoke-virtual {p2}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object p2

    invoke-virtual {p2}, Landroid/app/Activity;->isFinishing()Z

    move-result p2

    if-nez p2, :cond_1

    .line 3
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/r1/c$o;->a:Lcom/e39/ak/e39ibus/app/r1/c;

    invoke-virtual {p2}, Lcom/e39/ak/e39ibus/app/r1/c;->X1()V

    goto :goto_0

    .line 4
    :cond_0
    sput-boolean p1, Lcom/e39/ak/e39ibus/app/r1/c;->m0:Z

    .line 5
    :cond_1
    :goto_0
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/r1/c$o;->a:Lcom/e39/ak/e39ibus/app/r1/c;

    invoke-virtual {p2}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v0

    invoke-static {v0}, Landroidx/preference/j;->b(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    iput-object v0, p2, Lcom/e39/ak/e39ibus/app/r1/c;->x0:Landroid/content/SharedPreferences;

    .line 6
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/r1/c$o;->a:Lcom/e39/ak/e39ibus/app/r1/c;

    iget-object p2, p2, Lcom/e39/ak/e39ibus/app/r1/c;->x0:Landroid/content/SharedPreferences;

    const-string v0, "AvailableECUs"

    const-string v1, ""

    invoke-interface {p2, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_2

    .line 7
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2

    .line 8
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/r1/c$o;->a:Lcom/e39/ak/e39ibus/app/r1/c;

    const-string v0, ";"

    invoke-virtual {p2, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/e39/ak/e39ibus/app/r1/c;->a2([Ljava/lang/String;)V

    return-void

    .line 9
    :cond_2
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/r1/c$o;->a:Lcom/e39/ak/e39ibus/app/r1/c;

    new-array p1, p1, [Ljava/lang/String;

    invoke-virtual {p2, p1}, Lcom/e39/ak/e39ibus/app/r1/c;->a2([Ljava/lang/String;)V

    return-void
.end method
