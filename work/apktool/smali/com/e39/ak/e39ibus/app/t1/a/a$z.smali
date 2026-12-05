.class Lcom/e39/ak/e39ibus/app/t1/a/a$z;
.super Ljava/lang/Object;
.source "PreferencesV7.java"

# interfaces
.implements Landroidx/preference/Preference$e;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/t1/a/a;->b2(Landroid/os/Bundle;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Landroidx/preference/Preference;

.field final synthetic b:Lcom/e39/ak/e39ibus/app/t1/a/a;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/t1/a/a;Landroidx/preference/Preference;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$z;->b:Lcom/e39/ak/e39ibus/app/t1/a/a;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$z;->a:Landroidx/preference/Preference;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Landroidx/preference/Preference;)Z
    .locals 7

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$z;->b:Lcom/e39/ak/e39ibus/app/t1/a/a;

    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$z;->a:Landroidx/preference/Preference;

    invoke-virtual {p1}, Landroidx/preference/Preference;->E()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$z;->a:Landroidx/preference/Preference;

    invoke-virtual {p1}, Landroidx/preference/Preference;->r()Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0x1388

    const/16 v4, 0x3e8

    const-string v5, "ms"

    const/16 v6, 0x14

    invoke-virtual/range {v0 .. v6}, Lcom/e39/ak/e39ibus/app/t1/a/a;->q2(Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;I)V

    const/4 p1, 0x1

    return p1
.end method
