.class Lcom/e39/ak/e39ibus/app/PrefsFragment$g3;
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
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$g3;->a:Lcom/e39/ak/e39ibus/app/PrefsFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Landroidx/preference/Preference;Ljava/lang/Object;)Z
    .locals 6

    .line 1
    check-cast p1, Landroidx/preference/MultiSelectListPreference;

    .line 2
    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    .line 3
    sput-object v0, Lcom/e39/ak/e39ibus/app/o1;->c3:Ljava/lang/String;

    const-wide v1, 0x2d5e472a38230125L    # 3.7159368215521307E-90

    .line 4
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_0

    .line 5
    sput-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->d3:Z

    goto :goto_0

    .line 6
    :cond_0
    sput-boolean v2, Lcom/e39/ak/e39ibus/app/o1;->d3:Z

    :goto_0
    const-wide v4, 0x2d5e471c38230125L    # 3.7159106041645444E-90

    .line 7
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 8
    sput-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->i3:Z

    goto :goto_1

    .line 9
    :cond_1
    sput-boolean v2, Lcom/e39/ak/e39ibus/app/o1;->i3:Z

    :goto_1
    const-wide v4, 0x2d5e471738230125L    # 3.715901240811835E-90

    .line 10
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 11
    sput-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->e3:Z

    goto :goto_2

    .line 12
    :cond_2
    sput-boolean v2, Lcom/e39/ak/e39ibus/app/o1;->e3:Z

    :goto_2
    const-wide v4, 0x2d5e471338230125L    # 3.7158937501296675E-90

    .line 13
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 14
    sput-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->j3:Z

    goto :goto_3

    .line 15
    :cond_3
    sput-boolean v2, Lcom/e39/ak/e39ibus/app/o1;->j3:Z

    .line 16
    :goto_3
    sget-boolean v0, Lcom/e39/ak/e39ibus/app/o1;->d3:Z

    if-nez v0, :cond_5

    sget-boolean v0, Lcom/e39/ak/e39ibus/app/o1;->i3:Z

    if-nez v0, :cond_5

    sget-boolean v0, Lcom/e39/ak/e39ibus/app/o1;->e3:Z

    if-nez v0, :cond_5

    sget-boolean v0, Lcom/e39/ak/e39ibus/app/o1;->j3:Z

    if-eqz v0, :cond_4

    goto :goto_4

    .line 17
    :cond_4
    invoke-static {}, Lcom/e39/ak/e39ibus/app/o1;->e()V

    goto :goto_5

    .line 18
    :cond_5
    :goto_4
    sget-boolean v0, Lcom/e39/ak/e39ibus/app/o1$n;->d:Z

    if-nez v0, :cond_6

    .line 19
    invoke-static {}, Lcom/e39/ak/e39ibus/app/o1;->f()V

    .line 20
    :cond_6
    :goto_5
    move-object v0, p2

    check-cast v0, Ljava/util/Set;

    invoke-virtual {p1, v0}, Landroidx/preference/MultiSelectListPreference;->Z0(Ljava/util/Set;)V

    .line 21
    sget-object p1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    return v3
.end method
