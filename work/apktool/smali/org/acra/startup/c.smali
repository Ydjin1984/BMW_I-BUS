.class public final Lorg/acra/startup/c;
.super Ljava/lang/Object;
.source "Report.kt"


# instance fields
.field private final a:Ljava/io/File;

.field private final b:Z

.field private c:Z

.field private d:Z


# direct methods
.method public constructor <init>(Ljava/io/File;Z)V
    .locals 1

    const-string v0, "file"

    invoke-static {p1, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/acra/startup/c;->a:Ljava/io/File;

    iput-boolean p2, p0, Lorg/acra/startup/c;->b:Z

    return-void
.end method


# virtual methods
.method public final a()Z
    .locals 1

    .line 1
    iget-boolean v0, p0, Lorg/acra/startup/c;->d:Z

    return v0
.end method

.method public final b()Z
    .locals 1

    .line 1
    iget-boolean v0, p0, Lorg/acra/startup/c;->b:Z

    return v0
.end method

.method public final c()Z
    .locals 1

    .line 1
    iget-boolean v0, p0, Lorg/acra/startup/c;->c:Z

    return v0
.end method

.method public final d()Ljava/io/File;
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/acra/startup/c;->a:Ljava/io/File;

    return-object v0
.end method

.method public final e(Z)V
    .locals 0

    .line 1
    iput-boolean p1, p0, Lorg/acra/startup/c;->d:Z

    return-void
.end method

.method public final f(Z)V
    .locals 0

    .line 1
    iput-boolean p1, p0, Lorg/acra/startup/c;->c:Z

    return-void
.end method
