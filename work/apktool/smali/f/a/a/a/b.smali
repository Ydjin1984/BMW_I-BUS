.class final Lf/a/a/a/b;
.super Landroid/content/ContextWrapper;
.source "SafeToastContext.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lf/a/a/a/b$c;,
        Lf/a/a/a/b$b;
    }
.end annotation


# instance fields
.field private a:Landroid/widget/Toast;

.field private b:Lf/a/a/a/a;


# direct methods
.method constructor <init>(Landroid/content/Context;Landroid/widget/Toast;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1}, Landroid/content/ContextWrapper;-><init>(Landroid/content/Context;)V

    .line 2
    iput-object p2, p0, Lf/a/a/a/b;->a:Landroid/widget/Toast;

    return-void
.end method

.method static synthetic a(Lf/a/a/a/b;)Lf/a/a/a/a;
    .locals 0

    .line 1
    iget-object p0, p0, Lf/a/a/a/b;->b:Lf/a/a/a/a;

    return-object p0
.end method

.method static synthetic b(Lf/a/a/a/b;)Landroid/widget/Toast;
    .locals 0

    .line 1
    iget-object p0, p0, Lf/a/a/a/b;->a:Landroid/widget/Toast;

    return-object p0
.end method


# virtual methods
.method public c(Lf/a/a/a/a;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lf/a/a/a/b;->b:Lf/a/a/a/a;

    return-void
.end method

.method public getApplicationContext()Landroid/content/Context;
    .locals 3

    .line 1
    new-instance v0, Lf/a/a/a/b$b;

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    const/4 v2, 0x0

    invoke-direct {v0, p0, v1, v2}, Lf/a/a/a/b$b;-><init>(Lf/a/a/a/b;Landroid/content/Context;Lf/a/a/a/b$a;)V

    return-object v0
.end method
