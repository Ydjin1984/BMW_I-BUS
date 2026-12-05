.class public Lcom/bytehamster/lib/preferencesearch/t;
.super Ljava/lang/Object;
.source "SearchConfiguration.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytehamster/lib/preferencesearch/t$b;
    }
.end annotation


# instance fields
.field private a:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/bytehamster/lib/preferencesearch/t$b;",
            ">;"
        }
    .end annotation
.end field

.field private b:Z

.field private c:Z

.field private d:Z

.field private e:Z

.field private f:Landroidx/appcompat/app/e;

.field private g:I

.field private h:Lcom/bytehamster/lib/preferencesearch/y/b;

.field private i:Ljava/lang/String;

.field private j:Ljava/lang/String;

.field private k:Ljava/lang/String;


# direct methods
.method constructor <init>()V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/bytehamster/lib/preferencesearch/t;->a:Ljava/util/ArrayList;

    const/4 v0, 0x1

    .line 3
    iput-boolean v0, p0, Lcom/bytehamster/lib/preferencesearch/t;->b:Z

    const/4 v1, 0x0

    .line 4
    iput-boolean v1, p0, Lcom/bytehamster/lib/preferencesearch/t;->c:Z

    .line 5
    iput-boolean v0, p0, Lcom/bytehamster/lib/preferencesearch/t;->d:Z

    .line 6
    iput-boolean v0, p0, Lcom/bytehamster/lib/preferencesearch/t;->e:Z

    const v0, 0x1020002

    .line 7
    iput v0, p0, Lcom/bytehamster/lib/preferencesearch/t;->g:I

    const/4 v0, 0x0

    .line 8
    iput-object v0, p0, Lcom/bytehamster/lib/preferencesearch/t;->h:Lcom/bytehamster/lib/preferencesearch/y/b;

    return-void
.end method

