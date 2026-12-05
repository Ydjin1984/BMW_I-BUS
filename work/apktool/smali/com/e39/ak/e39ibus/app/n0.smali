.class public final synthetic Lcom/e39/ak/e39ibus/app/n0;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic b:Lcom/e39/ak/e39ibus/app/u2;

.field public final synthetic c:Z

.field public final synthetic d:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

.field public final synthetic e:F


# direct methods
.method public synthetic constructor <init>(Lcom/e39/ak/e39ibus/app/u2;ZLcom/github/anastr/speedviewlib/PointerSpeedometer;F)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/n0;->b:Lcom/e39/ak/e39ibus/app/u2;

    iput-boolean p2, p0, Lcom/e39/ak/e39ibus/app/n0;->c:Z

    iput-object p3, p0, Lcom/e39/ak/e39ibus/app/n0;->d:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    iput p4, p0, Lcom/e39/ak/e39ibus/app/n0;->e:F

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/n0;->b:Lcom/e39/ak/e39ibus/app/u2;

    iget-boolean v1, p0, Lcom/e39/ak/e39ibus/app/n0;->c:Z

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/n0;->d:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    iget v3, p0, Lcom/e39/ak/e39ibus/app/n0;->e:F

    invoke-static {v0, v1, v2, v3}, Lcom/e39/ak/e39ibus/app/u2;->X2(Lcom/e39/ak/e39ibus/app/u2;ZLcom/github/anastr/speedviewlib/PointerSpeedometer;F)V

    return-void
.end method
