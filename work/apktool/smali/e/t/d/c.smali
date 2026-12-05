.class public abstract Le/t/d/c;
.super Ljava/lang/Object;
.source "CallableReference.java"

# interfaces
.implements Le/w/a;
.implements Ljava/io/Serializable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Le/t/d/c$a;
    }
.end annotation


# static fields
.field public static final b:Ljava/lang/Object;


# instance fields
.field private transient c:Le/w/a;

.field protected final d:Ljava/lang/Object;

.field private final e:Ljava/lang/Class;

.field private final f:Ljava/lang/String;

.field private final g:Ljava/lang/String;

.field private final h:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1
    invoke-static {}, Le/t/d/c$a;->a()Le/t/d/c$a;

    move-result-object v0

    sput-object v0, Le/t/d/c;->b:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 1
    sget-object v0, Le/t/d/c;->b:Ljava/lang/Object;

    invoke-direct {p0, v0}, Le/t/d/c;-><init>(Ljava/lang/Object;)V

    return-void
.end method

.method protected constructor <init>(Ljava/lang/Object;)V
    .locals 6

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    .line 2
    invoke-direct/range {v0 .. v5}, Le/t/d/c;-><init>(Ljava/lang/Object;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;Z)V

    return-void
.end method

.method protected constructor <init>(Ljava/lang/Object;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 0

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    iput-object p1, p0, Le/t/d/c;->d:Ljava/lang/Object;

    .line 5
    iput-object p2, p0, Le/t/d/c;->e:Ljava/lang/Class;

    .line 6
    iput-object p3, p0, Le/t/d/c;->f:Ljava/lang/String;

    .line 7
    iput-object p4, p0, Le/t/d/c;->g:Ljava/lang/String;

    .line 8
    iput-boolean p5, p0, Le/t/d/c;->h:Z

    return-void
.end method


# virtual methods
.method public c()Le/w/a;
    .locals 1

    .line 1
    iget-object v0, p0, Le/t/d/c;->c:Le/w/a;

    if-nez v0, :cond_0

    .line 2
    invoke-virtual {p0}, Le/t/d/c;->g()Le/w/a;

    move-result-object v0

    .line 3
    iput-object v0, p0, Le/t/d/c;->c:Le/w/a;

    :cond_0
    return-object v0
.end method

.method protected abstract g()Le/w/a;
.end method

.method public h()Ljava/lang/Object;
    .locals 1

    .line 1
    iget-object v0, p0, Le/t/d/c;->d:Ljava/lang/Object;

    return-object v0
.end method

.method public i()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Le/t/d/c;->f:Ljava/lang/String;

    return-object v0
.end method

.method public j()Le/w/c;
    .locals 2

    .line 1
    iget-object v0, p0, Le/t/d/c;->e:Ljava/lang/Class;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    iget-boolean v1, p0, Le/t/d/c;->h:Z

    if-eqz v1, :cond_1

    invoke-static {v0}, Le/t/d/t;->b(Ljava/lang/Class;)Le/w/c;

    move-result-object v0

    goto :goto_0

    :cond_1
    invoke-static {v0}, Le/t/d/t;->a(Ljava/lang/Class;)Le/w/b;

    move-result-object v0

    :goto_0
    return-object v0
.end method

.method protected k()Le/w/a;
    .locals 1

    .line 1
    invoke-virtual {p0}, Le/t/d/c;->c()Le/w/a;

    move-result-object v0

    if-eq v0, p0, :cond_0

    return-object v0

    .line 2
    :cond_0
    new-instance v0, Le/t/b;

    invoke-direct {v0}, Le/t/b;-><init>()V

    throw v0
.end method

.method public l()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Le/t/d/c;->g:Ljava/lang/String;

    return-object v0
.end method
