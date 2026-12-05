.class public abstract Le/t/d/k;
.super Le/t/d/m;
.source "MutablePropertyReference1.java"

# interfaces
.implements Le/w/d;


# direct methods
.method public constructor <init>(Ljava/lang/Object;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V
    .locals 0

    .line 1
    invoke-direct/range {p0 .. p5}, Le/t/d/m;-><init>(Ljava/lang/Object;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method


# virtual methods
.method public d()Le/w/e$a;
    .locals 1

    .line 1
    invoke-virtual {p0}, Le/t/d/q;->m()Le/w/f;

    move-result-object v0

    check-cast v0, Le/w/d;

    invoke-interface {v0}, Le/w/e;->d()Le/w/e$a;

    move-result-object v0

    return-object v0
.end method

.method public f(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-interface {p0, p1}, Le/w/e;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method protected g()Le/w/a;
    .locals 1

    .line 1
    invoke-static {p0}, Le/t/d/t;->c(Le/t/d/k;)Le/w/d;

    move-result-object v0

    return-object v0
.end method
