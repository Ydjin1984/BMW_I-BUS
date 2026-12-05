.class Lcom/e39/ak/e39ibus/app/z1$k;
.super Ljava/lang/Object;
.source "MFLPreference.java"

# interfaces
.implements Landroidx/preference/Preference$e;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/z1;->b2(Landroid/os/Bundle;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Landroid/content/SharedPreferences;

.field final synthetic b:Lcom/e39/ak/e39ibus/app/z1;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/z1;Landroid/content/SharedPreferences;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/z1$k;->b:Lcom/e39/ak/e39ibus/app/z1;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/z1$k;->a:Landroid/content/SharedPreferences;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Landroidx/preference/Preference;)Z
    .locals 4

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/z1$k;->b:Lcom/e39/ak/e39ibus/app/z1;

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/z1$k;->a:Landroid/content/SharedPreferences;

    invoke-virtual {p1}, Landroidx/preference/Preference;->r()Ljava/lang/String;

    move-result-object v2

    const-string v3, "256"

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Landroidx/preference/Preference;->r()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Lcom/e39/ak/e39ibus/app/z1;->p2(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x1

    return p1
.end method
