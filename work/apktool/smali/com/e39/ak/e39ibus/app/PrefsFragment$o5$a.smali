.class Lcom/e39/ak/e39ibus/app/PrefsFragment$o5$a;
.super Ljava/lang/Object;
.source "PrefsFragment.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/PrefsFragment$o5;->a(Landroidx/preference/Preference;Ljava/lang/Object;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Lcom/e39/ak/e39ibus/app/PrefsFragment$o5;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/PrefsFragment$o5;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$o5$a;->b:Lcom/e39/ak/e39ibus/app/PrefsFragment$o5;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 3

    .line 1
    sget p1, Lcom/e39/ak/e39ibus/app/o1;->T0:I

    const p2, 0x7f1201d8

    const v0, 0x7f120219

    const/4 v1, 0x5

    if-ne p1, v1, :cond_0

    .line 2
    sget-object p1, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$o5$a;->b:Lcom/e39/ak/e39ibus/app/PrefsFragment$o5;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/PrefsFragment$o5;->a:Lcom/e39/ak/e39ibus/app/PrefsFragment;

    invoke-virtual {v1, v0}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v0

    const-wide v1, 0x2d5e441438230125L    # 3.714457411824048E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 3
    sget-object p1, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$o5$a;->b:Lcom/e39/ak/e39ibus/app/PrefsFragment$o5;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/PrefsFragment$o5;->a:Lcom/e39/ak/e39ibus/app/PrefsFragment;

    invoke-virtual {v0, p2}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object p2

    const-wide v0, 0x2d5e440f38230125L    # 3.7144480484713385E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, p2, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto :goto_0

    .line 4
    :cond_0
    sget-object p1, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$o5$a;->b:Lcom/e39/ak/e39ibus/app/PrefsFragment$o5;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/PrefsFragment$o5;->a:Lcom/e39/ak/e39ibus/app/PrefsFragment;

    invoke-virtual {v1, v0}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v0

    const-wide v1, 0x2d5e440538230125L    # 3.7144293217659198E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 5
    sget-object p1, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$o5$a;->b:Lcom/e39/ak/e39ibus/app/PrefsFragment$o5;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/PrefsFragment$o5;->a:Lcom/e39/ak/e39ibus/app/PrefsFragment;

    invoke-virtual {v0, p2}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object p2

    const-wide v0, 0x2d5e44fc38230125L    # 3.7148918713897634E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, p2, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 6
    :goto_0
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$o5$a;->b:Lcom/e39/ak/e39ibus/app/PrefsFragment$o5;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/PrefsFragment$o5;->a:Lcom/e39/ak/e39ibus/app/PrefsFragment;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/PrefsFragment;->u0:Lcom/e39/ak/e39ibus/app/e1;

    const-wide v0, 0x2d5e44f538230125L    # 3.7148787626959702E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/e39/ak/e39ibus/app/e1;->c(Ljava/lang/String;)V

    return-void
.end method
