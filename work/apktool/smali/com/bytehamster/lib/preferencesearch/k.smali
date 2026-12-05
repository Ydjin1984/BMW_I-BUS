.class Lcom/bytehamster/lib/preferencesearch/k;
.super Lcom/bytehamster/lib/preferencesearch/l;
.source "HistoryItem.java"


# instance fields
.field private a:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lcom/bytehamster/lib/preferencesearch/l;-><init>()V

    .line 2
    iput-object p1, p0, Lcom/bytehamster/lib/preferencesearch/k;->a:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public a()I
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method b()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/bytehamster/lib/preferencesearch/k;->a:Ljava/lang/String;

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 1

    .line 1
    instance-of v0, p1, Lcom/bytehamster/lib/preferencesearch/k;

    if-eqz v0, :cond_0

    .line 2
    check-cast p1, Lcom/bytehamster/lib/preferencesearch/k;

    iget-object p1, p1, Lcom/bytehamster/lib/preferencesearch/k;->a:Ljava/lang/String;

    iget-object v0, p0, Lcom/bytehamster/lib/preferencesearch/k;->a:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method
