.class public Li/b/d/b$c;
.super Li/b/d/b;
.source "AesGcmContentEncryptionAlgorithm.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Li/b/d/b;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "c"
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 2

    const-string v0, "A256GCM"

    const/16 v1, 0x100

    .line 1
    invoke-direct {p0, v0, v1}, Li/b/d/b;-><init>(Ljava/lang/String;I)V

    return-void
.end method
