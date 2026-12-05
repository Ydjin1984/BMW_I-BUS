.class public Lc/c/a/a;
.super Ljava/lang/Object;
.source "SunriseSunsetCalculator.java"


# instance fields
.field private a:Lc/c/a/d/a;

.field private b:Lc/c/a/c/a;


# direct methods
.method public constructor <init>(Lc/c/a/d/a;Ljava/util/TimeZone;)V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Lc/c/a/a;->a:Lc/c/a/d/a;

    .line 3
    new-instance v0, Lc/c/a/c/a;

    invoke-direct {v0, p1, p2}, Lc/c/a/c/a;-><init>(Lc/c/a/d/a;Ljava/util/TimeZone;)V

    iput-object v0, p0, Lc/c/a/a;->b:Lc/c/a/c/a;

    return-void
.end method


# virtual methods
.method public a(Ljava/util/Calendar;)Ljava/lang/String;
    .locals 2

    .line 1
    iget-object v0, p0, Lc/c/a/a;->b:Lc/c/a/c/a;

    sget-object v1, Lc/c/a/b;->d:Lc/c/a/b;

    invoke-virtual {v0, v1, p1}, Lc/c/a/c/a;->c(Lc/c/a/b;Ljava/util/Calendar;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public b(Ljava/util/Calendar;)Ljava/lang/String;
    .locals 2

    .line 1
    iget-object v0, p0, Lc/c/a/a;->b:Lc/c/a/c/a;

    sget-object v1, Lc/c/a/b;->d:Lc/c/a/b;

    invoke-virtual {v0, v1, p1}, Lc/c/a/c/a;->d(Lc/c/a/b;Ljava/util/Calendar;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method
