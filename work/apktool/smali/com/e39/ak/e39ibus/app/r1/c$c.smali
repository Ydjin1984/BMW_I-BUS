.class Lcom/e39/ak/e39ibus/app/r1/c$c;
.super Ljava/lang/Object;
.source "FaultMemory.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/r1/c;->Y1()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Landroid/content/SharedPreferences;

.field final synthetic c:Lcom/e39/ak/e39ibus/app/r1/c;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/r1/c;Landroid/content/SharedPreferences;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/r1/c$c;->c:Lcom/e39/ak/e39ibus/app/r1/c;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/r1/c$c;->b:Landroid/content/SharedPreferences;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    .line 1
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/r1/c$c;->b:Landroid/content/SharedPreferences;

    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    const-string v0, "AvailableECUs"

    const-string v1, ""

    invoke-interface {p2, v0, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    invoke-interface {p2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 2
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/r1/c$c;->c:Lcom/e39/ak/e39ibus/app/r1/c;

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/String;

    invoke-virtual {p2, v0}, Lcom/e39/ak/e39ibus/app/r1/c;->a2([Ljava/lang/String;)V

    .line 3
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    return-void
.end method
