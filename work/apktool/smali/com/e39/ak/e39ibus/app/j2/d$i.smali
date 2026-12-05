.class final Lcom/e39/ak/e39ibus/app/j2/d$i;
.super Landroid/os/AsyncTask;
.source "OBDFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/e39/ak/e39ibus/app/j2/d;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "i"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask<",
        "Ljava/lang/String;",
        "Ljava/lang/String;",
        "[",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic a:Lcom/e39/ak/e39ibus/app/j2/d;


# direct methods
.method private constructor <init>(Lcom/e39/ak/e39ibus/app/j2/d;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/d$i;->a:Lcom/e39/ak/e39ibus/app/j2/d;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/e39/ak/e39ibus/app/j2/d;Lcom/e39/ak/e39ibus/app/j2/d$a;)V
    .locals 0

    .line 2
    invoke-direct {p0, p1}, Lcom/e39/ak/e39ibus/app/j2/d$i;-><init>(Lcom/e39/ak/e39ibus/app/j2/d;)V

    return-void
.end method


# virtual methods
.method protected varargs a([Ljava/lang/String;)[Ljava/lang/String;
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/d$i;->a:Lcom/e39/ak/e39ibus/app/j2/d;

    const/4 v1, 0x0

    aget-object p1, p1, v1

    invoke-static {v0, p1}, Lcom/e39/ak/e39ibus/app/j2/d;->X1(Lcom/e39/ak/e39ibus/app/j2/d;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method protected b([Ljava/lang/String;)V
    .locals 1

    .line 1
    invoke-super {p0, p1}, Landroid/os/AsyncTask;->onPostExecute(Ljava/lang/Object;)V

    .line 2
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/d$i;->a:Lcom/e39/ak/e39ibus/app/j2/d;

    invoke-virtual {v0, p1}, Lcom/e39/ak/e39ibus/app/j2/d;->c2([Ljava/lang/String;)V

    return-void
.end method

.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, [Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/e39/ak/e39ibus/app/j2/d$i;->a([Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .line 1
    check-cast p1, [Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/e39/ak/e39ibus/app/j2/d$i;->b([Ljava/lang/String;)V

    return-void
.end method
