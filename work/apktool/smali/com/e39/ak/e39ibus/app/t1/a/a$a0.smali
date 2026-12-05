.class Lcom/e39/ak/e39ibus/app/t1/a/a$a0;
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
.field final synthetic a:Lcom/e39/ak/e39ibus/app/t1/a/a;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/t1/a/a;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$a0;->a:Lcom/e39/ak/e39ibus/app/t1/a/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Landroidx/preference/Preference;Ljava/lang/Object;)Z
    .locals 8

    .line 1
    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v5, 0x6e

    .line 2
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$a0;->a:Lcom/e39/ak/e39ibus/app/t1/a/a;

    const p1, 0x7f12014f

    invoke-virtual {v1, p1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v2

    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$a0;->a:Lcom/e39/ak/e39ibus/app/t1/a/a;

    const p2, 0x7f1201ed

    invoke-virtual {p1, p2}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v3

    const/16 v4, 0xc8

    sget-object v6, Lcom/e39/ak/e39ibus/app/j2/a;->q0:Ljava/lang/String;

    const/16 v7, 0xa

    invoke-virtual/range {v1 .. v7}, Lcom/e39/ak/e39ibus/app/t1/a/a;->q2(Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;I)V

    goto :goto_0

    .line 3
    :cond_0
    invoke-virtual {p1}, Landroidx/preference/Preference;->r()Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$a0;->a:Lcom/e39/ak/e39ibus/app/t1/a/a;

    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v0

    invoke-static {p1, p2, v0}, Lcom/e39/ak/e39ibus/app/t1/c;->M(Ljava/lang/String;Ljava/lang/Object;Landroid/content/Context;)V

    :goto_0
    const/4 p1, 0x1

    return p1
.end method
