.class Lcom/e39/ak/e39ibus/app/b3$b;
.super Ljava/lang/Object;
.source "TimePickerFragment.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/b3;->onTimeSet(Landroid/widget/TimePicker;II)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Lcom/e39/ak/e39ibus/app/b2;

.field final synthetic c:Lcom/e39/ak/e39ibus/app/b3;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/b3;Lcom/e39/ak/e39ibus/app/b2;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/b3$b;->c:Lcom/e39/ak/e39ibus/app/b3;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/b3$b;->b:Lcom/e39/ak/e39ibus/app/b2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/b3$b;->b:Lcom/e39/ak/e39ibus/app/b2;

    invoke-virtual {v0}, Lcom/e39/ak/e39ibus/app/b2;->r()V

    const-wide/16 v0, 0x12c

    .line 2
    :try_start_0
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v2

    .line 3
    invoke-virtual {v2}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 4
    :goto_0
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/b3$b;->b:Lcom/e39/ak/e39ibus/app/b2;

    invoke-virtual {v2}, Lcom/e39/ak/e39ibus/app/b2;->n()V

    .line 5
    :try_start_1
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception v2

    .line 6
    invoke-virtual {v2}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 7
    :goto_1
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/b3$b;->b:Lcom/e39/ak/e39ibus/app/b2;

    invoke-virtual {v2}, Lcom/e39/ak/e39ibus/app/b2;->f()V

    const/4 v2, 0x1

    .line 8
    sput-boolean v2, Lcom/e39/ak/e39ibus/app/b2;->k:Z

    .line 9
    :try_start_2
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_2
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_2

    :catch_2
    move-exception v0

    .line 10
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 11
    :goto_2
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/b3$b;->b:Lcom/e39/ak/e39ibus/app/b2;

    const/4 v1, 0x6

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/e39/ak/e39ibus/app/b2;->e(IZ)[I

    move-result-object v0

    invoke-static {v0, v2}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    return-void
.end method
