.class Lb/s/d$a;
.super Lb/s/n;
.source "Fade.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lb/s/d;->j0(Landroid/view/View;FF)Landroid/animation/Animator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Landroid/view/View;

.field final synthetic b:Lb/s/d;


# direct methods
.method constructor <init>(Lb/s/d;Landroid/view/View;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lb/s/d$a;->b:Lb/s/d;

    iput-object p2, p0, Lb/s/d$a;->a:Landroid/view/View;

    invoke-direct {p0}, Lb/s/n;-><init>()V

    return-void
.end method


# virtual methods
.method public e(Lb/s/m;)V
    .locals 2

    .line 1
    iget-object v0, p0, Lb/s/d$a;->a:Landroid/view/View;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v0, v1}, Lb/s/c0;->g(Landroid/view/View;F)V

    .line 2
    iget-object v0, p0, Lb/s/d$a;->a:Landroid/view/View;

    invoke-static {v0}, Lb/s/c0;->a(Landroid/view/View;)V

    .line 3
    invoke-virtual {p1, p0}, Lb/s/m;->P(Lb/s/m$f;)Lb/s/m;

    return-void
.end method
