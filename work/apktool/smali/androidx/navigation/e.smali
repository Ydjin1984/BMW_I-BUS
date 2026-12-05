.class public final Landroidx/navigation/e;
.super Ljava/lang/Object;
.source "NavBackStackEntry.java"

# interfaces
.implements Landroidx/lifecycle/k;
.implements Landroidx/lifecycle/x;
.implements Landroidx/savedstate/c;


# instance fields
.field private final b:Landroid/content/Context;

.field private final c:Landroidx/navigation/j;

.field private d:Landroid/os/Bundle;

.field private final e:Landroidx/lifecycle/l;

.field private final f:Landroidx/savedstate/b;

.field final g:Ljava/util/UUID;

.field private h:Landroidx/lifecycle/g$c;

.field private i:Landroidx/lifecycle/g$c;

.field private j:Landroidx/navigation/g;


# direct methods
.method constructor <init>(Landroid/content/Context;Landroidx/navigation/j;Landroid/os/Bundle;Landroidx/lifecycle/k;Landroidx/navigation/g;)V
    .locals 8

    .line 1
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v6

    const/4 v7, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    .line 2
    invoke-direct/range {v0 .. v7}, Landroidx/navigation/e;-><init>(Landroid/content/Context;Landroidx/navigation/j;Landroid/os/Bundle;Landroidx/lifecycle/k;Landroidx/navigation/g;Ljava/util/UUID;Landroid/os/Bundle;)V

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Landroidx/navigation/j;Landroid/os/Bundle;Landroidx/lifecycle/k;Landroidx/navigation/g;Ljava/util/UUID;Landroid/os/Bundle;)V
    .locals 2

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    new-instance v0, Landroidx/lifecycle/l;

    invoke-direct {v0, p0}, Landroidx/lifecycle/l;-><init>(Landroidx/lifecycle/k;)V

    iput-object v0, p0, Landroidx/navigation/e;->e:Landroidx/lifecycle/l;

    .line 5
    invoke-static {p0}, Landroidx/savedstate/b;->a(Landroidx/savedstate/c;)Landroidx/savedstate/b;

    move-result-object v0

    iput-object v0, p0, Landroidx/navigation/e;->f:Landroidx/savedstate/b;

    .line 6
    sget-object v1, Landroidx/lifecycle/g$c;->d:Landroidx/lifecycle/g$c;

    iput-object v1, p0, Landroidx/navigation/e;->h:Landroidx/lifecycle/g$c;

    .line 7
    sget-object v1, Landroidx/lifecycle/g$c;->f:Landroidx/lifecycle/g$c;

    iput-object v1, p0, Landroidx/navigation/e;->i:Landroidx/lifecycle/g$c;

    .line 8
    iput-object p1, p0, Landroidx/navigation/e;->b:Landroid/content/Context;

    .line 9
    iput-object p6, p0, Landroidx/navigation/e;->g:Ljava/util/UUID;

    .line 10
    iput-object p2, p0, Landroidx/navigation/e;->c:Landroidx/navigation/j;

    .line 11
    iput-object p3, p0, Landroidx/navigation/e;->d:Landroid/os/Bundle;

    .line 12
    iput-object p5, p0, Landroidx/navigation/e;->j:Landroidx/navigation/g;

    .line 13
    invoke-virtual {v0, p7}, Landroidx/savedstate/b;->c(Landroid/os/Bundle;)V

    if-eqz p4, :cond_0

    .line 14
    invoke-interface {p4}, Landroidx/lifecycle/k;->a()Landroidx/lifecycle/g;

    move-result-object p1

    invoke-virtual {p1}, Landroidx/lifecycle/g;->b()Landroidx/lifecycle/g$c;

    move-result-object p1

    iput-object p1, p0, Landroidx/navigation/e;->h:Landroidx/lifecycle/g$c;

    :cond_0
    return-void
.end method

