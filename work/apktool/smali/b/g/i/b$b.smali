.class Lb/g/i/b$b;
.super Ljava/lang/Object;
.source "CallbackWithHandler.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lb/g/i/b;->a(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Lb/g/i/g$c;

.field final synthetic c:I

.field final synthetic d:Lb/g/i/b;


# direct methods
.method constructor <init>(Lb/g/i/b;Lb/g/i/g$c;I)V
    .locals 0

    .line 1
    iput-object p1, p0, Lb/g/i/b$b;->d:Lb/g/i/b;

    iput-object p2, p0, Lb/g/i/b$b;->b:Lb/g/i/g$c;

    iput p3, p0, Lb/g/i/b$b;->c:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 1
    iget-object v0, p0, Lb/g/i/b$b;->b:Lb/g/i/g$c;

    iget v1, p0, Lb/g/i/b$b;->c:I

    invoke-virtual {v0, v1}, Lb/g/i/g$c;->a(I)V

    return-void
.end method
