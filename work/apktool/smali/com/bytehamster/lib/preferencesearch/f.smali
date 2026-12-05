.class public final synthetic Lcom/bytehamster/lib/preferencesearch/f;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic b:Landroid/graphics/drawable/RippleDrawable;


# direct methods
.method public synthetic constructor <init>(Landroid/graphics/drawable/RippleDrawable;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/bytehamster/lib/preferencesearch/f;->b:Landroid/graphics/drawable/RippleDrawable;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    iget-object v0, p0, Lcom/bytehamster/lib/preferencesearch/f;->b:Landroid/graphics/drawable/RippleDrawable;

    invoke-static {v0}, Lcom/bytehamster/lib/preferencesearch/w;->k(Landroid/graphics/drawable/RippleDrawable;)V

    return-void
.end method
