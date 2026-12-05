.class Lcom/e39/ak/e39ibus/app/PrefsFragment$u1;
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
.field final synthetic a:Lcom/e39/ak/e39ibus/app/PrefsFragment;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$u1;->a:Lcom/e39/ak/e39ibus/app/PrefsFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Landroidx/preference/Preference;)Z
    .locals 6

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$u1;->a:Lcom/e39/ak/e39ibus/app/PrefsFragment;

    const p1, 0x7f12003a

    invoke-virtual {v0, p1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$u1;->a:Lcom/e39/ak/e39ibus/app/PrefsFragment;

    const v2, 0x7f120185

    invoke-virtual {p1, v2}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v2

    const-wide v3, 0x2d5e42cf38230125L    # 3.713848793897938E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    const/16 v3, 0x64

    const/4 v4, 0x0

    invoke-virtual/range {v0 .. v5}, Lcom/e39/ak/e39ibus/app/PrefsFragment;->t2(Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;)V

    const/4 p1, 0x1

    .line 2
    sput-boolean p1, Lcom/e39/ak/e39ibus/app/j2/a;->B0:Z

    return p1
.end method
