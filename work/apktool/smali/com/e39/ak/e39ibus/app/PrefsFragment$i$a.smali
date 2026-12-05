.class Lcom/e39/ak/e39ibus/app/PrefsFragment$i$a;
.super Ljava/lang/Object;
.source "PrefsFragment.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/PrefsFragment$i;->a(Landroidx/preference/Preference;Ljava/lang/Object;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Lcom/e39/ak/e39ibus/app/PrefsFragment$i;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/PrefsFragment$i;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$i$a;->b:Lcom/e39/ak/e39ibus/app/PrefsFragment$i;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    const/4 v0, 0x0

    .line 1
    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/t1/c;->I(I)V

    .line 2
    sget-object v0, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$i$a;->b:Lcom/e39/ak/e39ibus/app/PrefsFragment$i;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/PrefsFragment$i;->a:Lcom/e39/ak/e39ibus/app/PrefsFragment;

    const v2, 0x7f120211

    invoke-virtual {v1, v2}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    const-wide v2, 0x2d5e3da938230125L    # 3.711380614123744E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method
