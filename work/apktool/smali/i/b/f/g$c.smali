.class public Li/b/f/g$c;
.super Li/b/f/g;
.source "RsaUsingShaAlgorithm.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Li/b/f/g;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "c"
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 8

    const-string v0, "PS512"

    const-string v1, "SHA512withRSAandMGF1"

    .line 1
    invoke-direct {p0, v0, v1}, Li/b/f/g;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    sget-object v5, Ljava/security/spec/MGF1ParameterSpec;->SHA512:Ljava/security/spec/MGF1ParameterSpec;

    .line 3
    new-instance v0, Ljava/security/spec/PSSParameterSpec;

    invoke-virtual {v5}, Ljava/security/spec/MGF1ParameterSpec;->getDigestAlgorithm()Ljava/lang/String;

    move-result-object v3

    const-string v4, "MGF1"

    const/16 v6, 0x40

    const/4 v7, 0x1

    move-object v2, v0

    invoke-direct/range {v2 .. v7}, Ljava/security/spec/PSSParameterSpec;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/security/spec/AlgorithmParameterSpec;II)V

    .line 4
    invoke-virtual {p0, v0}, Li/b/f/a;->q(Ljava/security/spec/AlgorithmParameterSpec;)V

    return-void
.end method
