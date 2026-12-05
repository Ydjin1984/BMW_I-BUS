.class Lc/b/a/b/n/a$a;
.super Ljava/lang/Object;
.source "BadgeDrawable.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lc/b/a/b/n/a;->w(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Landroid/view/View;

.field final synthetic c:Landroid/widget/FrameLayout;

.field final synthetic d:Lc/b/a/b/n/a;


# direct methods
.method constructor <init>(Lc/b/a/b/n/a;Landroid/view/View;Landroid/widget/FrameLayout;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lc/b/a/b/n/a$a;->d:Lc/b/a/b/n/a;

    iput-object p2, p0, Lc/b/a/b/n/a$a;->b:Landroid/view/View;

    iput-object p3, p0, Lc/b/a/b/n/a$a;->c:Landroid/widget/FrameLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 1
    iget-object v0, p0, Lc/b/a/b/n/a$a;->d:Lc/b/a/b/n/a;

    iget-object v1, p0, Lc/b/a/b/n/a$a;->b:Landroid/view/View;

    iget-object v2, p0, Lc/b/a/b/n/a$a;->c:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v1, v2}, Lc/b/a/b/n/a;->y(Landroid/view/View;Landroid/widget/FrameLayout;)V

    return-void
.end method
