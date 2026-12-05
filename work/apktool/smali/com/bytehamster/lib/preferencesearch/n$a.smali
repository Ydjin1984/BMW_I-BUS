.class Lcom/bytehamster/lib/preferencesearch/n$a;
.super Ljava/lang/Object;
.source "PreferenceParser.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytehamster/lib/preferencesearch/n;->m(Ljava/lang/String;Z)Ljava/util/List;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lcom/bytehamster/lib/preferencesearch/m;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:Lcom/bytehamster/lib/preferencesearch/n;


# direct methods
.method constructor <init>(Lcom/bytehamster/lib/preferencesearch/n;Ljava/lang/String;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/bytehamster/lib/preferencesearch/n$a;->b:Lcom/bytehamster/lib/preferencesearch/n;

    iput-object p2, p0, Lcom/bytehamster/lib/preferencesearch/n$a;->a:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/bytehamster/lib/preferencesearch/m;Lcom/bytehamster/lib/preferencesearch/m;)I
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/bytehamster/lib/preferencesearch/n$a;->a:Ljava/lang/String;

    invoke-virtual {p2, v0}, Lcom/bytehamster/lib/preferencesearch/m;->c(Ljava/lang/String;)F

    move-result p2

    iget-object v0, p0, Lcom/bytehamster/lib/preferencesearch/n$a;->a:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/bytehamster/lib/preferencesearch/m;->c(Ljava/lang/String;)F

    move-result p1

    invoke-static {p2, p1}, Lcom/bytehamster/lib/preferencesearch/n;->a(FF)I

    move-result p1

    return p1
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 1
    check-cast p1, Lcom/bytehamster/lib/preferencesearch/m;

    check-cast p2, Lcom/bytehamster/lib/preferencesearch/m;

    invoke-virtual {p0, p1, p2}, Lcom/bytehamster/lib/preferencesearch/n$a;->a(Lcom/bytehamster/lib/preferencesearch/m;Lcom/bytehamster/lib/preferencesearch/m;)I

    move-result p1

    return p1
.end method
