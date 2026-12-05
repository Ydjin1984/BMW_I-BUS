.class public final synthetic Lorg/acra/data/a;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic b:Lorg/acra/collector/Collector;

.field public final synthetic c:Lorg/acra/data/c;

.field public final synthetic d:Lorg/acra/c/c;

.field public final synthetic e:Lorg/acra/data/b;


# direct methods
.method public synthetic constructor <init>(Lorg/acra/collector/Collector;Lorg/acra/data/c;Lorg/acra/c/c;Lorg/acra/data/b;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/acra/data/a;->b:Lorg/acra/collector/Collector;

    iput-object p2, p0, Lorg/acra/data/a;->c:Lorg/acra/data/c;

    iput-object p3, p0, Lorg/acra/data/a;->d:Lorg/acra/c/c;

    iput-object p4, p0, Lorg/acra/data/a;->e:Lorg/acra/data/b;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    iget-object v0, p0, Lorg/acra/data/a;->b:Lorg/acra/collector/Collector;

    iget-object v1, p0, Lorg/acra/data/a;->c:Lorg/acra/data/c;

    iget-object v2, p0, Lorg/acra/data/a;->d:Lorg/acra/c/c;

    iget-object v3, p0, Lorg/acra/data/a;->e:Lorg/acra/data/b;

    invoke-static {v0, v1, v2, v3}, Lorg/acra/data/c;->g(Lorg/acra/collector/Collector;Lorg/acra/data/c;Lorg/acra/c/c;Lorg/acra/data/b;)V

    return-void
.end method
