.class Lcom/e39/ak/e39ibus/app/t1/a/a$w;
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
.field final synthetic a:Lcom/e39/ak/e39ibus/app/t1/a/a;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/t1/a/a;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$w;->a:Lcom/e39/ak/e39ibus/app/t1/a/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Landroidx/preference/Preference;)Z
    .locals 7

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$w;->a:Lcom/e39/ak/e39ibus/app/t1/a/a;

    invoke-virtual {p1}, Landroidx/preference/Preference;->E()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Landroidx/preference/Preference;->r()Ljava/lang/String;

    move-result-object v2

    sget-object v5, Lcom/e39/ak/e39ibus/app/j2/a;->q0:Ljava/lang/String;

    const/16 v3, 0x96

    const/4 v4, 0x0

    const/16 v6, 0xa

    invoke-virtual/range {v0 .. v6}, Lcom/e39/ak/e39ibus/app/t1/a/a;->q2(Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;I)V

    const/4 p1, 0x1

    return p1
.end method
