.class public Li/b/d/l$b;
.super Li/b/d/l;
.source "EcdhKeyAgreementWithAesKeyWrapAlgorithm.java"

# interfaces
.implements Li/b/d/m;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Li/b/d/l;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 1
    new-instance v0, Li/b/d/d$b;

    invoke-direct {v0}, Li/b/d/d$b;-><init>()V

    const-string v1, "ECDH-ES+A192KW"

    invoke-direct {p0, v1, v0}, Li/b/d/l;-><init>(Ljava/lang/String;Li/b/d/d;)V

    return-void
.end method
