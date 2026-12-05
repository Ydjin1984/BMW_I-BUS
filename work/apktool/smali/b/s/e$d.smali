.class Lb/s/e$d;
.super Ljava/lang/Object;
.source "FragmentTransitionSupport.java"

# interfaces
.implements Lb/g/h/b$b;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lb/s/e;->w(Landroidx/fragment/app/Fragment;Ljava/lang/Object;Lb/g/h/b;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lb/s/m;

.field final synthetic b:Lb/s/e;


# direct methods
.method constructor <init>(Lb/s/e;Lb/s/m;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lb/s/e$d;->b:Lb/s/e;

    iput-object p2, p0, Lb/s/e$d;->a:Lb/s/m;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a()V
    .locals 1

    .line 1
    iget-object v0, p0, Lb/s/e$d;->a:Lb/s/m;

    invoke-virtual {v0}, Lb/s/m;->f()V

    return-void
.end method
