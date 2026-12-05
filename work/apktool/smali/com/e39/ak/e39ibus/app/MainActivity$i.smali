.class Lcom/e39/ak/e39ibus/app/MainActivity$i;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/MainActivity;->l0()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Lcom/e39/ak/e39ibus/app/MainActivity;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/MainActivity;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/MainActivity$i;->b:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    .line 1
    sget-object p1, Lcom/e39/ak/e39ibus/app/o1;->q0:Ljava/lang/String;

    const-wide v0, 0x2d5ee47138230125L    # 3.7913361555797195E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const-wide p1, 0x2d5ee47038230125L    # 3.7913342829091776E-90

    .line 2
    invoke-static {p1, p2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    sput-object p1, Lcom/e39/ak/e39ibus/app/o1;->q0:Ljava/lang/String;

    const-wide p1, 0x2d5ee46c38230125L    # 3.79132679222701E-90

    .line 3
    invoke-static {p1, p2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    sput-object p1, Lcom/e39/ak/e39ibus/app/o1;->r0:Ljava/lang/String;

    .line 4
    :cond_0
    sget-object p1, Lcom/e39/ak/e39ibus/app/o1;->q0:Ljava/lang/String;

    const-wide v0, 0x2d5ee46838230125L    # 3.7913193015448426E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 p1, 0x0

    .line 5
    sput-boolean p1, Lcom/e39/ak/e39ibus/app/o1;->s1:Z

    .line 6
    sput p1, Lcom/e39/ak/e39ibus/app/o1;->y2:I

    :cond_1
    const-wide p1, 0x2d5ee46438230125L    # 3.791311810862675E-90

    .line 7
    invoke-static {p1, p2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v0, Lcom/e39/ak/e39ibus/app/o1;->q0:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v0, 0x2d5ee46338230125L    # 3.791309938192133E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v0, Lcom/e39/ak/e39ibus/app/o1;->r0:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 8
    sget-object p1, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/MainActivity$i;->b:Lcom/e39/ak/e39ibus/app/MainActivity;

    const v0, 0x7f120182

    invoke-virtual {p2, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object p2

    sget-object v1, Lcom/e39/ak/e39ibus/app/o1;->r0:Ljava/lang/String;

    invoke-interface {p1, p2, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 9
    sget-object p1, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/MainActivity$i;->b:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-virtual {v1, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v0, 0x2d5ee45838230125L    # 3.7912893388161725E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    sget-object v0, Lcom/e39/ak/e39ibus/app/o1;->q0:Ljava/lang/String;

    invoke-interface {p1, p2, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 10
    sget-boolean p1, Lcom/e39/ak/e39ibus/app/UsbService;->w:Z

    if-eqz p1, :cond_2

    .line 11
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/MainActivity$i;->b:Lcom/e39/ak/e39ibus/app/MainActivity;

    const/4 p2, 0x0

    invoke-static {p2, p2, p1}, Lcom/e39/ak/e39ibus/app/t1/c;->D(Ljava/lang/String;Ljava/lang/Object;Landroid/content/Context;)V

    .line 12
    :cond_2
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/MainActivity$i;->b:Lcom/e39/ak/e39ibus/app/MainActivity;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/MainActivity;->P:Lcom/e39/ak/e39ibus/app/p2/a;

    invoke-virtual {p1}, Lcom/e39/ak/e39ibus/app/p2/a;->c()Z

    return-void
.end method
