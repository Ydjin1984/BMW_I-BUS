.class Lb/g/i/b;
.super Ljava/lang/Object;
.source "CallbackWithHandler.java"


# instance fields
.field private final a:Lb/g/i/g$c;

.field private final b:Landroid/os/Handler;


# direct methods
.method constructor <init>(Lb/g/i/g$c;Landroid/os/Handler;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Lb/g/i/b;->a:Lb/g/i/g$c;

    .line 3
    iput-object p2, p0, Lb/g/i/b;->b:Landroid/os/Handler;

    return-void
.end method

.method private a(I)V
    .locals 3

    .line 1
    iget-object v0, p0, Lb/g/i/b;->a:Lb/g/i/g$c;

    .line 2
    iget-object v1, p0, Lb/g/i/b;->b:Landroid/os/Handler;

    new-instance v2, Lb/g/i/b$b;

    invoke-direct {v2, p0, v0, p1}, Lb/g/i/b$b;-><init>(Lb/g/i/b;Lb/g/i/g$c;I)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private c(Landroid/graphics/Typeface;)V
    .locals 3

    .line 1
    iget-object v0, p0, Lb/g/i/b;->a:Lb/g/i/g$c;

    .line 2
    iget-object v1, p0, Lb/g/i/b;->b:Landroid/os/Handler;

    new-instance v2, Lb/g/i/b$a;

    invoke-direct {v2, p0, v0, p1}, Lb/g/i/b$a;-><init>(Lb/g/i/b;Lb/g/i/g$c;Landroid/graphics/Typeface;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method


# virtual methods
.method b(Lb/g/i/f$e;)V
    .locals 1

    .line 1
    invoke-virtual {p1}, Lb/g/i/f$e;->a()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2
    iget-object p1, p1, Lb/g/i/f$e;->a:Landroid/graphics/Typeface;

    invoke-direct {p0, p1}, Lb/g/i/b;->c(Landroid/graphics/Typeface;)V

    goto :goto_0

    .line 3
    :cond_0
    iget p1, p1, Lb/g/i/f$e;->b:I

    invoke-direct {p0, p1}, Lb/g/i/b;->a(I)V

    :goto_0
    return-void
.end method
