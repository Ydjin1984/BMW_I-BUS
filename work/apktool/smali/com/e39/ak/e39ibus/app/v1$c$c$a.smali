.class Lcom/e39/ak/e39ibus/app/v1$c$c$a;
.super Ljava/lang/Object;
.source "LightControl.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/v1$c$c;->onClick(Landroid/content/DialogInterface;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Landroid/widget/ArrayAdapter;

.field final synthetic c:Lcom/e39/ak/e39ibus/app/v1$c$c;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/v1$c$c;Landroid/widget/ArrayAdapter;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/v1$c$c$a;->c:Lcom/e39/ak/e39ibus/app/v1$c$c;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/v1$c$c$a;->b:Landroid/widget/ArrayAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    .line 1
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/v1$c$c$a;->b:Landroid/widget/ArrayAdapter;

    invoke-virtual {p1, p2}, Landroid/widget/ArrayAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    const/4 p1, 0x1

    if-nez p2, :cond_0

    .line 2
    sget p2, Lcom/e39/ak/e39ibus/app/v1;->H0:I

    add-int/2addr p2, p1

    sput p2, Lcom/e39/ak/e39ibus/app/o1;->I4:I

    .line 3
    sget-object p2, Lcom/e39/ak/e39ibus/app/v1;->g0:Landroid/content/SharedPreferences;

    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/v1$c$c$a;->c:Lcom/e39/ak/e39ibus/app/v1$c$c;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/v1$c$c;->b:Lcom/e39/ak/e39ibus/app/v1$c;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/v1$c;->c:Lcom/e39/ak/e39ibus/app/v1;

    const v1, 0x7f1201a6

    invoke-virtual {v0, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v0

    sget v1, Lcom/e39/ak/e39ibus/app/o1;->I4:I

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {p2, v0, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    invoke-interface {p2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 4
    sget-boolean p2, Lcom/e39/ak/e39ibus/app/v1;->h0:Z

    if-eqz p2, :cond_1

    .line 5
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/v1$c$c$a;->c:Lcom/e39/ak/e39ibus/app/v1$c$c;

    iget-object p2, p2, Lcom/e39/ak/e39ibus/app/v1$c$c;->b:Lcom/e39/ak/e39ibus/app/v1$c;

    iget-object p2, p2, Lcom/e39/ak/e39ibus/app/v1$c;->c:Lcom/e39/ak/e39ibus/app/v1;

    invoke-virtual {p2, p1}, Lcom/e39/ak/e39ibus/app/v1;->Z1(Z)V

    goto :goto_0

    .line 6
    :cond_0
    sget p2, Lcom/e39/ak/e39ibus/app/v1;->H0:I

    add-int/2addr p2, p1

    sput p2, Lcom/e39/ak/e39ibus/app/o1;->J4:I

    .line 7
    sget-object p1, Lcom/e39/ak/e39ibus/app/v1;->g0:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/v1$c$c$a;->c:Lcom/e39/ak/e39ibus/app/v1$c$c;

    iget-object p2, p2, Lcom/e39/ak/e39ibus/app/v1$c$c;->b:Lcom/e39/ak/e39ibus/app/v1$c;

    iget-object p2, p2, Lcom/e39/ak/e39ibus/app/v1$c;->c:Lcom/e39/ak/e39ibus/app/v1;

    const v0, 0x7f1201f7

    invoke-virtual {p2, v0}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object p2

    sget v0, Lcom/e39/ak/e39ibus/app/o1;->J4:I

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, p2, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 8
    sget-boolean p1, Lcom/e39/ak/e39ibus/app/v1;->h0:Z

    if-eqz p1, :cond_1

    .line 9
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/v1$c$c$a;->c:Lcom/e39/ak/e39ibus/app/v1$c$c;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/v1$c$c;->b:Lcom/e39/ak/e39ibus/app/v1$c;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/v1$c;->c:Lcom/e39/ak/e39ibus/app/v1;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Lcom/e39/ak/e39ibus/app/v1;->Z1(Z)V

    :cond_1
    :goto_0
    return-void
.end method
