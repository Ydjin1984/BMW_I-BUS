.class public Li/b/d/a$b;
.super Li/b/d/a;
.source "AesCbcHmacSha2ContentEncryptionAlgorithm.java"

# interfaces
.implements Li/b/d/g;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Li/b/d/a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 4

    const-string v0, "A192CBC-HS384"

    const/16 v1, 0x30

    const-string v2, "HmacSHA384"

    const/16 v3, 0x18

    .line 1
    invoke-direct {p0, v0, v1, v2, v3}, Li/b/d/a;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    return-void
.end method
