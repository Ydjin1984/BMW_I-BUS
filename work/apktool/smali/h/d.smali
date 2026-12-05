.class public Lh/d;
.super Ljava/lang/Object;
.source "ByteString.kt"

# interfaces
.implements Ljava/io/Serializable;
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lh/d$a;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/io/Serializable;",
        "Ljava/lang/Comparable<",
        "Lh/d;",
        ">;"
    }
.end annotation


# static fields
.field public static final b:Lh/d;

.field public static final c:Lh/d$a;


# instance fields
.field private transient d:I

.field private transient e:Ljava/lang/String;

.field private final f:[B


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lh/d$a;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lh/d$a;-><init>(Le/t/d/g;)V

    sput-object v0, Lh/d;->c:Lh/d$a;

    .line 1
    invoke-static {}, Lh/h/a;->m()Lh/d;

    move-result-object v0

    sput-object v0, Lh/d;->b:Lh/d;

    return-void
.end method

.method public constructor <init>([B)V
    .locals 1

    const-string v0, "data"

    invoke-static {p1, v0}, Le/t/d/i;->g(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lh/d;->f:[B

    return-void
.end method


# virtual methods
.method public a(Lh/d;)I
    .locals 1

    const-string v0, "other"

    invoke-static {p1, v0}, Le/t/d/i;->g(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-static {p0, p1}, Lh/h/a;->b(Lh/d;Lh/d;)I

    move-result p1

    return p1
.end method

.method public final c(I)B
    .locals 0

    .line 1
    invoke-virtual {p0, p1}, Lh/d;->j(I)B

    move-result p1

    return p1
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 0

    .line 1
    check-cast p1, Lh/d;

    invoke-virtual {p0, p1}, Lh/d;->a(Lh/d;)I

    move-result p1

    return p1
.end method

.method public final d()[B
    .locals 1

    .line 1
    iget-object v0, p0, Lh/d;->f:[B

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 0

    .line 1
    invoke-static {p0, p1}, Lh/h/a;->c(Lh/d;Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public final f()I
    .locals 1

    .line 1
    iget v0, p0, Lh/d;->d:I

    return v0
.end method

.method public g()I
    .locals 1

    .line 1
    invoke-static {p0}, Lh/h/a;->e(Lh/d;)I

    move-result v0

    return v0
.end method

.method public final h()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lh/d;->e:Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .locals 1

    .line 1
    invoke-static {p0}, Lh/h/a;->f(Lh/d;)I

    move-result v0

    return v0
.end method

.method public i()Ljava/lang/String;
    .locals 1

    .line 1
    invoke-static {p0}, Lh/h/a;->g(Lh/d;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public j(I)B
    .locals 0

    .line 1
    invoke-static {p0, p1}, Lh/h/a;->d(Lh/d;I)B

    move-result p1

    return p1
.end method

.method public k(I[BII)Z
    .locals 1

    const-string v0, "other"

    invoke-static {p2, v0}, Le/t/d/i;->g(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-static {p0, p1, p2, p3, p4}, Lh/h/a;->i(Lh/d;I[BII)Z

    move-result p1

    return p1
.end method

.method public final l(I)V
    .locals 0

    .line 1
    iput p1, p0, Lh/d;->d:I

    return-void
.end method

.method public final m(Ljava/lang/String;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lh/d;->e:Ljava/lang/String;

    return-void
.end method

.method public final n()I
    .locals 1

    .line 1
    invoke-virtual {p0}, Lh/d;->g()I

    move-result v0

    return v0
.end method

.method public o()Ljava/lang/String;
    .locals 1

    .line 1
    invoke-static {p0}, Lh/h/a;->l(Lh/d;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 1
    invoke-static {p0}, Lh/h/a;->k(Lh/d;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
