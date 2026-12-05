.class Lcom/e39/ak/e39ibus/app/j2/b$h;
.super Ljava/lang/Object;
.source "Control.java"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/j2/b;->z0(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/e39/ak/e39ibus/app/j2/b;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/j2/b;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/b$h;->a:Lcom/e39/ak/e39ibus/app/j2/b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 2

    .line 1
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/b$h;->a:Lcom/e39/ak/e39ibus/app/j2/b;

    iget-boolean v0, p1, Lcom/e39/ak/e39ibus/app/j2/b;->n1:Z

    if-eqz v0, :cond_2

    sget-boolean v0, Lcom/e39/ak/e39ibus/app/j2/b;->d0:Z

    if-nez v0, :cond_2

    .line 2
    sget-boolean v0, Lcom/e39/ak/e39ibus/app/j2/a;->D0:Z

    if-nez v0, :cond_1

    const/4 p1, 0x1

    if-eqz p2, :cond_0

    .line 3
    invoke-static {}, Lcom/e39/ak/e39ibus/app/o1;->y1()[I

    move-result-object v0

    invoke-static {v0, p1}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    goto :goto_0

    .line 4
    :cond_0
    invoke-static {}, Lcom/e39/ak/e39ibus/app/o1;->x1()[I

    move-result-object v0

    invoke-static {v0, p1}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    .line 5
    :goto_0
    sput-boolean p2, Lcom/e39/ak/e39ibus/app/j2/b;->H0:Z

    .line 6
    sget-object p1, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "SwitchTimer2"

    invoke-interface {p1, v0, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto :goto_1

    .line 7
    :cond_1
    invoke-virtual {p1}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object p1

    invoke-virtual {p1}, Landroidx/fragment/app/e;->z()Landroidx/fragment/app/n;

    move-result-object p1

    .line 8
    invoke-virtual {p1}, Landroidx/fragment/app/n;->l()Landroidx/fragment/app/x;

    move-result-object p1

    const v0, 0x7f090178

    .line 9
    new-instance v1, Lcom/e39/ak/e39ibus/app/a2;

    invoke-direct {v1}, Lcom/e39/ak/e39ibus/app/a2;-><init>()V

    invoke-virtual {p1, v0, v1}, Landroidx/fragment/app/x;->q(ILandroidx/fragment/app/Fragment;)Landroidx/fragment/app/x;

    move-result-object p1

    invoke-virtual {p1}, Landroidx/fragment/app/x;->i()I

    if-eqz p2, :cond_2

    .line 10
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/b$h;->a:Lcom/e39/ak/e39ibus/app/j2/b;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/j2/b;->c1:Landroid/widget/CompoundButton;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/widget/CompoundButton;->setChecked(Z)V

    :cond_2
    :goto_1
    return-void
.end method
