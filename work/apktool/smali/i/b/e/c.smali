.class public Li/b/e/c;
.super Li/b/e/b;
.source "OctetSequenceJsonWebKey.java"


# instance fields
.field private f:[B


# direct methods
.method public constructor <init>(Ljava/util/Map;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .line 1
    invoke-direct {p0, p1}, Li/b/e/b;-><init>(Ljava/util/Map;)V

    .line 2
    new-instance v0, Li/b/a/b;

    invoke-direct {v0}, Li/b/a/b;-><init>()V

    const-string v1, "k"

    .line 3
    invoke-static {p1, v1}, Li/b/e/b;->i(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 4
    invoke-virtual {v0, p1}, Li/b/a/b;->a(Ljava/lang/String;)[B

    move-result-object p1

    iput-object p1, p0, Li/b/e/c;->f:[B

    .line 5
    new-instance p1, Ljavax/crypto/spec/SecretKeySpec;

    iget-object v0, p0, Li/b/e/c;->f:[B

    const-string v1, "AES"

    invoke-direct {p1, v0, v1}, Ljavax/crypto/spec/SecretKeySpec;-><init>([BLjava/lang/String;)V

    iput-object p1, p0, Li/b/e/b;->e:Ljava/security/Key;

    return-void
.end method


# virtual methods
.method protected a(Ljava/util/Map;Li/b/e/b$b;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;",
            "Li/b/e/b$b;",
            ")V"
        }
    .end annotation

    .line 1
    sget-object v0, Li/b/e/b$b;->c:Li/b/e/b$b;

    invoke-virtual {v0, p2}, Ljava/lang/Enum;->compareTo(Ljava/lang/Enum;)I

    move-result p2

    if-ltz p2, :cond_0

    .line 2
    new-instance p2, Li/b/a/b;

    invoke-direct {p2}, Li/b/a/b;-><init>()V

    .line 3
    iget-object v0, p0, Li/b/e/c;->f:[B

    invoke-virtual {p2, v0}, Li/b/a/b;->e([B)Ljava/lang/String;

    move-result-object p2

    const-string v0, "k"

    .line 4
    invoke-interface {p1, v0, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-void
.end method

.method public f()Ljava/lang/String;
    .locals 1

    const-string v0, "oct"

    return-object v0
.end method
