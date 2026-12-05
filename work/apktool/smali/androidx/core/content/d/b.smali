.class public final synthetic Landroidx/core/content/d/b;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic b:Landroidx/core/content/d/j$f;

.field public final synthetic c:Landroid/graphics/Typeface;


# direct methods
.method public synthetic constructor <init>(Landroidx/core/content/d/j$f;Landroid/graphics/Typeface;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/core/content/d/b;->b:Landroidx/core/content/d/j$f;

    iput-object p2, p0, Landroidx/core/content/d/b;->c:Landroid/graphics/Typeface;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    iget-object v0, p0, Landroidx/core/content/d/b;->b:Landroidx/core/content/d/j$f;

    iget-object v1, p0, Landroidx/core/content/d/b;->c:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroidx/core/content/d/j$f;->g(Landroid/graphics/Typeface;)V

    return-void
.end method
