.class Lb/g/i/b$a;
.super Ljava/lang/Object;
.source "CallbackWithHandler.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lb/g/i/b;->c(Landroid/graphics/Typeface;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Lb/g/i/g$c;

.field final synthetic c:Landroid/graphics/Typeface;

.field final synthetic d:Lb/g/i/b;


# direct methods
.method constructor <init>(Lb/g/i/b;Lb/g/i/g$c;Landroid/graphics/Typeface;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lb/g/i/b$a;->d:Lb/g/i/b;

    iput-object p2, p0, Lb/g/i/b$a;->b:Lb/g/i/g$c;

    iput-object p3, p0, Lb/g/i/b$a;->c:Landroid/graphics/Typeface;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 1
    iget-object v0, p0, Lb/g/i/b$a;->b:Lb/g/i/g$c;

    iget-object v1, p0, Lb/g/i/b$a;->c:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Lb/g/i/g$c;->b(Landroid/graphics/Typeface;)V

    return-void
.end method
