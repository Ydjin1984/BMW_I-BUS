.class Landroidx/appcompat/app/h$c;
.super Ljava/lang/Object;
.source "AppCompatDelegateImpl.java"

# interfaces
.implements Lb/g/l/v;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Landroidx/appcompat/app/h;->S()Landroid/view/ViewGroup;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Landroidx/appcompat/app/h;


# direct methods
.method constructor <init>(Landroidx/appcompat/app/h;)V
    .locals 0

    .line 1
    iput-object p1, p0, Landroidx/appcompat/app/h$c;->a:Landroidx/appcompat/app/h;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Landroid/view/View;Lb/g/l/j0;)Lb/g/l/j0;
    .locals 4

    .line 1
    invoke-virtual {p2}, Lb/g/l/j0;->m()I

    move-result v0

    .line 2
    iget-object v1, p0, Landroidx/appcompat/app/h$c;->a:Landroidx/appcompat/app/h;

    const/4 v2, 0x0

    invoke-virtual {v1, p2, v2}, Landroidx/appcompat/app/h;->N0(Lb/g/l/j0;Landroid/graphics/Rect;)I

    move-result v1

    if-eq v0, v1, :cond_0

    .line 3
    invoke-virtual {p2}, Lb/g/l/j0;->k()I

    move-result v0

    .line 4
    invoke-virtual {p2}, Lb/g/l/j0;->l()I

    move-result v2

    .line 5
    invoke-virtual {p2}, Lb/g/l/j0;->j()I

    move-result v3

    .line 6
    invoke-virtual {p2, v0, v1, v2, v3}, Lb/g/l/j0;->r(IIII)Lb/g/l/j0;

    move-result-object p2

    .line 7
    :cond_0
    invoke-static {p1, p2}, Lb/g/l/b0;->c0(Landroid/view/View;Lb/g/l/j0;)Lb/g/l/j0;

    move-result-object p1

    return-object p1
.end method
