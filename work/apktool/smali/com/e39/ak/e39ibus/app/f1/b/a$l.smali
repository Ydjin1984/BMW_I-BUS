.class Lcom/e39/ak/e39ibus/app/f1/b/a$l;
.super Ljava/lang/Object;
.source "Equalizer.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/f1/b/a;->X1()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Lcom/e39/ak/e39ibus/app/f1/b/a;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/f1/b/a;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/f1/b/a$l;->b:Lcom/e39/ak/e39ibus/app/f1/b/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 3

    const-string v0, "DSP Source"

    const/4 v1, 0x0

    if-eqz p2, :cond_1

    const/4 v2, 0x1

    if-eq p2, v2, :cond_0

    goto :goto_0

    .line 1
    :cond_0
    sget-object p2, Lcom/e39/ak/e39ibus/app/f1/a;->e:[I

    invoke-static {p2}, Lcom/e39/ak/e39ibus/app/o1;->l0([I)[I

    move-result-object p2

    invoke-static {p2, v1}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    .line 2
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/f1/b/a$l;->b:Lcom/e39/ak/e39ibus/app/f1/b/a;

    iget-object v1, p2, Lcom/e39/ak/e39ibus/app/f1/b/a;->H0:Lcom/e39/ak/e39ibus/app/e1;

    const v2, 0x7f1200ce

    invoke-virtual {p2, v2}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, p2}, Lcom/e39/ak/e39ibus/app/e1;->c(Ljava/lang/String;)V

    .line 3
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/f1/b/a$l;->b:Lcom/e39/ak/e39ibus/app/f1/b/a;

    iget-object p2, p2, Lcom/e39/ak/e39ibus/app/f1/b/a;->g0:Landroid/content/SharedPreferences;

    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    const-string v1, "CD"

    invoke-interface {p2, v0, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    invoke-interface {p2}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto :goto_0

    .line 4
    :cond_1
    sget-object p2, Lcom/e39/ak/e39ibus/app/f1/a;->d:[I

    invoke-static {p2}, Lcom/e39/ak/e39ibus/app/o1;->l0([I)[I

    move-result-object p2

    invoke-static {p2, v1}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    .line 5
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/f1/b/a$l;->b:Lcom/e39/ak/e39ibus/app/f1/b/a;

    iget-object v1, p2, Lcom/e39/ak/e39ibus/app/f1/b/a;->H0:Lcom/e39/ak/e39ibus/app/e1;

    const v2, 0x7f1200cf

    invoke-virtual {p2, v2}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, p2}, Lcom/e39/ak/e39ibus/app/e1;->c(Ljava/lang/String;)V

    .line 6
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/f1/b/a$l;->b:Lcom/e39/ak/e39ibus/app/f1/b/a;

    iget-object p2, p2, Lcom/e39/ak/e39ibus/app/f1/b/a;->g0:Landroid/content/SharedPreferences;

    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    const-string v1, "Tuner"

    invoke-interface {p2, v0, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    invoke-interface {p2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 7
    :goto_0
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    return-void
.end method