.method private static g(Landroidx/lifecycle/g$b;)Landroidx/lifecycle/g$c;
    .locals 3

    .line 1
    sget-object v0, Landroidx/navigation/e$a;->a:[I

    invoke-virtual {p0}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_0

    .line 2
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unexpected event value "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 3
    :pswitch_0
    sget-object p0, Landroidx/lifecycle/g$c;->b:Landroidx/lifecycle/g$c;

    return-object p0

    .line 4
    :pswitch_1
    sget-object p0, Landroidx/lifecycle/g$c;->f:Landroidx/lifecycle/g$c;

    return-object p0

    .line 5
    :pswitch_2
    sget-object p0, Landroidx/lifecycle/g$c;->e:Landroidx/lifecycle/g$c;

    return-object p0

    .line 6
    :pswitch_3
    sget-object p0, Landroidx/lifecycle/g$c;->d:Landroidx/lifecycle/g$c;

    return-object p0

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_3
        :pswitch_3
        :pswitch_2
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method


# virtual methods
.method public a()Landroidx/lifecycle/g;
    .locals 1

    .line 1
    iget-object v0, p0, Landroidx/navigation/e;->e:Landroidx/lifecycle/l;

    return-object v0
.end method

.method public b()Landroid/os/Bundle;
    .locals 1

    .line 1
    iget-object v0, p0, Landroidx/navigation/e;->d:Landroid/os/Bundle;

    return-object v0
.end method

.method public d()Landroidx/savedstate/SavedStateRegistry;
    .locals 1

    .line 1
    iget-object v0, p0, Landroidx/navigation/e;->f:Landroidx/savedstate/b;

    invoke-virtual {v0}, Landroidx/savedstate/b;->b()Landroidx/savedstate/SavedStateRegistry;

    move-result-object v0

    return-object v0
.end method

.method public e()Landroidx/navigation/j;
    .locals 1

    .line 1
    iget-object v0, p0, Landroidx/navigation/e;->c:Landroidx/navigation/j;

    return-object v0
.end method

.method f()Landroidx/lifecycle/g$c;
    .locals 1

    .line 1
    iget-object v0, p0, Landroidx/navigation/e;->i:Landroidx/lifecycle/g$c;

    return-object v0
.end method

.method h(Landroidx/lifecycle/g$b;)V
    .locals 0

    .line 1
    invoke-static {p1}, Landroidx/navigation/e;->g(Landroidx/lifecycle/g$b;)Landroidx/lifecycle/g$c;

    move-result-object p1

    iput-object p1, p0, Landroidx/navigation/e;->h:Landroidx/lifecycle/g$c;

    .line 2
    invoke-virtual {p0}, Landroidx/navigation/e;->l()V

    return-void
.end method

.method i(Landroid/os/Bundle;)V
    .locals 0

    .line 1
    iput-object p1, p0, Landroidx/navigation/e;->d:Landroid/os/Bundle;

    return-void
.end method

.method j(Landroid/os/Bundle;)V
    .locals 1

    .line 1
    iget-object v0, p0, Landroidx/navigation/e;->f:Landroidx/savedstate/b;

    invoke-virtual {v0, p1}, Landroidx/savedstate/b;->d(Landroid/os/Bundle;)V

    return-void
.end method

.method k(Landroidx/lifecycle/g$c;)V
    .locals 0

    .line 1
    iput-object p1, p0, Landroidx/navigation/e;->i:Landroidx/lifecycle/g$c;

    .line 2
    invoke-virtual {p0}, Landroidx/navigation/e;->l()V

    return-void
.end method

.method l()V
    .locals 2

    .line 1
    iget-object v0, p0, Landroidx/navigation/e;->h:Landroidx/lifecycle/g$c;

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    iget-object v1, p0, Landroidx/navigation/e;->i:Landroidx/lifecycle/g$c;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 2
    iget-object v0, p0, Landroidx/navigation/e;->e:Landroidx/lifecycle/l;

    iget-object v1, p0, Landroidx/navigation/e;->h:Landroidx/lifecycle/g$c;

    invoke-virtual {v0, v1}, Landroidx/lifecycle/l;->o(Landroidx/lifecycle/g$c;)V

    goto :goto_0

    .line 3
    :cond_0
    iget-object v0, p0, Landroidx/navigation/e;->e:Landroidx/lifecycle/l;

    iget-object v1, p0, Landroidx/navigation/e;->i:Landroidx/lifecycle/g$c;

    invoke-virtual {v0, v1}, Landroidx/lifecycle/l;->o(Landroidx/lifecycle/g$c;)V

    :goto_0
    return-void
.end method

.method public m()Landroidx/lifecycle/w;
    .locals 2

    .line 1
    iget-object v0, p0, Landroidx/navigation/e;->j:Landroidx/navigation/g;

    if-eqz v0, :cond_0

    .line 2
    iget-object v1, p0, Landroidx/navigation/e;->g:Ljava/util/UUID;

    invoke-virtual {v0, v1}, Landroidx/navigation/g;->g(Ljava/util/UUID;)Landroidx/lifecycle/w;

    move-result-object v0

    return-object v0

    .line 3
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "You must call setViewModelStore() on your NavHostController before accessing the ViewModelStore of a navigation graph."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
