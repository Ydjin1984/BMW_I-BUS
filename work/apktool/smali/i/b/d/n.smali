.class public Li/b/d/n;
.super Li/b/c/f;
.source "Pbes2HmacShaWithAesKeyWrapAlgorithm.java"

# interfaces
.implements Li/b/d/m;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Li/b/d/n$c;,
        Li/b/d/n$b;,
        Li/b/d/n$a;
    }
.end annotation


# static fields
.field private static final f:[B


# instance fields
.field private g:Li/b/d/d;

.field private h:Li/b/d/h;

.field private i:Li/b/d/r/a;

.field private j:J

.field private k:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const/4 v0, 0x1

    new-array v0, v0, [B

    const/4 v1, 0x0

    aput-byte v1, v0, v1

    .line 1
    sput-object v0, Li/b/d/n;->f:[B

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Li/b/d/d;)V
    .locals 2

    .line 1
    invoke-direct {p0}, Li/b/c/f;-><init>()V

    const-wide/16 v0, 0x2000

    .line 2
    iput-wide v0, p0, Li/b/d/n;->j:J

    const/16 v0, 0xc

    .line 3
    iput v0, p0, Li/b/d/n;->k:I

    .line 4
    invoke-virtual {p0, p1}, Li/b/c/f;->h(Ljava/lang/String;)V

    const-string p1, "n/a"

    .line 5
    invoke-virtual {p0, p1}, Li/b/c/f;->i(Ljava/lang/String;)V

    .line 6
    new-instance p1, Li/b/d/r/a;

    invoke-direct {p1, p2}, Li/b/d/r/a;-><init>(Ljava/lang/String;)V

    iput-object p1, p0, Li/b/d/n;->i:Li/b/d/r/a;

    .line 7
    sget-object p1, Li/b/i/g;->c:Li/b/i/g;

    invoke-virtual {p0, p1}, Li/b/c/f;->j(Li/b/i/g;)V

    const-string p1, "PBKDF2"

    .line 8
    invoke-virtual {p0, p1}, Li/b/c/f;->k(Ljava/lang/String;)V

    .line 9
    iput-object p3, p0, Li/b/d/n;->g:Li/b/d/d;

    .line 10
    new-instance p1, Li/b/d/h;

    invoke-virtual {p3}, Li/b/d/d;->p()I

    move-result p2

    const-string p3, "AES"

    invoke-direct {p1, p2, p3}, Li/b/d/h;-><init>(ILjava/lang/String;)V

    iput-object p1, p0, Li/b/d/n;->h:Li/b/d/h;

    return-void
.end method


# virtual methods
.method public c()Z
    .locals 1

    .line 1
    iget-object v0, p0, Li/b/d/n;->g:Li/b/d/d;

    invoke-virtual {v0}, Li/b/d/d;->c()Z

    move-result v0

    return v0
.end method
