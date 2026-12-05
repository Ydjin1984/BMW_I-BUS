.class public final synthetic Lcom/bytehamster/lib/preferencesearch/h;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic b:Lcom/bytehamster/lib/preferencesearch/w;

.field public final synthetic c:Landroidx/preference/g;


# direct methods
.method public synthetic constructor <init>(Lcom/bytehamster/lib/preferencesearch/w;Landroidx/preference/g;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/bytehamster/lib/preferencesearch/h;->b:Lcom/bytehamster/lib/preferencesearch/w;

    iput-object p2, p0, Lcom/bytehamster/lib/preferencesearch/h;->c:Landroidx/preference/g;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    iget-object v0, p0, Lcom/bytehamster/lib/preferencesearch/h;->b:Lcom/bytehamster/lib/preferencesearch/w;

    iget-object v1, p0, Lcom/bytehamster/lib/preferencesearch/h;->c:Landroidx/preference/g;

    invoke-virtual {v0, v1}, Lcom/bytehamster/lib/preferencesearch/w;->m(Landroidx/preference/g;)V

    return-void
.end method
