.class public final synthetic Landroidx/core/content/d/a;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic b:Landroidx/core/content/d/j$f;

.field public final synthetic c:I


# direct methods
.method public synthetic constructor <init>(Landroidx/core/content/d/j$f;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/core/content/d/a;->b:Landroidx/core/content/d/j$f;

    iput p2, p0, Landroidx/core/content/d/a;->c:I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    iget-object v0, p0, Landroidx/core/content/d/a;->b:Landroidx/core/content/d/j$f;

    iget v1, p0, Landroidx/core/content/d/a;->c:I

    invoke-virtual {v0, v1}, Landroidx/core/content/d/j$f;->e(I)V

    return-void
.end method
