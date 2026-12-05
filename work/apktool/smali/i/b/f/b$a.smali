.class public Li/b/f/b$a;
.super Li/b/f/b;
.source "EcdsaUsingShaAlgorithm.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Li/b/f/b;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 4

    const-string v0, "ES256"

    const-string v1, "SHA256withECDSA"

    const-string v2, "P-256"

    const/16 v3, 0x40

    .line 1
    invoke-direct {p0, v0, v1, v2, v3}, Li/b/f/b;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method
