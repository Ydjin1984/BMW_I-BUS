.class public final Lh/e;
.super Ljava/lang/Object;
.source "Segment.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lh/e$a;
    }
.end annotation


# static fields
.field public static final a:Lh/e$a;


# instance fields
.field public final b:[B

.field public c:I

.field public d:I

.field public e:Z

.field public f:Z

.field public g:Lh/e;

.field public h:Lh/e;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lh/e$a;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lh/e$a;-><init>(Le/t/d/g;)V

    sput-object v0, Lh/e;->a:Lh/e$a;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x2000

    new-array v0, v0, [B

    iput-object v0, p0, Lh/e;->b:[B

    const/4 v0, 0x1

    .line 2
    iput-boolean v0, p0, Lh/e;->f:Z

    const/4 v0, 0x0

    .line 3
    iput-boolean v0, p0, Lh/e;->e:Z

    return-void
.end method

.method public constructor <init>([BIIZZ)V
    .locals 1

    const-string v0, "data"

    invoke-static {p1, v0}, Le/t/d/i;->g(Ljava/lang/Object;Ljava/lang/String;)V

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lh/e;->b:[B

    .line 5
    iput p2, p0, Lh/e;->c:I

    .line 6
    iput p3, p0, Lh/e;->d:I

    .line 7
    iput-boolean p4, p0, Lh/e;->e:Z

    .line 8
    iput-boolean p5, p0, Lh/e;->f:Z

    return-void
.end method


# virtual methods
.method public final a()Lh/e;
    .locals 4

    .line 1
    iget-object v0, p0, Lh/e;->g:Lh/e;

    const/4 v1, 0x0

    if-eq v0, p0, :cond_0

    goto :goto_0

    :cond_0
    move-object v0, v1

    .line 2
    :goto_0
    iget-object v2, p0, Lh/e;->h:Lh/e;

    if-nez v2, :cond_1

    invoke-static {}, Le/t/d/i;->n()V

    :cond_1
    iget-object v3, p0, Lh/e;->g:Lh/e;

    iput-object v3, v2, Lh/e;->g:Lh/e;

    .line 3
    iget-object v2, p0, Lh/e;->g:Lh/e;

    if-nez v2, :cond_2

    invoke-static {}, Le/t/d/i;->n()V

    :cond_2
    iget-object v3, p0, Lh/e;->h:Lh/e;

    iput-object v3, v2, Lh/e;->h:Lh/e;

    .line 4
    iput-object v1, p0, Lh/e;->g:Lh/e;

    .line 5
    iput-object v1, p0, Lh/e;->h:Lh/e;

    return-object v0
.end method

.method public final b(Lh/e;)Lh/e;
    .locals 1

    const-string v0, "segment"

    invoke-static {p1, v0}, Le/t/d/i;->g(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    iput-object p0, p1, Lh/e;->h:Lh/e;

    .line 2
    iget-object v0, p0, Lh/e;->g:Lh/e;

    iput-object v0, p1, Lh/e;->g:Lh/e;

    .line 3
    iget-object v0, p0, Lh/e;->g:Lh/e;

    if-nez v0, :cond_0

    invoke-static {}, Le/t/d/i;->n()V

    :cond_0
    iput-object p1, v0, Lh/e;->h:Lh/e;

    .line 4
    iput-object p1, p0, Lh/e;->g:Lh/e;

    return-object p1
.end method

.method public final c()Lh/e;
    .locals 7

    const/4 v0, 0x1

    .line 1
    iput-boolean v0, p0, Lh/e;->e:Z

    .line 2
    new-instance v0, Lh/e;

    iget-object v2, p0, Lh/e;->b:[B

    iget v3, p0, Lh/e;->c:I

    iget v4, p0, Lh/e;->d:I

    const/4 v5, 0x1

    const/4 v6, 0x0

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lh/e;-><init>([BIIZZ)V

    return-object v0
.end method
