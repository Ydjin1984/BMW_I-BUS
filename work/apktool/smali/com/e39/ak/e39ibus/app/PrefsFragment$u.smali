.class Lcom/e39/ak/e39ibus/app/PrefsFragment$u;
.super Ljava/lang/Object;
.source "PrefsFragment.java"

# interfaces
.implements Landroidx/preference/Preference$e;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/PrefsFragment;->b2(Landroid/os/Bundle;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Landroidx/preference/Preference;

.field final synthetic b:Lcom/e39/ak/e39ibus/app/PrefsFragment;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;Landroidx/preference/Preference;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$u;->b:Lcom/e39/ak/e39ibus/app/PrefsFragment;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$u;->a:Landroidx/preference/Preference;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Landroidx/preference/Preference;)Z
    .locals 6

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$u;->b:Lcom/e39/ak/e39ibus/app/PrefsFragment;

    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$u;->a:Landroidx/preference/Preference;

    invoke-virtual {p1}, Landroidx/preference/Preference;->E()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$u;->a:Landroidx/preference/Preference;

    invoke-virtual {p1}, Landroidx/preference/Preference;->r()Ljava/lang/String;

    move-result-object v2

    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$u;->b:Lcom/e39/ak/e39ibus/app/PrefsFragment;

    iget v3, p1, Lcom/e39/ak/e39ibus/app/PrefsFragment;->s0:I

    const-wide v4, 0x2d5e3cee38230125L    # 3.7110304247324132E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    const/16 v4, 0xa

    invoke-virtual/range {v0 .. v5}, Lcom/e39/ak/e39ibus/app/PrefsFragment;->t2(Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;)V

    const/4 p1, 0x1

    return p1
.end method
