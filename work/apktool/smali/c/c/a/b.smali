.class public Lc/c/a/b;
.super Ljava/lang/Object;
.source "Zenith.java"


# static fields
.field public static final a:Lc/c/a/b;

.field public static final b:Lc/c/a/b;

.field public static final c:Lc/c/a/b;

.field public static final d:Lc/c/a/b;


# instance fields
.field private final e:Ljava/math/BigDecimal;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 1
    new-instance v0, Lc/c/a/b;

    const-wide/high16 v1, 0x405b000000000000L    # 108.0

    invoke-direct {v0, v1, v2}, Lc/c/a/b;-><init>(D)V

    sput-object v0, Lc/c/a/b;->a:Lc/c/a/b;

    .line 2
    new-instance v0, Lc/c/a/b;

    const-wide v1, 0x4059800000000000L    # 102.0

    invoke-direct {v0, v1, v2}, Lc/c/a/b;-><init>(D)V

    sput-object v0, Lc/c/a/b;->b:Lc/c/a/b;

    .line 3
    new-instance v0, Lc/c/a/b;

    const-wide/high16 v1, 0x4058000000000000L    # 96.0

    invoke-direct {v0, v1, v2}, Lc/c/a/b;-><init>(D)V

    sput-object v0, Lc/c/a/b;->c:Lc/c/a/b;

    .line 4
    new-instance v0, Lc/c/a/b;

    const-wide v1, 0x4056b554c985f06fL    # 90.8333

    invoke-direct {v0, v1, v2}, Lc/c/a/b;-><init>(D)V

    sput-object v0, Lc/c/a/b;->d:Lc/c/a/b;

    return-void
.end method

.method public constructor <init>(D)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    invoke-static {p1, p2}, Ljava/math/BigDecimal;->valueOf(D)Ljava/math/BigDecimal;

    move-result-object p1

    iput-object p1, p0, Lc/c/a/b;->e:Ljava/math/BigDecimal;

    return-void
.end method


# virtual methods
.method public a()Ljava/math/BigDecimal;
    .locals 1

    .line 1
    iget-object v0, p0, Lc/c/a/b;->e:Ljava/math/BigDecimal;

    return-object v0
.end method
