.class public Lg/a/a/b/e/c;
.super Ljava/lang/Object;
.source "PBKDF2Parameters.java"


# instance fields
.field protected a:[B

.field protected b:I

.field protected c:Ljava/lang/String;

.field protected d:Ljava/lang/String;

.field protected e:[B


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;[BI)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Lg/a/a/b/e/c;->c:Ljava/lang/String;

    .line 3
    iput-object p2, p0, Lg/a/a/b/e/c;->d:Ljava/lang/String;

    .line 4
    iput-object p3, p0, Lg/a/a/b/e/c;->a:[B

    .line 5
    iput p4, p0, Lg/a/a/b/e/c;->b:I

    const/4 p1, 0x0

    .line 6
    iput-object p1, p0, Lg/a/a/b/e/c;->e:[B

    return-void
.end method


# virtual methods
.method public a()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lg/a/a/b/e/c;->c:Ljava/lang/String;

    return-object v0
.end method

.method public b()I
    .locals 1

    .line 1
    iget v0, p0, Lg/a/a/b/e/c;->b:I

    return v0
.end method

.method public c()[B
    .locals 1

    .line 1
    iget-object v0, p0, Lg/a/a/b/e/c;->a:[B

    return-object v0
.end method
