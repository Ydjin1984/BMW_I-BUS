.class public Li/b/d/o$c;
.super Li/b/d/o;
.source "RsaKeyManagementAlgorithm.java"

# interfaces
.implements Li/b/d/m;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Li/b/d/o;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "c"
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 2

    const-string v0, "RSA/ECB/OAEPWithSHA-1AndMGF1Padding"

    const-string v1, "RSA-OAEP"

    .line 1
    invoke-direct {p0, v0, v1}, Li/b/d/o;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
