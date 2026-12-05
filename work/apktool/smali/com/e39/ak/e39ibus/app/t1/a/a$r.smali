.class Lcom/e39/ak/e39ibus/app/t1/a/a$r;
.super Ljava/lang/Object;
.source "PreferencesV7.java"

# interfaces
.implements Landroidx/preference/Preference$d;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/t1/a/a;->b2(Landroid/os/Bundle;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:I

.field final synthetic b:Lcom/e39/ak/e39ibus/app/t1/a/a;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/t1/a/a;I)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$r;->b:Lcom/e39/ak/e39ibus/app/t1/a/a;

    iput p2, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$r;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Landroidx/preference/Preference;Ljava/lang/Object;)Z
    .locals 2

    .line 1
    iget v0, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$r;->a:I

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$r;->b:Lcom/e39/ak/e39ibus/app/t1/a/a;

    invoke-virtual {v1}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {p1}, Landroidx/preference/Preference;->r()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, v1, p1, p2}, Lcom/e39/ak/e39ibus/app/t1/c;->L(ILandroid/content/Context;Ljava/lang/String;Ljava/lang/Object;)V

    const/4 p1, 0x1

    return p1
.end method
