.class Lcom/e39/ak/e39ibus/app/PrefsFragment$y4;
.super Ljava/lang/Object;
.source "PrefsFragment.java"

# interfaces
.implements Landroidx/preference/Preference$d;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/PrefsFragment;->b2(Landroid/os/Bundle;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/e39/ak/e39ibus/app/PrefsFragment;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$y4;->a:Lcom/e39/ak/e39ibus/app/PrefsFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Landroidx/preference/Preference;Ljava/lang/Object;)Z
    .locals 6

    .line 1
    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x6e

    .line 2
    sget-object v0, Lcom/e39/ak/e39ibus/app/j2/a;->r0:Ljava/lang/String;

    const-wide v1, 0x2d5e45b638230125L    # 3.7152401881105525E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 p1, 0x46

    const/16 v4, 0x46

    goto :goto_0

    :cond_0
    const/16 v4, 0x6e

    .line 3
    :goto_0
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$y4;->a:Lcom/e39/ak/e39ibus/app/PrefsFragment;

    const p1, 0x7f12014f

    invoke-virtual {v0, p1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$y4;->a:Lcom/e39/ak/e39ibus/app/PrefsFragment;

    const v2, 0x7f1201ed

    invoke-virtual {p1, v2}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0xc8

    sget-object v5, Lcom/e39/ak/e39ibus/app/j2/a;->q0:Ljava/lang/String;

    invoke-virtual/range {v0 .. v5}, Lcom/e39/ak/e39ibus/app/PrefsFragment;->t2(Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;)V

    .line 4
    :cond_1
    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result p1

    sput-boolean p1, Lcom/e39/ak/e39ibus/app/o1;->f3:Z

    const/4 p1, 0x1

    return p1
.end method