.method static a(Landroid/os/Bundle;)Lcom/bytehamster/lib/preferencesearch/t;
    .locals 2

    .line 1
    new-instance v0, Lcom/bytehamster/lib/preferencesearch/t;

    invoke-direct {v0}, Lcom/bytehamster/lib/preferencesearch/t;-><init>()V

    const-string v1, "items"

    .line 2
    invoke-virtual {p0, v1}, Landroid/os/Bundle;->getParcelableArrayList(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v1

    iput-object v1, v0, Lcom/bytehamster/lib/preferencesearch/t;->a:Ljava/util/ArrayList;

    const-string v1, "history_enabled"

    .line 3
    invoke-virtual {p0, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v1

    iput-boolean v1, v0, Lcom/bytehamster/lib/preferencesearch/t;->b:Z

    const-string v1, "reveal_anim_setting"

    .line 4
    invoke-virtual {p0, v1}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v1

    check-cast v1, Lcom/bytehamster/lib/preferencesearch/y/b;

    iput-object v1, v0, Lcom/bytehamster/lib/preferencesearch/t;->h:Lcom/bytehamster/lib/preferencesearch/y/b;

    const-string v1, "fuzzy"

    .line 5
    invoke-virtual {p0, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v1

    iput-boolean v1, v0, Lcom/bytehamster/lib/preferencesearch/t;->d:Z

    const-string v1, "breadcrumbs_enabled"

    .line 6
    invoke-virtual {p0, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v1

    iput-boolean v1, v0, Lcom/bytehamster/lib/preferencesearch/t;->c:Z

    const-string v1, "search_bar_enabled"

    .line 7
    invoke-virtual {p0, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v1

    iput-boolean v1, v0, Lcom/bytehamster/lib/preferencesearch/t;->e:Z

    const-string v1, "text_hint"

    .line 8
    invoke-virtual {p0, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/bytehamster/lib/preferencesearch/t;->k:Ljava/lang/String;

    const-string v1, "text_clear_history"

    .line 9
    invoke-virtual {p0, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/bytehamster/lib/preferencesearch/t;->i:Ljava/lang/String;

    const-string v1, "text_no_results"

    .line 10
    invoke-virtual {p0, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    iput-object p0, v0, Lcom/bytehamster/lib/preferencesearch/t;->j:Ljava/lang/String;

    return-object v0
.end method

.method private p()Landroid/os/Bundle;
    .locals 3

    .line 1
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 2
    iget-object v1, p0, Lcom/bytehamster/lib/preferencesearch/t;->a:Ljava/util/ArrayList;

    const-string v2, "items"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putParcelableArrayList(Ljava/lang/String;Ljava/util/ArrayList;)V

    .line 3
    iget-boolean v1, p0, Lcom/bytehamster/lib/preferencesearch/t;->b:Z

    const-string v2, "history_enabled"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 4
    iget-object v1, p0, Lcom/bytehamster/lib/preferencesearch/t;->h:Lcom/bytehamster/lib/preferencesearch/y/b;

    const-string v2, "reveal_anim_setting"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 5
    iget-boolean v1, p0, Lcom/bytehamster/lib/preferencesearch/t;->d:Z

    const-string v2, "fuzzy"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 6
    iget-boolean v1, p0, Lcom/bytehamster/lib/preferencesearch/t;->c:Z

    const-string v2, "breadcrumbs_enabled"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 7
    iget-boolean v1, p0, Lcom/bytehamster/lib/preferencesearch/t;->e:Z

    const-string v2, "search_bar_enabled"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 8
    iget-object v1, p0, Lcom/bytehamster/lib/preferencesearch/t;->k:Ljava/lang/String;

    const-string v2, "text_hint"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 9
    iget-object v1, p0, Lcom/bytehamster/lib/preferencesearch/t;->i:Ljava/lang/String;

    const-string v2, "text_clear_history"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 10
    iget-object v1, p0, Lcom/bytehamster/lib/preferencesearch/t;->j:Ljava/lang/String;

    const-string v2, "text_no_results"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method


# virtual methods
.method b()Ljava/util/ArrayList;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Lcom/bytehamster/lib/preferencesearch/t$b;",
            ">;"
        }
    .end annotation

    .line 1
    iget-object v0, p0, Lcom/bytehamster/lib/preferencesearch/t;->a:Ljava/util/ArrayList;

    return-object v0
.end method

.method c()Lcom/bytehamster/lib/preferencesearch/y/b;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/bytehamster/lib/preferencesearch/t;->h:Lcom/bytehamster/lib/preferencesearch/y/b;

    return-object v0
.end method

.method public d()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/bytehamster/lib/preferencesearch/t;->k:Ljava/lang/String;

    return-object v0
.end method

.method public e()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/bytehamster/lib/preferencesearch/t;->j:Ljava/lang/String;

    return-object v0
.end method

.method public f(I)Lcom/bytehamster/lib/preferencesearch/t$b;
    .locals 2

    .line 1
    new-instance v0, Lcom/bytehamster/lib/preferencesearch/t$b;

    const/4 v1, 0x0

    invoke-direct {v0, p1, p0, v1}, Lcom/bytehamster/lib/preferencesearch/t$b;-><init>(ILcom/bytehamster/lib/preferencesearch/t;Lcom/bytehamster/lib/preferencesearch/t$a;)V

    .line 2
    iget-object p1, p0, Lcom/bytehamster/lib/preferencesearch/t;->a:Ljava/util/ArrayList;

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-object v0
.end method

.method g()Z
    .locals 1

    .line 1
    iget-boolean v0, p0, Lcom/bytehamster/lib/preferencesearch/t;->c:Z

    return v0
.end method

.method h()Z
    .locals 1

    .line 1
    iget-boolean v0, p0, Lcom/bytehamster/lib/preferencesearch/t;->d:Z

    return v0
.end method

.method i()Z
    .locals 1

    .line 1
    iget-boolean v0, p0, Lcom/bytehamster/lib/preferencesearch/t;->b:Z

    return v0
.end method

.method j()Z
    .locals 1

    .line 1
    iget-boolean v0, p0, Lcom/bytehamster/lib/preferencesearch/t;->e:Z

    return v0
.end method

.method public k(Landroidx/appcompat/app/e;)V
    .locals 1

    .line 1
    iput-object p1, p0, Lcom/bytehamster/lib/preferencesearch/t;->f:Landroidx/appcompat/app/e;

    .line 2
    instance-of p1, p1, Lcom/bytehamster/lib/preferencesearch/x;

    if-eqz p1, :cond_0

    return-void

    .line 3
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Activity must implement SearchPreferenceResultListener"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public l(Ljava/lang/String;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/bytehamster/lib/preferencesearch/t;->i:Ljava/lang/String;

    return-void
.end method

.method public m(Ljava/lang/String;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/bytehamster/lib/preferencesearch/t;->k:Ljava/lang/String;

    return-void
.end method

.method public n(Ljava/lang/String;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/bytehamster/lib/preferencesearch/t;->j:Ljava/lang/String;

    return-void
.end method

.method public o()Lcom/bytehamster/lib/preferencesearch/v;
    .locals 4

    .line 1
    iget-object v0, p0, Lcom/bytehamster/lib/preferencesearch/t;->f:Landroidx/appcompat/app/e;

    if-eqz v0, :cond_0

    .line 2
    invoke-direct {p0}, Lcom/bytehamster/lib/preferencesearch/t;->p()Landroid/os/Bundle;

    move-result-object v0

    .line 3
    new-instance v1, Lcom/bytehamster/lib/preferencesearch/v;

    invoke-direct {v1}, Lcom/bytehamster/lib/preferencesearch/v;-><init>()V

    .line 4
    invoke-virtual {v1, v0}, Landroidx/fragment/app/Fragment;->D1(Landroid/os/Bundle;)V

    .line 5
    iget-object v0, p0, Lcom/bytehamster/lib/preferencesearch/t;->f:Landroidx/appcompat/app/e;

    invoke-virtual {v0}, Landroidx/fragment/app/e;->z()Landroidx/fragment/app/n;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/fragment/app/n;->l()Landroidx/fragment/app/x;

    move-result-object v0

    iget v2, p0, Lcom/bytehamster/lib/preferencesearch/t;->g:I

    const-string v3, "SearchPreferenceFragment"

    .line 6
    invoke-virtual {v0, v2, v1, v3}, Landroidx/fragment/app/x;->b(ILandroidx/fragment/app/Fragment;Ljava/lang/String;)Landroidx/fragment/app/x;

    move-result-object v0

    .line 7
    invoke-virtual {v0, v3}, Landroidx/fragment/app/x;->g(Ljava/lang/String;)Landroidx/fragment/app/x;

    move-result-object v0

    .line 8
    invoke-virtual {v0}, Landroidx/fragment/app/x;->i()I

    return-object v1

    .line 9
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "setActivity() not called"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
