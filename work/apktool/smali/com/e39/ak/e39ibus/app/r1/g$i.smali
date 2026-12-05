.class Lcom/e39/ak/e39ibus/app/r1/g$i;
.super Ljava/lang/Object;
.source "VehicleInfoFragment.java"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/r1/g;->z0(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Lcom/e39/ak/e39ibus/app/r1/g;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/r1/g;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/r1/g$i;->b:Lcom/e39/ak/e39ibus/app/r1/g;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLongClick(Landroid/view/View;)Z
    .locals 3

    .line 1
    sget p1, Lcom/e39/ak/e39ibus/app/o1;->h0:F

    sput p1, Lcom/e39/ak/e39ibus/app/o1;->g0:F

    .line 2
    sget p1, Lcom/e39/ak/e39ibus/app/o1;->h0:F

    const v0, 0x3ecccccd    # 0.4f

    add-float/2addr p1, v0

    sput p1, Lcom/e39/ak/e39ibus/app/o1;->f0:F

    .line 3
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/r1/g$i;->b:Lcom/e39/ak/e39ibus/app/r1/g;

    invoke-virtual {p1}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object p1

    invoke-static {p1}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    .line 4
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    sget v1, Lcom/e39/ak/e39ibus/app/o1;->g0:F

    const-string v2, "OilLevelMax"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 5
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    sget v0, Lcom/e39/ak/e39ibus/app/o1;->f0:F

    const-string v1, "OilLevelMin"

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    const/16 p1, 0x64

    .line 6
    sput p1, Lcom/e39/ak/e39ibus/app/o1;->e0:I

    .line 7
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/r1/g$i;->b:Lcom/e39/ak/e39ibus/app/r1/g;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/r1/g;->d0:Landroid/widget/ProgressBar;

    invoke-virtual {v0, p1}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 8
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/r1/g$i;->b:Lcom/e39/ak/e39ibus/app/r1/g;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/r1/g;->s0:Lcom/e39/ak/e39ibus/app/e1;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/r1/g$i;->b:Lcom/e39/ak/e39ibus/app/r1/g;

    const v2, 0x7f120342

    invoke-virtual {v1, v2}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " max "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/r1/g$i;->b:Lcom/e39/ak/e39ibus/app/r1/g;

    const v2, 0x7f120543

    invoke-virtual {v1, v2}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/e39/ak/e39ibus/app/e1;->c(Ljava/lang/String;)V

    const/4 p1, 0x1

    return p1
.end method
