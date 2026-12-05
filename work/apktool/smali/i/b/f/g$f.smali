.class public Li/b/f/g$f;
.super Li/b/f/g;
.source "RsaUsingShaAlgorithm.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Li/b/f/g;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "f"
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 2

    const-string v0, "RS512"

    const-string v1, "SHA512withRSA"

    .line 1
    invoke-direct {p0, v0, v1}, Li/b/f/g;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
