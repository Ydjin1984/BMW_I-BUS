.class public Lcom/e39/ak/e39ibus/app/j2/c/a/b;
.super Ljava/lang/Object;
.source "CpuStat.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/e39/ak/e39ibus/app/j2/c/a/b$a;
    }
.end annotation


# instance fields
.field private a:Ljava/io/RandomAccessFile;

.field private b:Lcom/e39/ak/e39ibus/app/j2/c/a/b$a;

.field private c:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/e39/ak/e39ibus/app/j2/c/a/b$a;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private b(I[Ljava/lang/String;)V
    .locals 1

    const/4 v0, -0x1

    if-ne p1, v0, :cond_1

    .line 1
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/c/a/b;->b:Lcom/e39/ak/e39ibus/app/j2/c/a/b$a;

    if-nez p1, :cond_0

    .line 2
    new-instance p1, Lcom/e39/ak/e39ibus/app/j2/c/a/b$a;

    invoke-direct {p1, p0}, Lcom/e39/ak/e39ibus/app/j2/c/a/b$a;-><init>(Lcom/e39/ak/e39ibus/app/j2/c/a/b;)V

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/c/a/b;->b:Lcom/e39/ak/e39ibus/app/j2/c/a/b$a;

    .line 3
    :cond_0
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/c/a/b;->b:Lcom/e39/ak/e39ibus/app/j2/c/a/b$a;

    invoke-virtual {p1, p2}, Lcom/e39/ak/e39ibus/app/j2/c/a/b$a;->c([Ljava/lang/String;)V

    goto :goto_0

    .line 4
    :cond_1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/c/a/b;->c:Ljava/util/ArrayList;

    if-nez v0, :cond_2

    .line 5
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/c/a/b;->c:Ljava/util/ArrayList;

    .line 6
    :cond_2
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/c/a/b;->c:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge p1, v0, :cond_3

    .line 7
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/c/a/b;->c:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/e39/ak/e39ibus/app/j2/c/a/b$a;

    invoke-virtual {p1, p2}, Lcom/e39/ak/e39ibus/app/j2/c/a/b$a;->c([Ljava/lang/String;)V

    goto :goto_0

    .line 8
    :cond_3
    new-instance p1, Lcom/e39/ak/e39ibus/app/j2/c/a/b$a;

    invoke-direct {p1, p0}, Lcom/e39/ak/e39ibus/app/j2/c/a/b$a;-><init>(Lcom/e39/ak/e39ibus/app/j2/c/a/b;)V

    .line 9
    invoke-virtual {p1, p2}, Lcom/e39/ak/e39ibus/app/j2/c/a/b$a;->c([Ljava/lang/String;)V

    .line 10
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/j2/c/a/b;->c:Ljava/util/ArrayList;

    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_0
    return-void
.end method

.method private c()V
    .locals 3

    .line 1
    new-instance v0, Ljava/io/RandomAccessFile;

    const-string v1, "/proc/stat"

    const-string v2, "r"

    invoke-direct {v0, v1, v2}, Ljava/io/RandomAccessFile;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/c/a/b;->a:Ljava/io/RandomAccessFile;

    return-void
.end method

.method private e(ILjava/lang/String;)V
    .locals 2

    if-eqz p2, :cond_0

    .line 1
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_0

    const-string v0, "[ ]+"

    .line 2
    invoke-virtual {p2, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p2

    const/4 v0, 0x0

    .line 3
    aget-object v0, p2, v0

    const-string v1, "cpu"

    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    .line 4
    invoke-direct {p0, p1, p2}, Lcom/e39/ak/e39ibus/app/j2/c/a/b;->b(I[Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method private f()V
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/c/a/b;->a:Ljava/io/RandomAccessFile;

    if-eqz v0, :cond_1

    const-wide/16 v1, 0x0

    .line 2
    :try_start_0
    invoke-virtual {v0, v1, v2}, Ljava/io/RandomAccessFile;->seek(J)V

    const/4 v0, -0x1

    .line 3
    :cond_0
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/j2/c/a/b;->a:Ljava/io/RandomAccessFile;

    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->readLine()Ljava/lang/String;

    move-result-object v1

    .line 4
    invoke-direct {p0, v0, v1}, Lcom/e39/ak/e39ibus/app/j2/c/a/b;->e(ILjava/lang/String;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 v0, v0, 0x1

    if-nez v1, :cond_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 5
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Ops: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CpuUsage"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    :goto_0
    return-void
.end method


# virtual methods
.method public a()V
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/c/a/b;->a:Ljava/io/RandomAccessFile;

    if-eqz v0, :cond_0

    .line 2
    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->close()V

    :cond_0
    return-void
.end method

.method public d()I
    .locals 1

    .line 1
    invoke-virtual {p0}, Lcom/e39/ak/e39ibus/app/j2/c/a/b;->g()V

    .line 2
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/c/a/b;->b:Lcom/e39/ak/e39ibus/app/j2/c/a/b$a;

    if-eqz v0, :cond_0

    .line 3
    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/j2/c/a/b$a;->a(Lcom/e39/ak/e39ibus/app/j2/c/a/b$a;)I

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public g()V
    .locals 4

    const-string v0, "CpuUsage"

    .line 1
    :try_start_0
    invoke-direct {p0}, Lcom/e39/ak/e39ibus/app/j2/c/a/b;->c()V

    .line 2
    invoke-direct {p0}, Lcom/e39/ak/e39ibus/app/j2/c/a/b;->f()V

    .line 3
    invoke-virtual {p0}, Lcom/e39/ak/e39ibus/app/j2/c/a/b;->a()V
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    .line 4
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "cannot close /proc/stat: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    :catch_1
    move-exception v1

    const/4 v2, 0x0

    .line 5
    iput-object v2, p0, Lcom/e39/ak/e39ibus/app/j2/c/a/b;->a:Ljava/io/RandomAccessFile;

    .line 6
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "cannot open /proc/stat: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 6

    .line 1
    invoke-virtual {p0}, Lcom/e39/ak/e39ibus/app/j2/c/a/b;->g()V

    .line 2
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    .line 3
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/j2/c/a/b;->b:Lcom/e39/ak/e39ibus/app/j2/c/a/b$a;

    const-string v2, "%"

    if-eqz v1, :cond_0

    const-string v1, "Cpu Total : "

    .line 4
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 5
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/j2/c/a/b;->b:Lcom/e39/ak/e39ibus/app/j2/c/a/b$a;

    invoke-static {v1}, Lcom/e39/ak/e39ibus/app/j2/c/a/b$a;->a(Lcom/e39/ak/e39ibus/app/j2/c/a/b$a;)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    .line 6
    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 7
    :cond_0
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/j2/c/a/b;->c:Ljava/util/ArrayList;

    if-eqz v1, :cond_1

    const/4 v1, 0x0

    .line 8
    :goto_0
    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/j2/c/a/b;->c:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v1, v3, :cond_1

    .line 9
    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/j2/c/a/b;->c:Ljava/util/ArrayList;

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/e39/ak/e39ibus/app/j2/c/a/b$a;

    .line 10
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, " Cpu Core("

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ") : "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 11
    invoke-static {v3}, Lcom/e39/ak/e39ibus/app/j2/c/a/b$a;->a(Lcom/e39/ak/e39ibus/app/j2/c/a/b$a;)I

    move-result v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    .line 12
    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 13
    invoke-static {v3}, Lcom/e39/ak/e39ibus/app/j2/c/a/b$a;->a(Lcom/e39/ak/e39ibus/app/j2/c/a/b$a;)I

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 14
    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
