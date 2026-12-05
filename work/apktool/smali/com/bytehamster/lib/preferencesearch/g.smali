.class public final synthetic Lcom/bytehamster/lib/preferencesearch/g;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic b:Landroidx/preference/Preference;

.field public final synthetic c:Landroid/graphics/drawable/Drawable;

.field public final synthetic d:Z


# direct methods
.method public synthetic constructor <init>(Landroidx/preference/Preference;Landroid/graphics/drawable/Drawable;Z)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/bytehamster/lib/preferencesearch/g;->b:Landroidx/preference/Preference;

    iput-object p2, p0, Lcom/bytehamster/lib/preferencesearch/g;->c:Landroid/graphics/drawable/Drawable;

    iput-boolean p3, p0, Lcom/bytehamster/lib/preferencesearch/g;->d:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    iget-object v0, p0, Lcom/bytehamster/lib/preferencesearch/g;->b:Landroidx/preference/Preference;

    iget-object v1, p0, Lcom/bytehamster/lib/preferencesearch/g;->c:Landroid/graphics/drawable/Drawable;

    iget-boolean v2, p0, Lcom/bytehamster/lib/preferencesearch/g;->d:Z

    invoke-static {v0, v1, v2}, Lcom/bytehamster/lib/preferencesearch/w;->n(Landroidx/preference/Preference;Landroid/graphics/drawable/Drawable;Z)V

    return-void
.end method
