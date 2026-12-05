.class public Li/b/d/d$b;
.super Li/b/d/d;
.source "AesKeyWrapManagementAlgorithm.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Li/b/d/d;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 2

    const-string v0, "A192KW"

    const/16 v1, 0x18

    .line 1
    invoke-direct {p0, v0, v1}, Li/b/d/d;-><init>(Ljava/lang/String;I)V

    return-void
.end method
