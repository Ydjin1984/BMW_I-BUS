.class public Li/b/f/c$b;
.super Li/b/f/c;
.source "HmacUsingShaAlgorithm.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Li/b/f/c;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 3

    const-string v0, "HS384"

    const-string v1, "HmacSHA384"

    const/16 v2, 0x180

    .line 1
    invoke-direct {p0, v0, v1, v2}, Li/b/f/c;-><init>(Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method
