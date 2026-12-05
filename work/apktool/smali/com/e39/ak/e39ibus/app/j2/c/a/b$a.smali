.class public Lcom/e39/ak/e39ibus/app/j2/c/a/b$a;
.super Ljava/lang/Object;
.source "CpuStat.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/e39/ak/e39ibus/app/j2/c/a/b;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "a"
.end annotation


# instance fields
.field private a:I

.field private b:J

.field private c:J

.field final synthetic d:Lcom/e39/ak/e39ibus/app/j2/c/a/b;


# direct methods
.method public constructor <init>(Lcom/e39/ak/e39ibus/app/j2/c/a/b;)V
    .locals 2

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/c/a/b$a;->d:Lcom/e39/ak/e39ibus/app/j2/c/a/b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    .line 2
    iput p1, p0, Lcom/e39/ak/e39ibus/app/j2/c/a/b$a;->a:I

    const-wide/16 v0, 0x0

    .line 3
    iput-wide v0, p0, Lcom/e39/ak/e39ibus/app/j2/c/a/b$a;->b:J

    .line 4
    iput-wide v0, p0, Lcom/e39/ak/e39ibus/app/j2/c/a/b$a;->c:J

    return-void
.end method

.method static synthetic a(Lcom/e39/ak/e39ibus/app/j2/c/a/b$a;)I
    .locals 0

    .line 1
    invoke-direct {p0}, Lcom/e39/ak/e39ibus/app/j2/c/a/b$a;->b()I

    move-result p0

    return p0
.end method

.method private b()I
    .locals 1

    .line 1
    iget v0, p0, Lcom/e39/ak/e39ibus/app/j2/c/a/b$a;->a:I

    return v0
.end method


# virtual methods
.method public c([Ljava/lang/String;)V
    .locals 11

    const/4 v0, 0x4

    .line 1
    aget-object v0, p1, v0

    const/16 v1, 0xa

    invoke-static {v0, v1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;I)J

    move-result-wide v2

    .line 2
    array-length v0, p1

    const/4 v4, 0x0

    const/4 v5, 0x1

    const-wide/16 v6, 0x0

    const/4 v8, 0x0

    :goto_0
    if-ge v8, v0, :cond_1

    aget-object v9, p1, v8

    if-eqz v5, :cond_0

    const/4 v5, 0x0

    goto :goto_1

    .line 3
    :cond_0
    invoke-static {v9, v1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;I)J

    move-result-wide v9

    add-long/2addr v6, v9

    :goto_1
    add-int/lit8 v8, v8, 0x1

    goto :goto_0

    .line 4
    :cond_1
    iget-wide v0, p0, Lcom/e39/ak/e39ibus/app/j2/c/a/b$a;->c:J

    sub-long v0, v2, v0

    .line 5
    iget-wide v4, p0, Lcom/e39/ak/e39ibus/app/j2/c/a/b$a;->b:J

    sub-long v4, v6, v4

    sub-long v0, v4, v0

    long-to-float p1, v0

    long-to-float v0, v4

    div-float/2addr p1, v0

    const/high16 v0, 0x42c80000    # 100.0f

    mul-float p1, p1, v0

    float-to-int p1, p1

    .line 6
    iput p1, p0, Lcom/e39/ak/e39ibus/app/j2/c/a/b$a;->a:I

    .line 7
    iput-wide v6, p0, Lcom/e39/ak/e39ibus/app/j2/c/a/b$a;->b:J

    .line 8
    iput-wide v2, p0, Lcom/e39/ak/e39ibus/app/j2/c/a/b$a;->c:J

    return-void
.end method
