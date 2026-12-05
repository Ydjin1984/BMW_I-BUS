.class public abstract Lb/n/a/a;
.super Ljava/lang/Object;
.source "LoaderManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lb/n/a/a$a;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static c(Landroidx/lifecycle/k;)Lb/n/a/a;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Landroidx/lifecycle/k;",
            ":",
            "Landroidx/lifecycle/x;",
            ">(TT;)",
            "Lb/n/a/a;"
        }
    .end annotation

    .line 1
    new-instance v0, Lb/n/a/b;

    move-object v1, p0

    check-cast v1, Landroidx/lifecycle/x;

    invoke-interface {v1}, Landroidx/lifecycle/x;->m()Landroidx/lifecycle/w;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lb/n/a/b;-><init>(Landroidx/lifecycle/k;Landroidx/lifecycle/w;)V

    return-object v0
.end method


# virtual methods
.method public abstract a(I)V
.end method

.method public abstract b(Ljava/lang/String;Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end method

.method public abstract d(ILandroid/os/Bundle;Lb/n/a/a$a;)Lb/n/b/b;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<D:",
            "Ljava/lang/Object;",
            ">(I",
            "Landroid/os/Bundle;",
            "Lb/n/a/a$a<",
            "TD;>;)",
            "Lb/n/b/b<",
            "TD;>;"
        }
    .end annotation
.end method

.method public abstract e()V
.end method
