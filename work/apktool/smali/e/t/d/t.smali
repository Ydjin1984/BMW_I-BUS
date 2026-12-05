.class public Le/t/d/t;
.super Ljava/lang/Object;
.source "Reflection.java"


# static fields
.field private static final a:Le/t/d/u;

.field private static final b:[Le/w/b;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const/4 v0, 0x0

    :try_start_0
    const-string v1, "kotlin.reflect.jvm.internal.ReflectionFactoryImpl"

    .line 1
    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 2
    invoke-virtual {v1}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Le/t/d/u;
    :try_end_0
    .catch Ljava/lang/ClassCastException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/InstantiationException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_0

    move-object v0, v1

    goto :goto_0

    :catch_0
    nop

    :goto_0
    if-eqz v0, :cond_0

    goto :goto_1

    .line 3
    :cond_0
    new-instance v0, Le/t/d/u;

    invoke-direct {v0}, Le/t/d/u;-><init>()V

    :goto_1
    sput-object v0, Le/t/d/t;->a:Le/t/d/u;

    const/4 v0, 0x0

    new-array v0, v0, [Le/w/b;

    .line 4
    sput-object v0, Le/t/d/t;->b:[Le/w/b;

    return-void
.end method

.method public static a(Ljava/lang/Class;)Le/w/b;
    .locals 1

    .line 1
    sget-object v0, Le/t/d/t;->a:Le/t/d/u;

    invoke-virtual {v0, p0}, Le/t/d/u;->a(Ljava/lang/Class;)Le/w/b;

    move-result-object p0

    return-object p0
.end method

.method public static b(Ljava/lang/Class;)Le/w/c;
    .locals 2

    .line 1
    sget-object v0, Le/t/d/t;->a:Le/t/d/u;

    const-string v1, ""

    invoke-virtual {v0, p0, v1}, Le/t/d/u;->b(Ljava/lang/Class;Ljava/lang/String;)Le/w/c;

    move-result-object p0

    return-object p0
.end method

.method public static c(Le/t/d/k;)Le/w/d;
    .locals 1

    .line 1
    sget-object v0, Le/t/d/t;->a:Le/t/d/u;

    invoke-virtual {v0, p0}, Le/t/d/u;->c(Le/t/d/k;)Le/w/d;

    move-result-object p0

    return-object p0
.end method

.method public static d(Le/t/d/o;)Le/w/e;
    .locals 1

    .line 1
    sget-object v0, Le/t/d/t;->a:Le/t/d/u;

    invoke-virtual {v0, p0}, Le/t/d/u;->d(Le/t/d/o;)Le/w/e;

    move-result-object p0

    return-object p0
.end method

.method public static e(Le/t/d/j;)Ljava/lang/String;
    .locals 1

    .line 1
    sget-object v0, Le/t/d/t;->a:Le/t/d/u;

    invoke-virtual {v0, p0}, Le/t/d/u;->f(Le/t/d/j;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
