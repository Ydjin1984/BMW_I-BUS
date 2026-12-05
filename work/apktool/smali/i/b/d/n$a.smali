.class public Li/b/d/n$a;
.super Li/b/d/n;
.source "Pbes2HmacShaWithAesKeyWrapAlgorithm.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Li/b/d/n;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 1
    new-instance v0, Li/b/d/d$a;

    invoke-direct {v0}, Li/b/d/d$a;-><init>()V

    const-string v1, "PBES2-HS256+A128KW"

    const-string v2, "HmacSHA256"

    invoke-direct {p0, v1, v2, v0}, Li/b/d/n;-><init>(Ljava/lang/String;Ljava/lang/String;Li/b/d/d;)V

    return-void
.end method
