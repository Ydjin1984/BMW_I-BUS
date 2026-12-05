.class Lcom/e39/ak/e39ibus/app/PrefsFragment$c3;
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
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$c3;->a:Lcom/e39/ak/e39ibus/app/PrefsFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Landroidx/preference/Preference;Ljava/lang/Object;)Z
    .locals 7

    .line 1
    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    sput-object p1, Lcom/e39/ak/e39ibus/app/j2/a;->M0:Ljava/lang/String;

    .line 2
    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result p2

    const/4 v0, 0x4

    const/4 v1, 0x3

    const/4 v2, 0x2

    const/4 v3, 0x0

    const/4 v4, 0x1

    sparse-switch p2, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-wide v5, 0x2d5e409338230125L    # 3.7127776263479844E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x2

    goto :goto_1

    :sswitch_1
    const-wide v5, 0x2d5e408338230125L    # 3.7127476636193143E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x4

    goto :goto_1

    :sswitch_2
    const-wide v5, 0x2d5e40a238230125L    # 3.7128057164061125E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    goto :goto_1

    :sswitch_3
    const-wide v5, 0x2d5e409538230125L    # 3.712781371689068E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_1

    :sswitch_4
    const-wide v5, 0x2d5e408b38230125L    # 3.7127626449836493E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x3

    goto :goto_1

    :cond_0
    :goto_0
    const/4 p1, -0x1

    :goto_1
    if-eqz p1, :cond_6

    if-eq p1, v4, :cond_5

    if-eq p1, v2, :cond_4

    if-eq p1, v1, :cond_2

    if-eq p1, v0, :cond_1

    goto :goto_2

    .line 3
    :cond_1
    sput-boolean v4, Lcom/e39/ak/e39ibus/app/o1;->O4:Z

    .line 4
    sget p1, Lcom/e39/ak/e39ibus/app/o1;->d1:I

    invoke-static {p1}, Lcom/e39/ak/e39ibus/app/o1;->B(I)V

    goto :goto_2

    .line 5
    :cond_2
    sput-boolean v4, Lcom/e39/ak/e39ibus/app/o1;->O4:Z

    .line 6
    sget p1, Lcom/e39/ak/e39ibus/app/o1;->c1:I

    const/16 p2, -0x1f4

    if-ne p1, p2, :cond_3

    .line 7
    invoke-static {v3}, Lcom/e39/ak/e39ibus/app/o1;->n(I)V

    goto :goto_2

    .line 8
    :cond_3
    invoke-static {p1}, Lcom/e39/ak/e39ibus/app/o1;->n(I)V

    goto :goto_2

    .line 9
    :cond_4
    sput-boolean v4, Lcom/e39/ak/e39ibus/app/o1;->O4:Z

    .line 10
    sget p1, Lcom/e39/ak/e39ibus/app/o1;->b1:I

    invoke-static {p1}, Lcom/e39/ak/e39ibus/app/o1;->d(I)V

    goto :goto_2

    .line 11
    :cond_5
    sput-boolean v4, Lcom/e39/ak/e39ibus/app/o1;->O4:Z

    .line 12
    sget p1, Lcom/e39/ak/e39ibus/app/o1;->K4:I

    invoke-static {p1}, Lcom/e39/ak/e39ibus/app/o1;->v(I)V

    goto :goto_2

    .line 13
    :cond_6
    sput-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->O4:Z

    .line 14
    :goto_2
    sget-object p1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v0, 0x2d5e477b38230125L    # 3.7160885078660227E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v0, Lcom/e39/ak/e39ibus/app/j2/a;->M0:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    return v4

    :sswitch_data_0
    .sparse-switch
        -0x56d7475a -> :sswitch_4
        0x6890047 -> :sswitch_3
        0x10263a7c -> :sswitch_2
        0x25b15b5e -> :sswitch_1
        0x38c199fe -> :sswitch_0
    .end sparse-switch
.end method
