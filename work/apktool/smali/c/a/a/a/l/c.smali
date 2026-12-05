.class public Lc/a/a/a/l/c;
.super Lc/a/a/a/l/e$a;
.source "MPPointD.java"


# static fields
.field private static d:Lc/a/a/a/l/e;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lc/a/a/a/l/e<",
            "Lc/a/a/a/l/c;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field public e:D

.field public f:D


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 1
    new-instance v0, Lc/a/a/a/l/c;

    const-wide/16 v1, 0x0

    invoke-direct {v0, v1, v2, v1, v2}, Lc/a/a/a/l/c;-><init>(DD)V

    const/16 v1, 0x40

    invoke-static {v1, v0}, Lc/a/a/a/l/e;->a(ILc/a/a/a/l/e$a;)Lc/a/a/a/l/e;

    move-result-object v0

    sput-object v0, Lc/a/a/a/l/c;->d:Lc/a/a/a/l/e;

    const/high16 v1, 0x3f000000    # 0.5f

    .line 2
    invoke-virtual {v0, v1}, Lc/a/a/a/l/e;->g(F)V

    return-void
.end method

.method private constructor <init>(DD)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lc/a/a/a/l/e$a;-><init>()V

    .line 2
    iput-wide p1, p0, Lc/a/a/a/l/c;->e:D

    .line 3
    iput-wide p3, p0, Lc/a/a/a/l/c;->f:D

    return-void
.end method

.method public static b(DD)Lc/a/a/a/l/c;
    .locals 1

    .line 1
    sget-object v0, Lc/a/a/a/l/c;->d:Lc/a/a/a/l/e;

    invoke-virtual {v0}, Lc/a/a/a/l/e;->b()Lc/a/a/a/l/e$a;

    move-result-object v0

    check-cast v0, Lc/a/a/a/l/c;

    .line 2
    iput-wide p0, v0, Lc/a/a/a/l/c;->e:D

    .line 3
    iput-wide p2, v0, Lc/a/a/a/l/c;->f:D

    return-object v0
.end method

.method public static c(Lc/a/a/a/l/c;)V
    .locals 1

    .line 1
    sget-object v0, Lc/a/a/a/l/c;->d:Lc/a/a/a/l/e;

    invoke-virtual {v0, p0}, Lc/a/a/a/l/e;->c(Lc/a/a/a/l/e$a;)V

    return-void
.end method


# virtual methods
.method protected a()Lc/a/a/a/l/e$a;
    .locals 3

    .line 1
    new-instance v0, Lc/a/a/a/l/c;

    const-wide/16 v1, 0x0

    invoke-direct {v0, v1, v2, v1, v2}, Lc/a/a/a/l/c;-><init>(DD)V

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "MPPointD, x: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lc/a/a/a/l/c;->e:D

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v1, ", y: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lc/a/a/a/l/c;->f:D

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
