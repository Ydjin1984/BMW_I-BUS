.class public Lg/a/a/d/i;
.super Lg/a/a/d/d;
.source "ZipOutputStream.java"


# direct methods
.method public constructor <init>(Ljava/io/OutputStream;Lg/a/a/e/l;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2}, Lg/a/a/d/d;-><init>(Ljava/io/OutputStream;Lg/a/a/e/l;)V

    return-void
.end method


# virtual methods
.method public write(I)V
    .locals 3

    const/4 v0, 0x1

    new-array v1, v0, [B

    int-to-byte p1, p1

    const/4 v2, 0x0

    aput-byte p1, v1, v2

    .line 1
    invoke-virtual {p0, v1, v2, v0}, Lg/a/a/d/i;->write([BII)V

    return-void
.end method

.method public write([B)V
    .locals 2

    .line 2
    array-length v0, p1

    const/4 v1, 0x0

    invoke-virtual {p0, p1, v1, v0}, Lg/a/a/d/i;->write([BII)V

    return-void
.end method

.method public write([BII)V
    .locals 1

    .line 3
    iget-object v0, p0, Lg/a/a/d/c;->j:Ljava/util/zip/CRC32;

    invoke-virtual {v0, p1, p2, p3}, Ljava/util/zip/CRC32;->update([BII)V

    .line 4
    invoke-virtual {p0, p3}, Lg/a/a/d/c;->m(I)V

    .line 5
    invoke-super {p0, p1, p2, p3}, Lg/a/a/d/d;->write([BII)V

    return-void
.end method
