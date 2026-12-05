.class public Li/b/d/c$c;
.super Li/b/d/c;
.source "AesGcmKeyEncryptionAlgorithm.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Li/b/d/c;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "c"
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 2

    const/16 v0, 0x100

    .line 1
    invoke-static {v0}, Li/b/j/b;->c(I)I

    move-result v0

    const-string v1, "A256GCMKW"

    invoke-direct {p0, v1, v0}, Li/b/d/c;-><init>(Ljava/lang/String;I)V

    return-void
.end method
