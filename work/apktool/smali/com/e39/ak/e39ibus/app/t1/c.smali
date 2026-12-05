.class public Lcom/e39/ak/e39ibus/app/t1/c;
.super Ljava/lang/Object;
.source "V7ReslerCommands.java"


# static fields
.field public static a:Z = false

.field public static b:Ljava/lang/String;

.field public static c:Ljava/lang/String;

.field public static d:Ljava/lang/String;

.field public static e:Ljava/lang/String;

.field public static f:Z

.field public static g:Z

.field public static h:Z

.field public static i:Landroid/content/Context;

.field public static j:Landroid/content/SharedPreferences;

.field static k:Z


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const-wide v0, 0x2d5ed4ca38230125L    # 3.783832364718419E-90

    .line 1
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/e39/ak/e39ibus/app/t1/c;->b:Ljava/lang/String;

    const-wide v0, 0x2d5ed4c538230125L    # 3.7838230013657094E-90

    .line 2
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/e39/ak/e39ibus/app/t1/c;->c:Ljava/lang/String;

    const-wide v0, 0x2d5ed4c438230125L    # 3.7838211286951675E-90

    .line 3
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/e39/ak/e39ibus/app/t1/c;->d:Ljava/lang/String;

    const-wide v0, 0x2d5ed4c738230125L    # 3.783826746706793E-90

    .line 4
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/e39/ak/e39ibus/app/t1/c;->e:Ljava/lang/String;

    const/4 v0, 0x0

    .line 5
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/t1/c;->f:Z

    .line 6
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/t1/c;->g:Z

    .line 7
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/t1/c;->h:Z

    .line 8
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/t1/c;->k:Z

    return-void
.end method

.method public static A(I)V
    .locals 5

    const/4 v0, 0x6

    new-array v0, v0, [I

    const/16 v1, 0xab

    const/4 v2, 0x0

    aput v1, v0, v2

    const/4 v1, 0x1

    const/4 v3, 0x4

    aput v3, v0, v1

    const/4 v1, 0x2

    const/16 v4, 0xaa

    aput v4, v0, v1

    const/4 v1, 0x3

    const/16 v4, 0x31

    aput v4, v0, v1

    aput p0, v0, v3

    const/4 p0, 0x5

    aput v2, v0, p0

    .line 1
    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/o1;->l0([I)[I

    move-result-object p0

    invoke-static {p0, v2}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    return-void
.end method

.method public static B(II)V
    .locals 5

    const/4 v0, 0x7

    new-array v0, v0, [I

    const/16 v1, 0xab

    const/4 v2, 0x0

    aput v1, v0, v2

    const/4 v1, 0x1

    const/4 v3, 0x5

    aput v3, v0, v1

    const/4 v1, 0x2

    const/16 v4, 0xaa

    aput v4, v0, v1

    const/4 v1, 0x3

    const/16 v4, 0xd1

    aput v4, v0, v1

    const/4 v1, 0x4

    aput p0, v0, v1

    aput p1, v0, v3

    const/4 p0, 0x6

    aput v2, v0, p0

    .line 1
    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/o1;->l0([I)[I

    move-result-object p0

    invoke-static {p0, v2}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    return-void
.end method

.method public static C(Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;ZZZZZZ)V
    .locals 5

    const-wide v0, 0x2d5ed55538230125L    # 3.7840926659237397E-90

    .line 1
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_1

    const/4 v1, 0x1

    :cond_0
    const/4 v2, 0x0

    goto :goto_0

    :cond_1
    const-wide v3, 0x2d5ed55738230125L    # 3.7840964112648234E-90

    .line 2
    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_0

    :cond_2
    const-wide v3, 0x2d5ed55138230125L    # 3.784085175241572E-90

    .line 3
    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 v1, 0x1

    .line 4
    :goto_0
    invoke-static/range {p3 .. p9}, Lcom/e39/ak/e39ibus/app/t1/c;->F(Ljava/lang/String;ZZZZZZ)I

    move-result p7

    sget-object p1, Lcom/e39/ak/e39ibus/app/t1/c;->j:Landroid/content/SharedPreferences;

    const p3, 0x7f1201a9

    .line 5
    invoke-static {p3}, Lcom/e39/ak/e39ibus/app/t1/c;->x(I)Ljava/lang/String;

    move-result-object p3

    const-wide p4, 0x2d5ed55338230125L    # 3.784088920582656E-90

    invoke-static {p4, p5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p4

    invoke-interface {p1, p3, p4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p8

    sget-object p1, Lcom/e39/ak/e39ibus/app/t1/c;->j:Landroid/content/SharedPreferences;

    const p3, 0x7f1201aa

    invoke-static {p3}, Lcom/e39/ak/e39ibus/app/t1/c;->x(I)Ljava/lang/String;

    move-result-object p3

    const-wide p4, 0x2d5ed54938230125L    # 3.784070193877237E-90

    invoke-static {p4, p5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p4

    invoke-interface {p1, p3, p4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p9

    move-object p3, p0

    move p4, v1

    move p5, v2

    move p6, p2

    .line 6
    invoke-static/range {p3 .. p9}, Lcom/e39/ak/e39ibus/app/t1/c;->N(Ljava/lang/String;ZZZILjava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static D(Ljava/lang/String;Ljava/lang/Object;Landroid/content/Context;)V
    .locals 12

    .line 1
    sput-object p2, Lcom/e39/ak/e39ibus/app/t1/c;->i:Landroid/content/Context;

    .line 2
    invoke-static {p2}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p2

    sput-object p2, Lcom/e39/ak/e39ibus/app/t1/c;->j:Landroid/content/SharedPreferences;

    const p2, 0x7f12020b

    .line 3
    invoke-static {p2}, Lcom/e39/ak/e39ibus/app/t1/c;->x(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 4
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    goto :goto_0

    .line 5
    :cond_0
    sget-object v0, Lcom/e39/ak/e39ibus/app/t1/c;->j:Landroid/content/SharedPreferences;

    invoke-static {p2}, Lcom/e39/ak/e39ibus/app/t1/c;->x(I)Ljava/lang/String;

    move-result-object p2

    const-wide v1, 0x2d5ed68438230125L    # 3.7846600850979284E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, p2, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    :goto_0
    move-object v3, p2

    const p2, 0x7f12020e

    .line 6
    invoke-static {p2}, Lcom/e39/ak/e39ibus/app/t1/c;->x(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 7
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result p2

    goto :goto_1

    .line 8
    :cond_1
    sget-object v0, Lcom/e39/ak/e39ibus/app/t1/c;->j:Landroid/content/SharedPreferences;

    invoke-static {p2}, Lcom/e39/ak/e39ibus/app/t1/c;->x(I)Ljava/lang/String;

    move-result-object p2

    invoke-interface {v0, p2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p2

    :goto_1
    move v4, p2

    const p2, 0x7f12021d

    .line 9
    invoke-static {p2}, Lcom/e39/ak/e39ibus/app/t1/c;->x(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 10
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result p2

    goto :goto_2

    .line 11
    :cond_2
    sget-object v0, Lcom/e39/ak/e39ibus/app/t1/c;->j:Landroid/content/SharedPreferences;

    invoke-static {p2}, Lcom/e39/ak/e39ibus/app/t1/c;->x(I)Ljava/lang/String;

    move-result-object p2

    invoke-interface {v0, p2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p2

    :goto_2
    move v5, p2

    const p2, 0x7f12020d

    .line 12
    invoke-static {p2}, Lcom/e39/ak/e39ibus/app/t1/c;->x(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 13
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result p2

    goto :goto_3

    .line 14
    :cond_3
    sget-object v0, Lcom/e39/ak/e39ibus/app/t1/c;->j:Landroid/content/SharedPreferences;

    invoke-static {p2}, Lcom/e39/ak/e39ibus/app/t1/c;->x(I)Ljava/lang/String;

    move-result-object p2

    invoke-interface {v0, p2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p2

    :goto_3
    move v6, p2

    const p2, 0x7f12018c

    .line 15
    invoke-static {p2}, Lcom/e39/ak/e39ibus/app/t1/c;->x(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 16
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result p2

    goto :goto_4

    .line 17
    :cond_4
    sget-object v0, Lcom/e39/ak/e39ibus/app/t1/c;->j:Landroid/content/SharedPreferences;

    invoke-static {p2}, Lcom/e39/ak/e39ibus/app/t1/c;->x(I)Ljava/lang/String;

    move-result-object p2

    invoke-interface {v0, p2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p2

    :goto_4
    move v7, p2

    const p2, 0x7f120193

    .line 18
    invoke-static {p2}, Lcom/e39/ak/e39ibus/app/t1/c;->x(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 19
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result p2

    goto :goto_5

    .line 20
    :cond_5
    sget-object v0, Lcom/e39/ak/e39ibus/app/t1/c;->j:Landroid/content/SharedPreferences;

    invoke-static {p2}, Lcom/e39/ak/e39ibus/app/t1/c;->x(I)Ljava/lang/String;

    move-result-object p2

    invoke-interface {v0, p2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p2

    :goto_5
    move v8, p2

    const p2, 0x7f1201f5

    .line 21
    invoke-static {p2}, Lcom/e39/ak/e39ibus/app/t1/c;->x(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 22
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result p2

    goto :goto_6

    .line 23
    :cond_6
    sget-object v0, Lcom/e39/ak/e39ibus/app/t1/c;->j:Landroid/content/SharedPreferences;

    invoke-static {p2}, Lcom/e39/ak/e39ibus/app/t1/c;->x(I)Ljava/lang/String;

    move-result-object p2

    invoke-interface {v0, p2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p2

    :goto_6
    move v9, p2

    .line 24
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const v0, 0x7f120182

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/t1/c;->x(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v10, 0x2d5ed68638230125L    # 3.784663830439012E-90

    invoke-static {v10, v11}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_7

    .line 25
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    goto :goto_7

    .line 26
    :cond_7
    sget-object p2, Lcom/e39/ak/e39ibus/app/t1/c;->j:Landroid/content/SharedPreferences;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/t1/c;->x(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v10, 0x2d5ed57d38230125L    # 3.7841675727454148E-90

    invoke-static {v10, v11}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-wide v10, 0x2d5ed57838230125L    # 3.7841582093927054E-90

    invoke-static {v10, v11}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-interface {p2, v0, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    :goto_7
    move-object v0, p2

    const p2, 0x7f12017d

    .line 27
    invoke-static {p2}, Lcom/e39/ak/e39ibus/app/t1/c;->x(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_8

    .line 28
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    goto :goto_8

    .line 29
    :cond_8
    sget-object v2, Lcom/e39/ak/e39ibus/app/t1/c;->j:Landroid/content/SharedPreferences;

    invoke-static {p2}, Lcom/e39/ak/e39ibus/app/t1/c;->x(I)Ljava/lang/String;

    move-result-object p2

    const-wide v10, 0x2d5ed57438230125L    # 3.784150718710538E-90

    invoke-static {v10, v11}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v10

    invoke-interface {v2, p2, v10}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    :goto_8
    const v2, 0x7f1201e9

    .line 30
    invoke-static {v2}, Lcom/e39/ak/e39ibus/app/t1/c;->x(I)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_9

    .line 31
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result p0

    goto :goto_9

    .line 32
    :cond_9
    sget-object p0, Lcom/e39/ak/e39ibus/app/t1/c;->j:Landroid/content/SharedPreferences;

    invoke-static {v2}, Lcom/e39/ak/e39ibus/app/t1/c;->x(I)Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    :goto_9
    move v2, p0

    move-object v1, p2

    .line 33
    invoke-static/range {v0 .. v9}, Lcom/e39/ak/e39ibus/app/t1/c;->C(Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;ZZZZZZ)V

    return-void
.end method

.method public static E(Ljava/lang/String;Ljava/lang/String;)[I
    .locals 12

    const/4 v0, 0x4

    new-array v0, v0, [I

    const-wide v1, 0x2d5ed03538230125L    # 3.781635722172797E-90

    .line 1
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    const-wide v1, 0x2d5ed03738230125L    # 3.781639467513881E-90

    .line 2
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x0

    .line 3
    aget-object v2, p0, v1

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    .line 4
    aget-object v3, p1, v1

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    const/4 v4, 0x1

    .line 5
    aget-object p0, p0, v4

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    .line 6
    aget-object p1, p1, v4

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    mul-int/lit8 v5, v2, 0x3c

    add-int/2addr v5, p0

    mul-int/lit8 v6, v3, 0x3c

    add-int/2addr v6, p1

    if-le v5, v6, :cond_0

    const/4 v5, 0x1

    goto :goto_0

    :cond_0
    const/4 v5, 0x0

    .line 7
    :goto_0
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v6

    const/16 v7, 0xb

    .line 8
    invoke-virtual {v6, v7, v2}, Ljava/util/Calendar;->set(II)V

    const/16 v2, 0xc

    .line 9
    invoke-virtual {v6, v2, p0}, Ljava/util/Calendar;->set(II)V

    const-wide v8, 0x2d5ed03138230125L    # 3.7816282314906297E-90

    .line 10
    invoke-static {v8, v9}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Calendar;->getInstance(Ljava/util/TimeZone;)Ljava/util/Calendar;

    move-result-object p0

    .line 11
    invoke-virtual {v6}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v8

    invoke-virtual {p0, v8, v9}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 12
    invoke-virtual {p0, v7}, Ljava/util/Calendar;->get(I)I

    move-result v6

    .line 13
    invoke-virtual {p0, v2}, Ljava/util/Calendar;->get(I)I

    move-result v8

    .line 14
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v9

    .line 15
    invoke-virtual {v9, v7, v3}, Ljava/util/Calendar;->set(II)V

    .line 16
    invoke-virtual {v9, v2, p1}, Ljava/util/Calendar;->set(II)V

    if-eqz v5, :cond_1

    .line 17
    invoke-virtual {v9}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v2

    const-wide/32 v10, 0x5265c00

    add-long/2addr v2, v10

    invoke-virtual {v9, v2, v3}, Ljava/util/Calendar;->setTimeInMillis(J)V

    :cond_1
    const-wide v2, 0x2d5ed02d38230125L    # 3.781620740808462E-90

    .line 18
    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object p1

    invoke-static {p1}, Ljava/util/Calendar;->getInstance(Ljava/util/TimeZone;)Ljava/util/Calendar;

    move-result-object p1

    .line 19
    invoke-virtual {v9}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v2

    invoke-virtual {p1, v2, v3}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 20
    invoke-virtual {p1}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v2

    invoke-virtual {p0}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide p0

    sub-long/2addr v2, p0

    long-to-int p0, v2

    div-int/lit16 p0, p0, 0x3e8

    div-int/lit8 p0, p0, 0x3c

    if-gez p0, :cond_2

    mul-int/lit8 p0, p0, -0x1

    .line 21
    :cond_2
    sget-object p1, Lcom/e39/ak/e39ibus/app/t1/c;->j:Landroid/content/SharedPreferences;

    sget-object v2, Lcom/e39/ak/e39ibus/app/t1/c;->i:Landroid/content/Context;

    const v3, 0x7f120189

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-interface {p1, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_3

    const/4 p0, 0x0

    :goto_1
    const/4 v6, 0x0

    const/4 v8, 0x0

    goto :goto_2

    .line 22
    :cond_3
    sget-object p1, Lcom/e39/ak/e39ibus/app/t1/c;->j:Landroid/content/SharedPreferences;

    sget-object v2, Lcom/e39/ak/e39ibus/app/t1/c;->i:Landroid/content/Context;

    const v3, 0x7f12018a

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-interface {p1, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_4

    const/16 p0, 0x5a0

    goto :goto_1

    :cond_4
    :goto_2
    aput v6, v0, v1

    aput v8, v0, v4

    const/4 p1, 0x2

    shr-int/lit8 v2, p0, 0x8

    and-int/lit16 v2, v2, 0xff

    aput v2, v0, p1

    const/4 p1, 0x3

    shr-int/2addr p0, v1

    and-int/lit16 p0, p0, 0xff

    aput p0, v0, p1

    return-object v0
.end method

.method public static F(Ljava/lang/String;ZZZZZZ)I
    .locals 2

    const-wide v0, 0x2d5ed55938230125L    # 3.784100156605907E-90

    .line 1
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const-wide v0, 0x2d5ed55b38230125L    # 3.784103901946991E-90

    .line 2
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 p0, 0x2

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    :goto_0
    if-eqz p1, :cond_2

    or-int/lit8 p0, p0, 0x4

    :cond_2
    if-eqz p2, :cond_3

    or-int/lit8 p0, p0, 0x8

    :cond_3
    if-eqz p3, :cond_4

    or-int/lit8 p0, p0, 0x10

    :cond_4
    if-eqz p4, :cond_5

    or-int/lit8 p0, p0, 0x20

    :cond_5
    if-eqz p5, :cond_6

    or-int/lit8 p0, p0, 0x40

    :cond_6
    if-eqz p6, :cond_7

    or-int/lit16 p0, p0, 0x80

    :cond_7
    return p0
.end method

.method public static G(DD)V
    .locals 6

    double-to-float p2, p2

    double-to-float p0, p0

    .line 1
    invoke-static {p0}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result p0

    .line 2
    invoke-static {p2}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result p1

    const/4 p2, 0x4

    .line 3
    invoke-static {p2}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object p3

    invoke-virtual {p3, p0}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p0

    .line 4
    invoke-static {p2}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object p3

    invoke-virtual {p3, p1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p1

    const/16 p3, 0xd

    new-array p3, p3, [I

    const/16 v0, 0xab

    const/4 v1, 0x0

    aput v0, p3, v1

    const/4 v0, 0x1

    const/16 v2, 0xb

    aput v2, p3, v0

    const/16 v3, 0xaa

    const/4 v4, 0x2

    aput v3, p3, v4

    const/16 v3, 0x20

    const/4 v5, 0x3

    aput v3, p3, v5

    .line 5
    aget-byte v3, p1, v5

    aput v3, p3, p2

    aget-byte p2, p1, v4

    const/4 v3, 0x5

    aput p2, p3, v3

    aget-byte p2, p1, v0

    const/4 v3, 0x6

    aput p2, p3, v3

    aget-byte p1, p1, v1

    const/4 p2, 0x7

    aput p1, p3, p2

    aget-byte p1, p0, v5

    const/16 p2, 0x8

    aput p1, p3, p2

    aget-byte p1, p0, v4

    const/16 p2, 0x9

    aput p1, p3, p2

    aget-byte p1, p0, v0

    const/16 p2, 0xa

    aput p1, p3, p2

    aget-byte p0, p0, v1

    aput p0, p3, v2

    const/16 p0, 0xc

    aput v1, p3, p0

    .line 6
    invoke-static {p3}, Lcom/e39/ak/e39ibus/app/o1;->l0([I)[I

    move-result-object p0

    invoke-static {p0, v1}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    return-void
.end method

.method public static H(III)V
    .locals 5

    const/16 v0, 0x8

    new-array v0, v0, [I

    const/16 v1, 0xab

    const/4 v2, 0x0

    aput v1, v0, v2

    const/4 v1, 0x1

    const/4 v3, 0x6

    aput v3, v0, v1

    const/4 v1, 0x2

    const/16 v4, 0xaa

    aput v4, v0, v1

    const/4 v1, 0x3

    const/16 v4, 0x2c

    aput v4, v0, v1

    const/4 v1, 0x4

    aput p0, v0, v1

    const/4 p0, 0x5

    aput p1, v0, p0

    aput p2, v0, v3

    const/4 p0, 0x7

    aput v2, v0, p0

    .line 1
    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/o1;->l0([I)[I

    move-result-object p0

    invoke-static {p0, v2}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    return-void
.end method

.method public static I(I)V
    .locals 5

    const/4 v0, 0x6

    new-array v0, v0, [I

    const/16 v1, 0xab

    const/4 v2, 0x0

    aput v1, v0, v2

    const/4 v1, 0x1

    const/4 v3, 0x4

    aput v3, v0, v1

    const/4 v1, 0x2

    const/16 v4, 0xaa

    aput v4, v0, v1

    const/4 v1, 0x3

    const/16 v4, 0xf0

    aput v4, v0, v1

    aput p0, v0, v3

    const/4 p0, 0x5

    aput v2, v0, p0

    .line 1
    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/o1;->l0([I)[I

    move-result-object p0

    invoke-static {p0, v2}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    return-void
.end method

.method public static J()V
    .locals 11

    .line 1
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    const-wide v0, 0x2d5ed0eb38230125L    # 3.781976548211419E-90

    .line 2
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Calendar;->getInstance(Ljava/util/TimeZone;)Ljava/util/Calendar;

    move-result-object v0

    .line 3
    invoke-virtual {v0}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v0

    const-wide/16 v2, 0x3e8

    div-long/2addr v0, v2

    const/4 v2, 0x4

    new-array v3, v2, [I

    .line 4
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object v4

    .line 5
    new-instance v5, Ljava/text/SimpleDateFormat;

    const-wide v6, 0x2d5ed0e738230125L    # 3.7819690575292513E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v6}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    .line 6
    invoke-virtual {v5, v4}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v4

    const-wide v5, 0x2d5ed0cd38230125L    # 3.7819203680951625E-90

    .line 7
    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v7, 0x2d5ed0c138230125L    # 3.78189789604866E-90

    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v5, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v4, 0x0

    shr-long v5, v0, v4

    long-to-int v6, v5

    and-int/lit16 v5, v6, 0xff

    const/4 v6, 0x3

    aput v5, v3, v6

    const/16 v5, 0x8

    shr-long v7, v0, v5

    long-to-int v8, v7

    and-int/lit16 v7, v8, 0xff

    const/4 v8, 0x2

    aput v7, v3, v8

    const/16 v7, 0x10

    shr-long v9, v0, v7

    long-to-int v7, v9

    and-int/lit16 v7, v7, 0xff

    const/4 v9, 0x1

    aput v7, v3, v9

    const/16 v7, 0x18

    shr-long/2addr v0, v7

    long-to-int v1, v0

    and-int/lit16 v0, v1, 0xff

    aput v0, v3, v4

    const/16 v0, 0x9

    new-array v0, v0, [I

    const/16 v1, 0xab

    aput v1, v0, v4

    const/4 v1, 0x7

    aput v1, v0, v9

    const/16 v7, 0xaa

    aput v7, v0, v8

    const/16 v7, 0xe2

    aput v7, v0, v6

    .line 8
    aget v7, v3, v4

    aput v7, v0, v2

    aget v2, v3, v9

    const/4 v7, 0x5

    aput v2, v0, v7

    aget v2, v3, v8

    const/4 v7, 0x6

    aput v2, v0, v7

    aget v2, v3, v6

    aput v2, v0, v1

    aput v4, v0, v5

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/o1;->l0([I)[I

    move-result-object v0

    invoke-static {v0, v4}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    return-void
.end method

.method public static K(Z)V
    .locals 0

    .line 1
    sput-boolean p0, Lcom/e39/ak/e39ibus/app/UsbService;->w:Z

    .line 2
    sput-boolean p0, Lcom/e39/ak/e39ibus/app/t1/c;->a:Z

    return-void
.end method

.method public static L(ILandroid/content/Context;Ljava/lang/String;Ljava/lang/Object;)V
    .locals 21

    move-object/from16 v0, p1

    move-object/from16 v1, p2

    .line 1
    sput-object v0, Lcom/e39/ak/e39ibus/app/t1/c;->i:Landroid/content/Context;

    const/4 v2, 0x1

    add-int/lit8 v3, p0, -0x1

    .line 2
    invoke-static/range {p1 .. p1}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v4

    const v5, 0x7f12025b

    .line 3
    invoke-virtual {v0, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    const-wide v7, 0x2d5ed53c38230125L    # 3.7840458491601928E-90

    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v7

    add-int/lit8 v8, v3, 0x1

    invoke-static {v8}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v6, v7, v9}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_0

    .line 4
    invoke-virtual/range {p3 .. p3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    const-wide v6, 0x2d5ed53e38230125L    # 3.7840495945012765E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    goto :goto_0

    .line 5
    :cond_0
    invoke-virtual {v0, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    const-wide v6, 0x2d5ed53838230125L    # 3.7840383584780253E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    invoke-static {v8}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v6, v7}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v5

    const-wide v6, 0x2d5ed53a38230125L    # 3.784042103819109E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v4, v5, v6}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-wide v6, 0x2d5ed53038230125L    # 3.7840233771136902E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    :goto_0
    const/4 v6, 0x0

    .line 6
    aget-object v7, v5, v6

    invoke-static {v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v7

    .line 7
    aget-object v5, v5, v2

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    .line 8
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v9

    const/16 v10, 0xb

    .line 9
    invoke-virtual {v9, v10, v7}, Ljava/util/Calendar;->set(II)V

    const/16 v7, 0xc

    .line 10
    invoke-virtual {v9, v7, v5}, Ljava/util/Calendar;->set(II)V

    const-wide v11, 0x2d5ed53238230125L    # 3.784027122454774E-90

    .line 11
    invoke-static {v11, v12}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object v5

    invoke-static {v5}, Ljava/util/Calendar;->getInstance(Ljava/util/TimeZone;)Ljava/util/Calendar;

    move-result-object v5

    .line 12
    invoke-virtual {v9}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v11

    invoke-virtual {v5, v11, v12}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 13
    invoke-virtual {v5, v10}, Ljava/util/Calendar;->get(I)I

    move-result v11

    .line 14
    invoke-virtual {v5, v7}, Ljava/util/Calendar;->get(I)I

    move-result v7

    const v12, 0x7f120257

    .line 15
    invoke-static {v12}, Lcom/e39/ak/e39ibus/app/t1/c;->x(I)Ljava/lang/String;

    move-result-object v13

    const-wide v14, 0x2d5ed52e38230125L    # 3.7840196317726065E-90

    invoke-static {v14, v15}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v14

    invoke-static {v8}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v13, v14, v15}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v13, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_1

    .line 16
    invoke-virtual/range {p3 .. p3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v12

    goto :goto_1

    .line 17
    :cond_1
    invoke-static {v12}, Lcom/e39/ak/e39ibus/app/t1/c;->x(I)Ljava/lang/String;

    move-result-object v12

    const-wide v13, 0x2d5ed52838230125L    # 3.7840083957493552E-90

    invoke-static {v13, v14}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v13

    invoke-static {v8}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v12, v13, v14}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v12

    invoke-interface {v4, v12, v6}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v12

    :goto_1
    const v13, 0x7f120259

    .line 18
    invoke-virtual {v0, v13}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v14

    const-wide v15, 0x2d5ed52a38230125L    # 3.784012141090439E-90

    invoke-static/range {v15 .. v16}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v15

    invoke-static {v8}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v14, v15, v10}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_2

    .line 19
    invoke-virtual/range {p3 .. p3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v10

    goto :goto_2

    .line 20
    :cond_2
    invoke-virtual {v0, v13}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v10

    const-wide v13, 0x2d5ed52438230125L    # 3.7840009050671877E-90

    invoke-static {v13, v14}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v13

    invoke-static {v8}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v10, v13, v14}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v10

    const-wide v13, 0x2d5ed52638230125L    # 3.7840046504082715E-90

    invoke-static {v13, v14}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v13

    invoke-interface {v4, v10, v13}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v10

    :goto_2
    const v13, 0x7f12025a

    .line 21
    invoke-virtual {v0, v13}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v14

    const-wide v15, 0x2d5ed52338230125L    # 3.783999032396646E-90

    invoke-static/range {v15 .. v16}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v15

    invoke-static {v8}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v14, v15, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 22
    invoke-virtual/range {p3 .. p3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v2

    goto :goto_3

    .line 23
    :cond_3
    invoke-virtual {v0, v13}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-wide v13, 0x2d5ed51d38230125L    # 3.7839877963733946E-90

    invoke-static {v13, v14}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v13

    invoke-static {v8}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v2, v13, v14}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v4, v2, v6}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    :goto_3
    const v13, 0x7f120258

    .line 24
    invoke-virtual {v0, v13}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v14

    const-wide v17, 0x2d5ed51f38230125L    # 3.7839915417144783E-90

    invoke-static/range {v17 .. v18}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v15

    invoke-static {v8}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v14, v15, v6}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_4

    .line 25
    move-object/from16 v6, p3

    check-cast v6, Ljava/util/Set;

    goto :goto_4

    .line 26
    :cond_4
    invoke-virtual {v0, v13}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    const-wide v13, 0x2d5ed51938230125L    # 3.783980305691227E-90

    invoke-static {v13, v14}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v13

    invoke-static {v8}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v6, v13, v14}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v6

    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v13

    invoke-interface {v4, v6, v13}, Landroid/content/SharedPreferences;->getStringSet(Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;

    move-result-object v6

    .line 27
    :goto_4
    invoke-interface {v6}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_5
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    const/4 v15, 0x2

    const/4 v14, 0x7

    if-eqz v13, :cond_c

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/String;

    .line 28
    invoke-static {v13}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v13

    invoke-virtual {v9, v14, v13}, Ljava/util/Calendar;->set(II)V

    move-object/from16 v19, v6

    move v13, v7

    .line 29
    invoke-virtual {v9}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v6

    invoke-virtual {v5, v6, v7}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 30
    invoke-virtual {v5, v14}, Ljava/util/Calendar;->get(I)I

    move-result v6

    const/4 v7, 0x1

    if-ne v6, v7, :cond_5

    or-int/lit8 v2, v2, 0x2

    .line 31
    :cond_5
    invoke-virtual {v5, v14}, Ljava/util/Calendar;->get(I)I

    move-result v6

    if-ne v6, v15, :cond_6

    or-int/lit8 v2, v2, 0x4

    .line 32
    :cond_6
    invoke-virtual {v5, v14}, Ljava/util/Calendar;->get(I)I

    move-result v6

    const/4 v7, 0x3

    if-ne v6, v7, :cond_7

    or-int/lit8 v2, v2, 0x8

    .line 33
    :cond_7
    invoke-virtual {v5, v14}, Ljava/util/Calendar;->get(I)I

    move-result v6

    const/4 v7, 0x4

    if-ne v6, v7, :cond_8

    or-int/lit8 v2, v2, 0x10

    .line 34
    :cond_8
    invoke-virtual {v5, v14}, Ljava/util/Calendar;->get(I)I

    move-result v6

    const/4 v7, 0x5

    if-ne v6, v7, :cond_9

    or-int/lit8 v2, v2, 0x20

    .line 35
    :cond_9
    invoke-virtual {v5, v14}, Ljava/util/Calendar;->get(I)I

    move-result v6

    const/4 v7, 0x6

    if-ne v6, v7, :cond_a

    or-int/lit8 v2, v2, 0x40

    .line 36
    :cond_a
    invoke-virtual {v5, v14}, Ljava/util/Calendar;->get(I)I

    move-result v6

    if-ne v6, v14, :cond_b

    or-int/lit16 v2, v2, 0x80

    :cond_b
    move v7, v13

    move-object/from16 v6, v19

    goto :goto_5

    :cond_c
    move v13, v7

    const v5, 0x7f12025c

    .line 37
    invoke-virtual {v0, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    const-wide v19, 0x2d5ed51b38230125L    # 3.783984051032311E-90

    invoke-static/range {v19 .. v20}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v7

    invoke-static {v8}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v6, v7, v9}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_d

    .line 38
    move-object/from16 v1, p3

    check-cast v1, Ljava/util/Set;

    goto :goto_6

    .line 39
    :cond_d
    invoke-virtual {v0, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-wide v5, 0x2d5ed51538230125L    # 3.7839728150090596E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-static {v8}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1, v5, v6}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v5

    invoke-interface {v4, v1, v5}, Landroid/content/SharedPreferences;->getStringSet(Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;

    move-result-object v1

    :goto_6
    const v4, 0x7f1201e9

    .line 40
    invoke-virtual {v0, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-interface {v1, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    const-wide v4, 0x2d5ed51738230125L    # 3.7839765603501433E-90

    .line 41
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v1, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_e

    or-int/lit8 v0, v0, 0x2

    :cond_e
    const-wide v4, 0x2d5ed50c38230125L    # 3.7839559609741827E-90

    .line 42
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v1, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_f

    or-int/lit8 v0, v0, 0x4

    :cond_f
    const-wide v4, 0x2d5ed50738230125L    # 3.7839465976214733E-90

    .line 43
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v1, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_10

    or-int/lit8 v0, v0, 0x8

    :cond_10
    const-wide v4, 0x2d5ed5fe38230125L    # 3.784409147245317E-90

    .line 44
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v1, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_11

    or-int/lit8 v0, v0, 0x10

    :cond_11
    const-wide v4, 0x2d5ed5f138230125L    # 3.7843848025282725E-90

    .line 45
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v1, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_12

    or-int/lit8 v0, v0, 0x20

    :cond_12
    const-wide v4, 0x2d5ed5e838230125L    # 3.7843679484933956E-90

    .line 46
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v1, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_13

    or-int/lit8 v0, v0, 0x40

    :cond_13
    if-eqz v12, :cond_14

    or-int/lit16 v0, v0, 0x80

    :cond_14
    const/16 v1, 0xb

    new-array v1, v1, [I

    const/16 v4, 0xab

    const/4 v5, 0x0

    aput v4, v1, v5

    const/16 v4, 0x9

    const/4 v5, 0x1

    aput v4, v1, v5

    const/16 v5, 0xaa

    aput v5, v1, v15

    const/16 v5, 0x30

    const/4 v6, 0x3

    aput v5, v1, v6

    const/4 v5, 0x4

    aput v3, v1, v5

    const/4 v3, 0x5

    aput v11, v1, v3

    const/4 v3, 0x6

    aput v13, v1, v3

    aput v10, v1, v14

    const/16 v3, 0x8

    aput v2, v1, v3

    aput v0, v1, v4

    const/16 v0, 0xa

    const/4 v2, 0x0

    aput v2, v1, v0

    .line 47
    invoke-static {v1}, Lcom/e39/ak/e39ibus/app/o1;->l0([I)[I

    move-result-object v0

    invoke-static {v0, v2}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    return-void
.end method

.method public static M(Ljava/lang/String;Ljava/lang/Object;Landroid/content/Context;)V
    .locals 11

    .line 1
    sget-object v0, Lcom/e39/ak/e39ibus/app/t1/c;->i:Landroid/content/Context;

    if-nez v0, :cond_0

    .line 2
    sput-object p2, Lcom/e39/ak/e39ibus/app/t1/c;->i:Landroid/content/Context;

    :cond_0
    const p2, 0x7f1201a4

    .line 3
    invoke-static {p2}, Lcom/e39/ak/e39ibus/app/t1/c;->x(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 4
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p2

    goto :goto_0

    .line 5
    :cond_1
    sget-object v0, Lcom/e39/ak/e39ibus/app/t1/c;->j:Landroid/content/SharedPreferences;

    invoke-static {p2}, Lcom/e39/ak/e39ibus/app/t1/c;->x(I)Ljava/lang/String;

    move-result-object p2

    const-wide v1, 0x2d5ed43b38230125L    # 3.7835645728309304E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, p2, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p2

    :goto_0
    const v0, 0x7f120298

    .line 6
    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/t1/c;->x(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/16 v2, 0xa

    const/4 v3, 0x0

    if-eqz v1, :cond_2

    .line 7
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    div-int/2addr v0, v2

    goto :goto_1

    .line 8
    :cond_2
    sget-object v1, Lcom/e39/ak/e39ibus/app/t1/c;->j:Landroid/content/SharedPreferences;

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/t1/c;->x(I)Ljava/lang/String;

    move-result-object v0

    invoke-interface {v1, v0, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    div-int/2addr v0, v2

    :goto_1
    const v1, 0x7f1201bb

    .line 9
    invoke-static {v1}, Lcom/e39/ak/e39ibus/app/t1/c;->x(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 10
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v1

    goto :goto_2

    .line 11
    :cond_3
    sget-object v4, Lcom/e39/ak/e39ibus/app/t1/c;->j:Landroid/content/SharedPreferences;

    invoke-static {v1}, Lcom/e39/ak/e39ibus/app/t1/c;->x(I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v4, v1, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    :goto_2
    const v4, 0x7f1201bd

    .line 12
    invoke-static {v4}, Lcom/e39/ak/e39ibus/app/t1/c;->x(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_4

    .line 13
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v4

    goto :goto_3

    .line 14
    :cond_4
    sget-object v5, Lcom/e39/ak/e39ibus/app/t1/c;->j:Landroid/content/SharedPreferences;

    invoke-static {v4}, Lcom/e39/ak/e39ibus/app/t1/c;->x(I)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v5, v4, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v4

    :goto_3
    const v5, 0x7f120296

    .line 15
    invoke-static {v5}, Lcom/e39/ak/e39ibus/app/t1/c;->x(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_5

    .line 16
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    div-int/lit8 v5, v5, 0x14

    goto :goto_4

    .line 17
    :cond_5
    sget-object v6, Lcom/e39/ak/e39ibus/app/t1/c;->j:Landroid/content/SharedPreferences;

    invoke-static {v5}, Lcom/e39/ak/e39ibus/app/t1/c;->x(I)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v6, v5, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v5

    div-int/lit8 v5, v5, 0x14

    :goto_4
    const v6, 0x7f1201c0

    .line 18
    invoke-static {v6}, Lcom/e39/ak/e39ibus/app/t1/c;->x(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_6

    .line 19
    move-object v6, p1

    check-cast v6, Ljava/util/Set;

    goto :goto_5

    .line 20
    :cond_6
    sget-object v7, Lcom/e39/ak/e39ibus/app/t1/c;->j:Landroid/content/SharedPreferences;

    invoke-static {v6}, Lcom/e39/ak/e39ibus/app/t1/c;->x(I)Ljava/lang/String;

    move-result-object v6

    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v8

    invoke-interface {v7, v6, v8}, Landroid/content/SharedPreferences;->getStringSet(Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;

    move-result-object v6

    :goto_5
    const v7, 0x7f1204be

    .line 21
    invoke-static {v7}, Lcom/e39/ak/e39ibus/app/t1/c;->x(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_7

    .line 22
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v7

    goto :goto_6

    .line 23
    :cond_7
    sget-object v8, Lcom/e39/ak/e39ibus/app/t1/c;->j:Landroid/content/SharedPreferences;

    invoke-static {v7}, Lcom/e39/ak/e39ibus/app/t1/c;->x(I)Ljava/lang/String;

    move-result-object v7

    const-wide v9, 0x2d5ed43538230125L    # 3.783553336807679E-90

    invoke-static {v9, v10}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v9

    invoke-interface {v8, v7, v9}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v7

    :goto_6
    const v8, 0x7f1201ec

    .line 24
    invoke-static {v8}, Lcom/e39/ak/e39ibus/app/t1/c;->x(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_8

    .line 25
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result p0

    goto :goto_7

    .line 26
    :cond_8
    sget-object p0, Lcom/e39/ak/e39ibus/app/t1/c;->j:Landroid/content/SharedPreferences;

    invoke-static {v8}, Lcom/e39/ak/e39ibus/app/t1/c;->x(I)Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    :goto_7
    if-eqz v4, :cond_9

    or-int/lit8 v0, v0, 0x10

    :cond_9
    if-eqz v1, :cond_a

    or-int/lit8 v0, v0, 0x20

    :cond_a
    const-wide v8, 0x2d5ed43738230125L    # 3.783557082148763E-90

    .line 27
    invoke-static {v8, v9}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    invoke-interface {v6, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    const-wide v8, 0x2d5ed42938230125L    # 3.7835308647611766E-90

    .line 28
    invoke-static {v8, v9}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v6, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_b

    or-int/lit8 p1, p1, 0x2

    :cond_b
    const-wide v8, 0x2d5ed42038230125L    # 3.7835140107262997E-90

    .line 29
    invoke-static {v8, v9}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v6, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_c

    or-int/lit8 p1, p1, 0x4

    :cond_c
    const-wide v8, 0x2d5ed41c38230125L    # 3.783506520044132E-90

    .line 30
    invoke-static {v8, v9}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v6, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_d

    or-int/lit8 p1, p1, 0x8

    :cond_d
    const/4 v1, 0x2

    if-ne v7, v1, :cond_e

    or-int/lit8 p1, p1, 0x10

    :cond_e
    if-eqz p0, :cond_f

    .line 31
    sget-object p0, Lcom/e39/ak/e39ibus/app/t1/c;->j:Landroid/content/SharedPreferences;

    const v4, 0x7f1201ed

    invoke-static {v4}, Lcom/e39/ak/e39ibus/app/t1/c;->x(I)Ljava/lang/String;

    move-result-object v4

    invoke-interface {p0, v4, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0

    goto :goto_8

    :cond_f
    const/4 p0, 0x0

    :goto_8
    const/16 v4, 0xd

    new-array v4, v4, [I

    const/16 v6, 0xab

    aput v6, v4, v3

    const/4 v6, 0x1

    const/16 v7, 0xb

    aput v7, v4, v6

    const/16 v6, 0xaa

    aput v6, v4, v1

    const/4 v1, 0x3

    const/16 v6, 0x40

    aput v6, v4, v1

    const/4 v1, 0x4

    aput p2, v4, v1

    const/4 p2, 0x5

    aput v0, v4, p2

    const/4 p2, 0x6

    aput v5, v4, p2

    const/4 p2, 0x7

    aput p1, v4, p2

    const/16 p1, 0x8

    aput p0, v4, p1

    const/16 p0, 0x9

    aput v3, v4, p0

    aput v3, v4, v2

    aput v3, v4, v7

    const/16 p0, 0xc

    aput v3, v4, p0

    .line 32
    invoke-static {v4}, Lcom/e39/ak/e39ibus/app/o1;->l0([I)[I

    move-result-object p0

    invoke-static {p0, v3}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    return-void
.end method

.method public static N(Ljava/lang/String;ZZZILjava/lang/String;Ljava/lang/String;)V
    .locals 14

    move-object v0, p0

    .line 1
    invoke-static/range {p5 .. p6}, Lcom/e39/ak/e39ibus/app/t1/c;->E(Ljava/lang/String;Ljava/lang/String;)[I

    move-result-object v1

    const/16 v2, 0x11

    new-array v2, v2, [I

    const/16 v3, 0xab

    const/4 v4, 0x0

    aput v3, v2, v4

    const/4 v3, 0x1

    const/16 v5, 0xf

    aput v5, v2, v3

    const/16 v6, 0xaa

    const/4 v7, 0x2

    aput v6, v2, v7

    const/4 v6, 0x3

    const/4 v8, 0x7

    aput v8, v2, v6

    const/4 v9, 0x4

    aput v4, v2, v9

    const/4 v10, 0x5

    aput v4, v2, v10

    const/4 v11, 0x6

    aput p4, v2, v11

    .line 2
    aget v11, v1, v4

    aput v11, v2, v8

    aget v8, v1, v3

    const/16 v11, 0x8

    aput v8, v2, v11

    aget v8, v1, v7

    const/16 v12, 0x9

    aput v8, v2, v12

    aget v1, v1, v6

    const/16 v8, 0xa

    aput v1, v2, v8

    const/16 v1, 0xb

    aput v4, v2, v1

    const/16 v1, 0xc

    aput v4, v2, v1

    const/16 v1, 0xd

    aput v4, v2, v1

    const/16 v1, 0xe

    aput v4, v2, v1

    aput v4, v2, v5

    const/16 v1, 0x10

    aput v4, v2, v1

    const-wide v12, 0x2d5ed02938230125L    # 3.7816132501262947E-90

    .line 3
    invoke-static {v12, v13}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_4

    const-wide v12, 0x2d5ed02538230125L    # 3.781605759444127E-90

    invoke-static {v12, v13}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_4

    const-wide v12, 0x2d5ed02138230125L    # 3.7815982687619597E-90

    invoke-static {v12, v13}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    goto :goto_1

    :cond_0
    const-wide v12, 0x2d5ed01d38230125L    # 3.781590778079792E-90

    .line 4
    invoke-static {v12, v13}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_3

    const-wide v12, 0x2d5ed01938230125L    # 3.7815832873976247E-90

    invoke-static {v12, v13}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    goto :goto_0

    :cond_1
    const-wide v12, 0x2d5ed00d38230125L    # 3.781560815351122E-90

    .line 5
    invoke-static {v12, v13}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 6
    aget v0, v2, v10

    or-int/2addr v0, v3

    aput v0, v2, v10

    goto :goto_2

    .line 7
    :cond_2
    sget-boolean v0, Lcom/e39/ak/e39ibus/app/o1;->O0:Z

    if-eqz v0, :cond_5

    .line 8
    aget v0, v2, v10

    or-int/2addr v0, v3

    aput v0, v2, v10

    .line 9
    aget v0, v2, v10

    or-int/2addr v0, v7

    aput v0, v2, v10

    goto :goto_2

    .line 10
    :cond_3
    :goto_0
    aget v0, v2, v10

    or-int/2addr v0, v9

    aput v0, v2, v10

    goto :goto_2

    .line 11
    :cond_4
    :goto_1
    aget v0, v2, v10

    or-int/2addr v0, v7

    aput v0, v2, v10

    .line 12
    :cond_5
    :goto_2
    sget v0, Lcom/e39/ak/e39ibus/app/o1;->T0:I

    if-eqz v0, :cond_8

    if-ne v0, v7, :cond_6

    goto :goto_3

    :cond_6
    if-eq v0, v3, :cond_7

    if-ne v0, v6, :cond_9

    .line 13
    :cond_7
    aget v0, v2, v10

    or-int/2addr v0, v1

    aput v0, v2, v10

    goto :goto_4

    .line 14
    :cond_8
    :goto_3
    aget v0, v2, v10

    or-int/2addr v0, v11

    aput v0, v2, v10

    :cond_9
    :goto_4
    if-eqz p1, :cond_a

    .line 15
    aget v0, v2, v10

    or-int/lit8 v0, v0, 0x40

    aput v0, v2, v10

    :cond_a
    if-eqz p2, :cond_b

    .line 16
    aget v0, v2, v10

    or-int/lit16 v0, v0, 0x80

    aput v0, v2, v10

    :cond_b
    if-nez p3, :cond_c

    .line 17
    aget v0, v2, v9

    or-int/2addr v0, v3

    aput v0, v2, v9

    .line 18
    :cond_c
    invoke-static {v2}, Lcom/e39/ak/e39ibus/app/o1;->l0([I)[I

    move-result-object v0

    invoke-static {v0, v4}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    return-void
.end method

.method public static O([I)V
    .locals 8

    const/16 v0, 0xb

    new-array v0, v0, [I

    const/16 v1, 0xab

    const/4 v2, 0x0

    aput v1, v0, v2

    const/4 v1, 0x1

    const/16 v3, 0x9

    aput v3, v0, v1

    const/16 v4, 0xaa

    const/4 v5, 0x2

    aput v4, v0, v5

    const/16 v4, 0xd0

    const/4 v6, 0x3

    aput v4, v0, v6

    .line 1
    aget v4, p0, v2

    const/4 v7, 0x4

    aput v4, v0, v7

    aget v1, p0, v1

    const/4 v4, 0x5

    aput v1, v0, v4

    aget v1, p0, v5

    const/4 v5, 0x6

    aput v1, v0, v5

    aget v1, p0, v6

    const/4 v5, 0x7

    aput v1, v0, v5

    aget v1, p0, v7

    const/16 v5, 0x8

    aput v1, v0, v5

    aget p0, p0, v4

    aput p0, v0, v3

    const/16 p0, 0xa

    aput v2, v0, p0

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/o1;->l0([I)[I

    move-result-object p0

    invoke-static {p0, v2}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    return-void
.end method

.method public static a([ILandroid/content/Context;)V
    .locals 14

    .line 1
    invoke-static {p1}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const/4 v1, 0x5

    .line 2
    aget v2, p0, v1

    const/4 v3, 0x1

    and-int/2addr v2, v3

    const v4, 0x7f120182

    const/4 v5, 0x4

    const/4 v6, 0x2

    const/4 v7, 0x0

    if-eq v2, v3, :cond_0

    aget v2, p0, v1

    and-int/2addr v2, v6

    if-ne v2, v6, :cond_0

    aget v2, p0, v1

    and-int/2addr v2, v5

    if-eq v2, v5, :cond_0

    .line 3
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v4}, Lcom/e39/ak/e39ibus/app/t1/c;->x(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v8, 0x2d5ed6d938230125L    # 3.784819262093988E-90

    invoke-static {v8, v9}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-wide v8, 0x2d5ed6d438230125L    # 3.7848098987412785E-90

    invoke-static {v8, v9}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v0, v2, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-wide v8, 0x2d5ed6d038230125L    # 3.784802408059111E-90

    invoke-static {v8, v9}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_4

    .line 4
    sput-boolean v3, Lcom/e39/ak/e39ibus/app/t1/c;->h:Z

    goto/16 :goto_0

    .line 5
    :cond_0
    aget v2, p0, v1

    and-int/2addr v2, v3

    if-eq v2, v3, :cond_1

    aget v2, p0, v1

    and-int/2addr v2, v6

    if-eq v2, v6, :cond_1

    aget v2, p0, v1

    and-int/2addr v2, v5

    if-eq v2, v5, :cond_1

    .line 6
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v4}, Lcom/e39/ak/e39ibus/app/t1/c;->x(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v8, 0x2d5ed6cc38230125L    # 3.7847949173769435E-90

    invoke-static {v8, v9}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-wide v8, 0x2d5ed6cb38230125L    # 3.7847930447064016E-90

    invoke-static {v8, v9}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v0, v2, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-wide v8, 0x2d5ed6c738230125L    # 3.784785554024234E-90

    invoke-static {v8, v9}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_4

    .line 7
    sput-boolean v3, Lcom/e39/ak/e39ibus/app/t1/c;->h:Z

    goto/16 :goto_0

    .line 8
    :cond_1
    aget v2, p0, v1

    and-int/2addr v2, v3

    if-eq v2, v3, :cond_2

    aget v2, p0, v1

    and-int/2addr v2, v6

    if-eq v2, v6, :cond_2

    aget v2, p0, v1

    and-int/2addr v2, v5

    if-ne v2, v5, :cond_2

    .line 9
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v4}, Lcom/e39/ak/e39ibus/app/t1/c;->x(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v8, 0x2d5ed6c338230125L    # 3.7847780633420666E-90

    invoke-static {v8, v9}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-wide v8, 0x2d5ed6be38230125L    # 3.7847686999893572E-90

    invoke-static {v8, v9}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v0, v2, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-wide v8, 0x2d5ed6ba38230125L    # 3.7847612093071897E-90

    invoke-static {v8, v9}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_4

    .line 10
    sput-boolean v3, Lcom/e39/ak/e39ibus/app/t1/c;->h:Z

    goto :goto_0

    .line 11
    :cond_2
    aget v2, p0, v1

    and-int/2addr v2, v3

    if-ne v2, v3, :cond_3

    aget v2, p0, v1

    and-int/2addr v2, v6

    if-eq v2, v6, :cond_3

    aget v2, p0, v1

    and-int/2addr v2, v5

    if-ne v2, v5, :cond_3

    .line 12
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v4}, Lcom/e39/ak/e39ibus/app/t1/c;->x(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v8, 0x2d5ed6b638230125L    # 3.7847537186250222E-90

    invoke-static {v8, v9}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-wide v8, 0x2d5ed6ad38230125L    # 3.7847368645901453E-90

    invoke-static {v8, v9}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v0, v2, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-wide v8, 0x2d5ed6a938230125L    # 3.784729373907978E-90

    invoke-static {v8, v9}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_4

    .line 13
    sput-boolean v3, Lcom/e39/ak/e39ibus/app/t1/c;->h:Z

    goto :goto_0

    .line 14
    :cond_3
    aget v2, p0, v1

    and-int/2addr v2, v3

    if-ne v2, v3, :cond_4

    aget v2, p0, v1

    and-int/2addr v2, v6

    if-ne v2, v6, :cond_4

    aget v2, p0, v1

    and-int/2addr v2, v5

    if-ne v2, v5, :cond_4

    const v2, 0x7f1201d1

    .line 15
    invoke-static {v2}, Lcom/e39/ak/e39ibus/app/t1/c;->x(I)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2, v7}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-nez v2, :cond_4

    .line 16
    sput-boolean v3, Lcom/e39/ak/e39ibus/app/t1/c;->h:Z

    .line 17
    :cond_4
    :goto_0
    aget v2, p0, v1

    const/16 v4, 0x8

    and-int/2addr v2, v4

    const/16 v8, 0x10

    if-ne v2, v4, :cond_5

    sget v2, Lcom/e39/ak/e39ibus/app/o1;->T0:I

    if-eqz v2, :cond_5

    if-eq v2, v6, :cond_5

    if-eq v2, v1, :cond_5

    .line 18
    sput-boolean v3, Lcom/e39/ak/e39ibus/app/t1/c;->h:Z

    goto :goto_1

    .line 19
    :cond_5
    aget v2, p0, v1

    and-int/2addr v2, v8

    if-ne v2, v8, :cond_6

    sget v2, Lcom/e39/ak/e39ibus/app/o1;->T0:I

    if-eq v2, v3, :cond_6

    const/4 v9, 0x3

    if-eq v2, v9, :cond_6

    .line 20
    sput-boolean v3, Lcom/e39/ak/e39ibus/app/t1/c;->h:Z

    .line 21
    :cond_6
    :goto_1
    aget v2, p0, v1

    const/16 v9, 0x40

    and-int/2addr v2, v9

    const v10, 0x7f12017d

    const/16 v11, 0x80

    if-ne v2, v9, :cond_7

    aget v2, p0, v1

    and-int/2addr v2, v11

    if-ne v2, v11, :cond_7

    .line 22
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-virtual {p1, v10}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-wide v12, 0x2d5ed6a438230125L    # 3.7847200105552684E-90

    invoke-static {v12, v13}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v10

    invoke-interface {v1, v2, v10}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto :goto_2

    .line 23
    :cond_7
    aget v2, p0, v1

    and-int/2addr v2, v9

    if-ne v2, v9, :cond_8

    .line 24
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-virtual {p1, v10}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-wide v12, 0x2d5ed6a638230125L    # 3.784723755896352E-90

    invoke-static {v12, v13}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v10

    invoke-interface {v1, v2, v10}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto :goto_2

    .line 25
    :cond_8
    aget v1, p0, v1

    and-int/2addr v1, v11

    if-ne v1, v11, :cond_9

    .line 26
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-virtual {p1, v10}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-wide v12, 0x2d5ed6a038230125L    # 3.784712519873101E-90

    invoke-static {v12, v13}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v10

    invoke-interface {v1, v2, v10}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto :goto_2

    .line 27
    :cond_9
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-virtual {p1, v10}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-wide v12, 0x2d5ed6a238230125L    # 3.7847162652141847E-90

    invoke-static {v12, v13}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v10

    invoke-interface {v1, v2, v10}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 28
    :goto_2
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const v2, 0x7f1201e9

    invoke-virtual {p1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    aget v10, p0, v5

    and-int/2addr v10, v3

    if-eq v10, v3, :cond_a

    const/4 v10, 0x1

    goto :goto_3

    :cond_a
    const/4 v10, 0x0

    :goto_3
    invoke-interface {v1, v2, v10}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    const/4 v1, 0x6

    .line 29
    aget v2, p0, v1

    and-int/2addr v2, v3

    const v10, 0x7f12020b

    if-ne v2, v3, :cond_b

    .line 30
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-virtual {p1, v10}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    const-wide v12, 0x2d5ed69c38230125L    # 3.7847050291909334E-90

    invoke-static {v12, v13}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v10

    invoke-interface {v2, v6, v10}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto :goto_4

    .line 31
    :cond_b
    aget v2, p0, v1

    and-int/2addr v2, v6

    if-ne v2, v6, :cond_c

    .line 32
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-virtual {p1, v10}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    const-wide v12, 0x2d5ed69e38230125L    # 3.784708774532017E-90

    invoke-static {v12, v13}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v10

    invoke-interface {v2, v6, v10}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto :goto_4

    .line 33
    :cond_c
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-virtual {p1, v10}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    const-wide v12, 0x2d5ed69838230125L    # 3.784697538508766E-90

    invoke-static {v12, v13}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v10

    invoke-interface {v2, v6, v10}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 34
    :goto_4
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    const v6, 0x7f12020e

    invoke-virtual {p1, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    aget v10, p0, v1

    and-int/2addr v10, v5

    if-ne v10, v5, :cond_d

    const/4 v5, 0x1

    goto :goto_5

    :cond_d
    const/4 v5, 0x0

    :goto_5
    invoke-interface {v2, v6, v5}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 35
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    const v5, 0x7f12021d

    invoke-virtual {p1, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    aget v6, p0, v1

    and-int/2addr v6, v4

    if-ne v6, v4, :cond_e

    const/4 v6, 0x1

    goto :goto_6

    :cond_e
    const/4 v6, 0x0

    :goto_6
    invoke-interface {v2, v5, v6}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 36
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    const v5, 0x7f12020d

    invoke-virtual {p1, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    aget v6, p0, v1

    and-int/2addr v6, v8

    if-ne v6, v8, :cond_f

    const/4 v6, 0x1

    goto :goto_7

    :cond_f
    const/4 v6, 0x0

    :goto_7
    invoke-interface {v2, v5, v6}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 37
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    const v5, 0x7f12018c

    invoke-virtual {p1, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    aget v6, p0, v1

    const/16 v8, 0x20

    and-int/2addr v6, v8

    if-ne v6, v8, :cond_10

    const/4 v6, 0x1

    goto :goto_8

    :cond_10
    const/4 v6, 0x0

    :goto_8
    invoke-interface {v2, v5, v6}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 38
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    const v5, 0x7f120193

    invoke-virtual {p1, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    aget v6, p0, v1

    and-int/2addr v6, v9

    if-ne v6, v9, :cond_11

    const/4 v6, 0x1

    goto :goto_9

    :cond_11
    const/4 v6, 0x0

    :goto_9
    invoke-interface {v2, v5, v6}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 39
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    const v5, 0x7f1201f5

    invoke-virtual {p1, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    aget v1, p0, v1

    and-int/2addr v1, v11

    if-ne v1, v11, :cond_12

    const/4 v1, 0x1

    goto :goto_a

    :cond_12
    const/4 v1, 0x0

    :goto_a
    invoke-interface {v2, v5, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    const/16 v1, 0x9

    .line 40
    aget v1, p0, v1

    mul-int/lit16 v1, v1, 0x100

    const/16 v2, 0xa

    aget v5, p0, v2

    add-int/2addr v1, v5

    const v5, 0x7f1201ca

    const v6, 0x7f12018d

    const v8, 0x7f12018a

    const v9, 0x7f120189

    if-nez v1, :cond_13

    .line 41
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-virtual {p1, v9}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {p0, v1, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 42
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-virtual {p1, v8}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {p0, v1, v7}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 43
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-virtual {p1, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {p0, v1, v7}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 44
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-virtual {p1, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1, v7}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto/16 :goto_b

    :cond_13
    const/16 v10, 0x5a0

    if-ne v1, v10, :cond_14

    .line 45
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-virtual {p1, v9}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {p0, v1, v7}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 46
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-virtual {p1, v8}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {p0, v1, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 47
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-virtual {p1, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {p0, v1, v7}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 48
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-virtual {p1, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1, v7}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto/16 :goto_b

    .line 49
    :cond_14
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v10

    invoke-virtual {p1, v9}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v9

    invoke-interface {v10, v9, v7}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v9

    invoke-interface {v9}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 50
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v9

    invoke-virtual {p1, v8}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v8

    invoke-interface {v9, v8, v7}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v8

    invoke-interface {v8}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 51
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v8

    invoke-virtual {p1, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v8, v6, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 52
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-virtual {p1, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v3, v5, v7}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->apply()V

    const-wide v5, 0x2d5ed69a38230125L    # 3.7847012838498497E-90

    .line 53
    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    const-wide v5, 0x2d5ed69538230125L    # 3.7846919204971403E-90

    .line 54
    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x7

    .line 55
    aget v6, p0, v6

    .line 56
    aget p0, p0, v4

    const-wide v7, 0x2d5ed69438230125L    # 3.7846900478265984E-90

    .line 57
    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object v4

    invoke-static {v4}, Ljava/util/Calendar;->getInstance(Ljava/util/TimeZone;)Ljava/util/Calendar;

    move-result-object v4

    const/16 v7, 0xb

    .line 58
    invoke-virtual {v4, v7, v6}, Ljava/util/Calendar;->set(II)V

    const/16 v6, 0xc

    .line 59
    invoke-virtual {v4, v6, p0}, Ljava/util/Calendar;->set(II)V

    .line 60
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object p0

    .line 61
    invoke-virtual {v4}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v8

    invoke-virtual {p0, v8, v9}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 62
    invoke-virtual {p0, v7}, Ljava/util/Calendar;->get(I)I

    move-result v8

    .line 63
    invoke-virtual {p0, v6}, Ljava/util/Calendar;->get(I)I

    move-result v9

    .line 64
    invoke-virtual {v4}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v10

    mul-int/lit16 v1, v1, 0x3e8

    mul-int/lit8 v1, v1, 0x3c

    int-to-long v12, v1

    add-long/2addr v10, v12

    invoke-virtual {p0, v10, v11}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 65
    invoke-virtual {p0, v7}, Ljava/util/Calendar;->get(I)I

    move-result v1

    .line 66
    invoke-virtual {p0, v6}, Ljava/util/Calendar;->get(I)I

    move-result p0

    if-ge v8, v2, :cond_15

    const-wide v3, 0x2d5ed69038230125L    # 3.784682557144431E-90

    .line 67
    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    .line 68
    :cond_15
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-wide v6, 0x2d5ed69238230125L    # 3.7846863024855147E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    if-ge v9, v2, :cond_16

    .line 69
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v6, 0x2d5ed68c38230125L    # 3.7846750664622634E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 70
    :cond_16
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    if-ge v1, v2, :cond_17

    const-wide v4, 0x2d5ed68e38230125L    # 3.784678811803347E-90

    .line 71
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    .line 72
    :cond_17
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-wide v5, 0x2d5ed68838230125L    # 3.784667575780096E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    if-ge p0, v2, :cond_18

    .line 73
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v4, 0x2d5ed68a38230125L    # 3.7846713211211796E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 74
    :cond_18
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 75
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const v2, 0x7f1201a9

    invoke-virtual {p1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 76
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const v1, 0x7f1201aa

    invoke-virtual {p1, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1, p0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    :goto_b
    return-void
.end method

.method public static b([ILandroid/content/Context;)V
    .locals 12

    .line 1
    invoke-static {p1}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const/16 v1, 0xc

    .line 2
    aget v2, p0, v1

    const v3, 0x7f12018a

    const v4, 0x7f120189

    const v5, 0x7f12018d

    const v6, 0x7f1201c9

    const/4 v7, 0x1

    const v8, 0x7f1201ca

    const/4 v9, 0x0

    if-nez v2, :cond_0

    .line 3
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-virtual {p1, v8}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2, v9}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 4
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-virtual {p1, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-wide v10, 0x2d5ed54438230125L    # 3.7840608305245278E-90

    invoke-static {v10, v11}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v1, v2, v6}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 5
    invoke-virtual {p1, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1, v9}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_1

    invoke-virtual {p1, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1, v9}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_1

    .line 6
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-virtual {p1, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2, v7}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto :goto_0

    .line 7
    :cond_0
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-virtual {p1, v8}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v8

    invoke-interface {v2, v8, v7}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 8
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-virtual {p1, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    aget v1, p0, v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v2, v6, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 9
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-virtual {p1, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2, v9}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 10
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-virtual {p1, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2, v9}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 11
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-virtual {p1, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2, v9}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 12
    :cond_1
    :goto_0
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const v2, 0x7f120190

    invoke-virtual {p1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0xd

    aget v3, p0, v3

    int-to-byte v3, v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 13
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const v1, 0x7f12018b

    invoke-virtual {p1, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    const/16 v1, 0xe

    aget p0, p0, v1

    int-to-byte p0, p0

    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    invoke-interface {v0, p1, p0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public static c(Landroid/content/Context;[I)V
    .locals 16

    move-object/from16 v0, p0

    const/4 v1, 0x4

    .line 1
    aget v2, p1, v1

    .line 2
    invoke-static/range {p0 .. p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v3

    const-wide v4, 0x2d5ed58638230125L    # 3.7841844267802916E-90

    .line 3
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x5

    .line 4
    aget v5, p1, v5

    const/4 v6, 0x6

    .line 5
    aget v6, p1, v6

    const-wide v7, 0x2d5ed58138230125L    # 3.7841750634275823E-90

    .line 6
    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object v7

    invoke-static {v7}, Ljava/util/Calendar;->getInstance(Ljava/util/TimeZone;)Ljava/util/Calendar;

    move-result-object v7

    const/16 v8, 0xb

    .line 7
    invoke-virtual {v7, v8, v5}, Ljava/util/Calendar;->set(II)V

    const/16 v5, 0xc

    .line 8
    invoke-virtual {v7, v5, v6}, Ljava/util/Calendar;->set(II)V

    .line 9
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v6

    .line 10
    invoke-virtual {v7}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v9

    invoke-virtual {v6, v9, v10}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 11
    invoke-virtual {v6, v8}, Ljava/util/Calendar;->get(I)I

    move-result v8

    .line 12
    invoke-virtual {v6, v5}, Ljava/util/Calendar;->get(I)I

    move-result v5

    const/16 v9, 0xa

    if-ge v8, v9, :cond_0

    const-wide v10, 0x2d5ed47d38230125L    # 3.7836881690866943E-90

    .line 13
    invoke-static {v10, v11}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    .line 14
    :cond_0
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-wide v11, 0x2d5ed47f38230125L    # 3.783691914427778E-90

    invoke-static {v11, v12}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    if-ge v5, v9, :cond_1

    .line 15
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v9, 0x2d5ed47938230125L    # 3.7836806784045268E-90

    invoke-static {v9, v10}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 16
    :cond_1
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 17
    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v5

    const v8, 0x7f12025b

    invoke-virtual {v0, v8}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v8

    const-wide v9, 0x2d5ed47b38230125L    # 3.7836844237456105E-90

    invoke-static {v9, v10}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v9

    const/4 v10, 0x1

    add-int/2addr v2, v10

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v8, v9, v11}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v8

    invoke-interface {v5, v8, v4}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    invoke-interface {v4}, Landroid/content/SharedPreferences$Editor;->apply()V

    const/4 v4, 0x7

    .line 18
    aget v5, p1, v4

    .line 19
    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v8

    const v9, 0x7f120259

    invoke-virtual {v0, v9}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v9

    const-wide v11, 0x2d5ed47538230125L    # 3.7836731877223593E-90

    invoke-static {v11, v12}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v11

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v9, v11, v12}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v8, v9, v5}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v5

    invoke-interface {v5}, Landroid/content/SharedPreferences$Editor;->apply()V

    const/16 v5, 0x8

    .line 20
    aget v8, p1, v5

    and-int/lit8 v9, v8, 0x1

    const/4 v11, 0x0

    if-ne v9, v10, :cond_2

    const/4 v9, 0x1

    goto :goto_0

    :cond_2
    const/4 v9, 0x0

    .line 21
    :goto_0
    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v12

    const v13, 0x7f12025a

    invoke-virtual {v0, v13}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v13

    const-wide v14, 0x2d5ed47738230125L    # 3.783676933063443E-90

    invoke-static {v14, v15}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v14

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v13, v14, v15}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v13

    invoke-interface {v12, v13, v9}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v9

    invoke-interface {v9}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 22
    new-instance v9, Ljava/util/HashSet;

    invoke-direct {v9}, Ljava/util/HashSet;-><init>()V

    const/4 v12, 0x1

    :goto_1
    if-ge v12, v5, :cond_4

    shl-int v13, v10, v12

    and-int v14, v8, v13

    if-ne v14, v13, :cond_3

    .line 23
    invoke-virtual {v7, v4, v12}, Ljava/util/Calendar;->set(II)V

    .line 24
    invoke-virtual {v7}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v13

    invoke-virtual {v6, v13, v14}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 25
    invoke-virtual {v6, v4}, Ljava/util/Calendar;->get(I)I

    move-result v13

    invoke-static {v13}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v13

    invoke-interface {v9, v13}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_3
    add-int/lit8 v12, v12, 0x1

    goto :goto_1

    .line 26
    :cond_4
    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    const v6, 0x7f120258

    invoke-virtual {v0, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    const-wide v7, 0x2d5ed47138230125L    # 3.7836656970401918E-90

    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v7

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v7, v8}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v4, v6, v9}, Landroid/content/SharedPreferences$Editor;->putStringSet(Ljava/lang/String;Ljava/util/Set;)Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    invoke-interface {v4}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 27
    new-instance v4, Ljava/util/HashSet;

    invoke-direct {v4}, Ljava/util/HashSet;-><init>()V

    const/16 v6, 0x9

    .line 28
    aget v7, p1, v6

    and-int/2addr v7, v10

    if-ne v7, v10, :cond_5

    const v7, 0x7f1201e9

    .line 29
    invoke-virtual {v0, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v7

    invoke-interface {v4, v7}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 30
    :cond_5
    aget v7, p1, v6

    const/4 v8, 0x2

    and-int/2addr v7, v8

    if-ne v7, v8, :cond_6

    const-wide v7, 0x2d5ed47338230125L    # 3.7836694423812755E-90

    .line 31
    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v7

    invoke-interface {v4, v7}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 32
    :cond_6
    aget v7, p1, v6

    and-int/2addr v7, v1

    if-ne v7, v1, :cond_7

    const-wide v7, 0x2d5ed46838230125L    # 3.783648843005315E-90

    .line 33
    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v4, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 34
    :cond_7
    aget v1, p1, v6

    and-int/2addr v1, v5

    if-ne v1, v5, :cond_8

    const-wide v7, 0x2d5ed46338230125L    # 3.7836394796526055E-90

    .line 35
    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v4, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 36
    :cond_8
    aget v1, p1, v6

    const/16 v5, 0x10

    and-int/2addr v1, v5

    if-ne v1, v5, :cond_9

    const-wide v7, 0x2d5ed45a38230125L    # 3.7836226256177286E-90

    .line 37
    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v4, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 38
    :cond_9
    aget v1, p1, v6

    const/16 v5, 0x20

    and-int/2addr v1, v5

    if-ne v1, v5, :cond_a

    const-wide v7, 0x2d5ed44d38230125L    # 3.783598280900684E-90

    .line 39
    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v4, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 40
    :cond_a
    aget v1, p1, v6

    const/16 v5, 0x40

    and-int/2addr v1, v5

    if-ne v1, v5, :cond_b

    const-wide v7, 0x2d5ed44438230125L    # 3.7835814268658073E-90

    .line 41
    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v4, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 42
    :cond_b
    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const v5, 0x7f120257

    invoke-static {v5}, Lcom/e39/ak/e39ibus/app/t1/c;->x(I)Ljava/lang/String;

    move-result-object v5

    const-wide v7, 0x2d5ed43f38230125L    # 3.783572063513098E-90

    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v7

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v5, v7, v8}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v5

    aget v6, p1, v6

    const/16 v7, 0x80

    and-int/2addr v6, v7

    if-ne v6, v7, :cond_c

    goto :goto_2

    :cond_c
    const/4 v10, 0x0

    :goto_2
    invoke-interface {v1, v5, v10}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 43
    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const v3, 0x7f12025c

    invoke-virtual {v0, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-wide v5, 0x2d5ed43938230125L    # 3.7835608274898466E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v3, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {v1, v0, v4}, Landroid/content/SharedPreferences$Editor;->putStringSet(Ljava/lang/String;Ljava/util/Set;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public static d(ILandroid/content/Context;)V
    .locals 2

    .line 1
    sget-object v0, Lcom/e39/ak/e39ibus/app/t1/c;->j:Landroid/content/SharedPreferences;

    if-nez v0, :cond_0

    .line 2
    invoke-static {p1}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    sput-object p1, Lcom/e39/ak/e39ibus/app/t1/c;->j:Landroid/content/SharedPreferences;

    :cond_0
    const-wide v0, 0x2d5ed4d238230125L    # 3.783847346082754E-90

    .line 3
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x1

    if-ne p0, v0, :cond_1

    const-wide p0, 0x2d5ed4cc38230125L    # 3.7838361100595025E-90

    .line 4
    invoke-static {p0, p1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_1
    const/16 v0, 0x80

    if-ne p0, v0, :cond_2

    const-wide p0, 0x2d5ed4c938230125L    # 3.783830492047877E-90

    .line 5
    invoke-static {p0, p1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    .line 6
    :cond_2
    :goto_0
    sget-object p0, Lcom/e39/ak/e39ibus/app/t1/c;->j:Landroid/content/SharedPreferences;

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const v0, 0x7f120211

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/t1/c;->x(I)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public static e([I)V
    .locals 10

    const/4 v0, 0x4

    const/4 v1, 0x4

    .line 1
    :goto_0
    array-length v2, p0

    const/4 v3, 0x1

    sub-int/2addr v2, v3

    if-ge v1, v2, :cond_1

    .line 2
    aget v2, p0, v1

    if-eqz v2, :cond_0

    .line 3
    sget-object v2, Lcom/e39/ak/e39ibus/app/t1/c;->j:Landroid/content/SharedPreferences;

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    const v4, 0x7f120210

    invoke-static {v4}, Lcom/e39/ak/e39ibus/app/t1/c;->x(I)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v2, v4, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 4
    :cond_1
    sget-object v1, Lcom/e39/ak/e39ibus/app/t1/c;->j:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const v2, 0x7f1201a4

    invoke-static {v2}, Lcom/e39/ak/e39ibus/app/t1/c;->x(I)Ljava/lang/String;

    move-result-object v2

    aget v4, p0, v0

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v1, v2, v4}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 5
    sget-object v1, Lcom/e39/ak/e39ibus/app/t1/c;->j:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const v2, 0x7f120298

    invoke-static {v2}, Lcom/e39/ak/e39ibus/app/t1/c;->x(I)Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x5

    aget v5, p0, v4

    and-int/lit8 v5, v5, 0xf

    mul-int/lit8 v5, v5, 0xa

    invoke-interface {v1, v2, v5}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 6
    sget-object v1, Lcom/e39/ak/e39ibus/app/t1/c;->j:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const v2, 0x7f1201bd

    invoke-static {v2}, Lcom/e39/ak/e39ibus/app/t1/c;->x(I)Ljava/lang/String;

    move-result-object v2

    aget v5, p0, v4

    const/16 v6, 0x10

    and-int/2addr v5, v6

    const/4 v7, 0x0

    if-ne v5, v6, :cond_2

    const/4 v5, 0x1

    goto :goto_1

    :cond_2
    const/4 v5, 0x0

    :goto_1
    invoke-interface {v1, v2, v5}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 7
    sget-object v1, Lcom/e39/ak/e39ibus/app/t1/c;->j:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const v2, 0x7f1201bb

    invoke-static {v2}, Lcom/e39/ak/e39ibus/app/t1/c;->x(I)Ljava/lang/String;

    move-result-object v2

    aget v4, p0, v4

    const/16 v5, 0x20

    and-int/2addr v4, v5

    if-ne v4, v5, :cond_3

    const/4 v4, 0x1

    goto :goto_2

    :cond_3
    const/4 v4, 0x0

    :goto_2
    invoke-interface {v1, v2, v4}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 8
    sget-object v1, Lcom/e39/ak/e39ibus/app/t1/c;->j:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const v2, 0x7f120296

    invoke-static {v2}, Lcom/e39/ak/e39ibus/app/t1/c;->x(I)Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x6

    aget v4, p0, v4

    mul-int/lit8 v4, v4, 0x14

    invoke-interface {v1, v2, v4}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 9
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    const/4 v2, 0x7

    .line 10
    aget v4, p0, v2

    and-int/2addr v4, v3

    if-ne v4, v3, :cond_4

    const-wide v4, 0x2d5ed4f138230125L    # 3.783905398869552E-90

    .line 11
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v1, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 12
    :cond_4
    aget v4, p0, v2

    const/4 v5, 0x2

    and-int/2addr v4, v5

    if-ne v4, v5, :cond_5

    const-wide v4, 0x2d5ed4eb38230125L    # 3.7838941628463007E-90

    .line 13
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v1, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 14
    :cond_5
    aget v4, p0, v2

    and-int/2addr v4, v0

    if-ne v4, v0, :cond_6

    const-wide v4, 0x2d5ed4e238230125L    # 3.783877308811424E-90

    .line 15
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-interface {v1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 16
    :cond_6
    aget v0, p0, v2

    const/16 v4, 0x8

    and-int/2addr v0, v4

    if-ne v0, v4, :cond_7

    const-wide v8, 0x2d5ed4de38230125L    # 3.7838698181292563E-90

    .line 17
    invoke-static {v8, v9}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-interface {v1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 18
    :cond_7
    sget-object v0, Lcom/e39/ak/e39ibus/app/t1/c;->j:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const v5, 0x7f1201c0

    invoke-static {v5}, Lcom/e39/ak/e39ibus/app/t1/c;->x(I)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v0, v5, v1}, Landroid/content/SharedPreferences$Editor;->putStringSet(Ljava/lang/String;Ljava/util/Set;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 19
    aget v0, p0, v2

    and-int/2addr v0, v6

    const v1, 0x7f1204be

    if-ne v0, v6, :cond_8

    .line 20
    sget-object v0, Lcom/e39/ak/e39ibus/app/t1/c;->j:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-static {v1}, Lcom/e39/ak/e39ibus/app/t1/c;->x(I)Ljava/lang/String;

    move-result-object v1

    const-wide v5, 0x2d5ed4d638230125L    # 3.7838548367649213E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto :goto_3

    .line 21
    :cond_8
    sget-object v0, Lcom/e39/ak/e39ibus/app/t1/c;->j:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-static {v1}, Lcom/e39/ak/e39ibus/app/t1/c;->x(I)Ljava/lang/String;

    move-result-object v1

    const-wide v5, 0x2d5ed4d038230125L    # 3.78384360074167E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 22
    :goto_3
    sget-object v0, Lcom/e39/ak/e39ibus/app/t1/c;->j:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const v1, 0x7f1201ed

    invoke-static {v1}, Lcom/e39/ak/e39ibus/app/t1/c;->x(I)Ljava/lang/String;

    move-result-object v1

    aget v2, p0, v4

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 23
    aget p0, p0, v4

    const v0, 0x7f1201ec

    if-eqz p0, :cond_9

    .line 24
    sget-object p0, Lcom/e39/ak/e39ibus/app/t1/c;->j:Landroid/content/SharedPreferences;

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/t1/c;->x(I)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p0, v0, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto :goto_4

    .line 25
    :cond_9
    sget-object p0, Lcom/e39/ak/e39ibus/app/t1/c;->j:Landroid/content/SharedPreferences;

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/t1/c;->x(I)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p0, v0, v7}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    :goto_4
    return-void
.end method

.method public static f(Ljava/lang/String;)Z
    .locals 2

    .line 1
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 2
    sput-boolean v1, Lcom/e39/ak/e39ibus/app/t1/c;->f:Z

    const/4 p0, 0x0

    return p0

    .line 3
    :cond_0
    sget-object v0, Lcom/e39/ak/e39ibus/app/t1/c;->d:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    xor-int/2addr v0, v1

    sput-boolean v0, Lcom/e39/ak/e39ibus/app/t1/c;->f:Z

    .line 4
    sget-object v0, Lcom/e39/ak/e39ibus/app/t1/c;->d:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static g(Ljava/lang/String;)Z
    .locals 2

    .line 1
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 2
    sput-boolean v1, Lcom/e39/ak/e39ibus/app/t1/c;->f:Z

    const/4 p0, 0x0

    return p0

    .line 3
    :cond_0
    sget-object v0, Lcom/e39/ak/e39ibus/app/t1/c;->e:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    xor-int/2addr v0, v1

    sput-boolean v0, Lcom/e39/ak/e39ibus/app/t1/c;->f:Z

    .line 4
    sget-object v0, Lcom/e39/ak/e39ibus/app/t1/c;->e:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static h()V
    .locals 2

    const/4 v0, 0x5

    new-array v0, v0, [I

    .line 1
    fill-array-data v0, :array_0

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/o1;->l0([I)[I

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    return-void

    nop

    :array_0
    .array-data 4
        0xab
        0x3
        0xaa
        0xe1
        0x0
    .end array-data
.end method

.method public static i(Z)V
    .locals 5

    if-eqz p0, :cond_0

    const/16 p0, 0x10

    goto :goto_0

    :cond_0
    const/16 p0, 0x20

    :goto_0
    const/4 v0, 0x6

    new-array v0, v0, [I

    const/16 v1, 0xab

    const/4 v2, 0x0

    aput v1, v0, v2

    const/4 v1, 0x1

    const/4 v3, 0x4

    aput v3, v0, v1

    const/4 v1, 0x2

    const/16 v4, 0xaa

    aput v4, v0, v1

    const/4 v1, 0x3

    const/16 v4, 0xd2

    aput v4, v0, v1

    aput p0, v0, v3

    const/4 p0, 0x5

    aput v2, v0, p0

    .line 1
    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/o1;->l0([I)[I

    move-result-object p0

    invoke-static {p0, v2}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    return-void
.end method

.method public static j()V
    .locals 2

    const/4 v0, 0x5

    new-array v0, v0, [I

    .line 1
    fill-array-data v0, :array_0

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/o1;->l0([I)[I

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    return-void

    nop

    :array_0
    .array-data 4
        0xab
        0x3
        0xaa
        0xee
        0x0
    .end array-data
.end method

.method public static k(Ljava/lang/String;ZZZILjava/lang/String;Ljava/lang/String;)[I
    .locals 7

    .line 1
    invoke-static {p5, p6}, Lcom/e39/ak/e39ibus/app/t1/c;->E(Ljava/lang/String;Ljava/lang/String;)[I

    move-result-object p5

    const/16 p6, 0xc

    new-array p6, p6, [I

    const/4 v0, 0x0

    aput v0, p6, v0

    const/4 v1, 0x1

    aput v0, p6, v1

    const/4 v2, 0x2

    aput p4, p6, v2

    .line 2
    aget p4, p5, v0

    const/4 v3, 0x3

    aput p4, p6, v3

    aget p4, p5, v1

    const/4 v4, 0x4

    aput p4, p6, v4

    aget p4, p5, v2

    const/4 v5, 0x5

    aput p4, p6, v5

    aget p4, p5, v3

    const/4 p5, 0x6

    aput p4, p6, p5

    const/4 p4, 0x7

    aput v0, p6, p4

    const/16 p4, 0x8

    aput v0, p6, p4

    const/16 p5, 0x9

    aput v0, p6, p5

    const/16 p5, 0xa

    aput v0, p6, p5

    const/16 p5, 0xb

    aput v0, p6, p5

    const-wide v5, 0x2d5ed00838230125L    # 3.7815514519984128E-90

    .line 3
    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p5

    invoke-virtual {p0, p5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p5

    if-nez p5, :cond_4

    const-wide v5, 0x2d5ed00438230125L    # 3.7815439613162452E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p5

    invoke-virtual {p0, p5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p5

    if-nez p5, :cond_4

    const-wide v5, 0x2d5ed00038230125L    # 3.7815364706340777E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p5

    invoke-virtual {p0, p5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p5

    if-eqz p5, :cond_0

    goto :goto_1

    :cond_0
    const-wide v5, 0x2d5ed0fc38230125L    # 3.7820083836106307E-90

    .line 4
    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p5

    invoke-virtual {p0, p5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p5

    if-nez p5, :cond_3

    const-wide v5, 0x2d5ed0f838230125L    # 3.782000892928463E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p5

    invoke-virtual {p0, p5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p5

    if-eqz p5, :cond_1

    goto :goto_0

    :cond_1
    const-wide v4, 0x2d5ed0ec38230125L    # 3.7819784208819607E-90

    .line 5
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p5

    invoke-virtual {p0, p5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2

    .line 6
    aget p0, p6, v1

    or-int/2addr p0, v1

    aput p0, p6, v1

    goto :goto_2

    .line 7
    :cond_2
    sget-boolean p0, Lcom/e39/ak/e39ibus/app/o1;->O0:Z

    if-eqz p0, :cond_5

    .line 8
    aget p0, p6, v1

    or-int/2addr p0, v1

    aput p0, p6, v1

    .line 9
    aget p0, p6, v1

    or-int/2addr p0, v2

    aput p0, p6, v1

    goto :goto_2

    .line 10
    :cond_3
    :goto_0
    aget p0, p6, v1

    or-int/2addr p0, v4

    aput p0, p6, v1

    goto :goto_2

    .line 11
    :cond_4
    :goto_1
    aget p0, p6, v1

    or-int/2addr p0, v2

    aput p0, p6, v1

    .line 12
    :cond_5
    :goto_2
    sget p0, Lcom/e39/ak/e39ibus/app/o1;->T0:I

    if-eqz p0, :cond_8

    if-ne p0, v2, :cond_6

    goto :goto_3

    :cond_6
    if-eq p0, v1, :cond_7

    if-ne p0, v3, :cond_9

    .line 13
    :cond_7
    aget p0, p6, v1

    or-int/lit8 p0, p0, 0x10

    aput p0, p6, v1

    goto :goto_4

    .line 14
    :cond_8
    :goto_3
    aget p0, p6, v1

    or-int/2addr p0, p4

    aput p0, p6, v1

    :cond_9
    :goto_4
    if-eqz p1, :cond_a

    .line 15
    aget p0, p6, v1

    or-int/lit8 p0, p0, 0x40

    aput p0, p6, v1

    :cond_a
    if-eqz p2, :cond_b

    .line 16
    aget p0, p6, v1

    or-int/lit16 p0, p0, 0x80

    aput p0, p6, v1

    :cond_b
    if-nez p3, :cond_c

    .line 17
    aget p0, p6, v0

    or-int/2addr p0, v1

    aput p0, p6, v0

    :cond_c
    return-object p6
.end method

.method public static l(Ljava/lang/String;Ljava/lang/Object;Landroid/content/Context;)[I
    .locals 17

    move-object/from16 v0, p0

    .line 1
    sput-object p2, Lcom/e39/ak/e39ibus/app/t1/c;->i:Landroid/content/Context;

    .line 2
    invoke-static/range {p2 .. p2}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    sput-object v1, Lcom/e39/ak/e39ibus/app/t1/c;->j:Landroid/content/SharedPreferences;

    const v1, 0x7f12020b

    .line 3
    invoke-static {v1}, Lcom/e39/ak/e39ibus/app/t1/c;->x(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 4
    invoke-virtual/range {p1 .. p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    .line 5
    :cond_0
    sget-object v2, Lcom/e39/ak/e39ibus/app/t1/c;->j:Landroid/content/SharedPreferences;

    invoke-static {v1}, Lcom/e39/ak/e39ibus/app/t1/c;->x(I)Ljava/lang/String;

    move-result-object v1

    const-wide v3, 0x2d5ed57638230125L    # 3.7841544640516216E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v1, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :goto_0
    move-object v2, v1

    const v1, 0x7f12020e

    .line 6
    invoke-static {v1}, Lcom/e39/ak/e39ibus/app/t1/c;->x(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const/4 v4, 0x0

    if-eqz v3, :cond_1

    .line 7
    invoke-virtual/range {p1 .. p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v1

    goto :goto_1

    .line 8
    :cond_1
    sget-object v3, Lcom/e39/ak/e39ibus/app/t1/c;->j:Landroid/content/SharedPreferences;

    invoke-static {v1}, Lcom/e39/ak/e39ibus/app/t1/c;->x(I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v3, v1, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    :goto_1
    move v3, v1

    const v1, 0x7f12021d

    .line 9
    invoke-static {v1}, Lcom/e39/ak/e39ibus/app/t1/c;->x(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    .line 10
    invoke-virtual/range {p1 .. p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v1

    goto :goto_2

    .line 11
    :cond_2
    sget-object v5, Lcom/e39/ak/e39ibus/app/t1/c;->j:Landroid/content/SharedPreferences;

    invoke-static {v1}, Lcom/e39/ak/e39ibus/app/t1/c;->x(I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v5, v1, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    :goto_2
    const v5, 0x7f12020d

    .line 12
    invoke-static {v5}, Lcom/e39/ak/e39ibus/app/t1/c;->x(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_3

    .line 13
    invoke-virtual/range {p1 .. p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v5

    goto :goto_3

    .line 14
    :cond_3
    sget-object v6, Lcom/e39/ak/e39ibus/app/t1/c;->j:Landroid/content/SharedPreferences;

    invoke-static {v5}, Lcom/e39/ak/e39ibus/app/t1/c;->x(I)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v6, v5, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v5

    :goto_3
    const v6, 0x7f12018c

    .line 15
    invoke-static {v6}, Lcom/e39/ak/e39ibus/app/t1/c;->x(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_4

    .line 16
    invoke-virtual/range {p1 .. p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v6

    goto :goto_4

    .line 17
    :cond_4
    sget-object v7, Lcom/e39/ak/e39ibus/app/t1/c;->j:Landroid/content/SharedPreferences;

    invoke-static {v6}, Lcom/e39/ak/e39ibus/app/t1/c;->x(I)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v7, v6, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v6

    :goto_4
    const v7, 0x7f120193

    .line 18
    invoke-static {v7}, Lcom/e39/ak/e39ibus/app/t1/c;->x(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_5

    .line 19
    invoke-virtual/range {p1 .. p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v7

    goto :goto_5

    .line 20
    :cond_5
    sget-object v8, Lcom/e39/ak/e39ibus/app/t1/c;->j:Landroid/content/SharedPreferences;

    invoke-static {v7}, Lcom/e39/ak/e39ibus/app/t1/c;->x(I)Ljava/lang/String;

    move-result-object v7

    invoke-interface {v8, v7, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v7

    :goto_5
    const v8, 0x7f1201f5

    .line 21
    invoke-static {v8}, Lcom/e39/ak/e39ibus/app/t1/c;->x(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_6

    .line 22
    invoke-virtual/range {p1 .. p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v8

    goto :goto_6

    .line 23
    :cond_6
    sget-object v9, Lcom/e39/ak/e39ibus/app/t1/c;->j:Landroid/content/SharedPreferences;

    invoke-static {v8}, Lcom/e39/ak/e39ibus/app/t1/c;->x(I)Ljava/lang/String;

    move-result-object v8

    invoke-interface {v9, v8, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v8

    :goto_6
    const v9, 0x7f120182

    .line 24
    invoke-static {v9}, Lcom/e39/ak/e39ibus/app/t1/c;->x(I)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_7

    .line 25
    invoke-virtual/range {p1 .. p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v9

    goto :goto_7

    .line 26
    :cond_7
    sget-object v10, Lcom/e39/ak/e39ibus/app/t1/c;->j:Landroid/content/SharedPreferences;

    invoke-static {v9}, Lcom/e39/ak/e39ibus/app/t1/c;->x(I)Ljava/lang/String;

    move-result-object v9

    const-wide v11, 0x2d5ed57038230125L    # 3.7841432280283704E-90

    invoke-static {v11, v12}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v11

    invoke-interface {v10, v9, v11}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    :goto_7
    move-object v10, v9

    const v9, 0x7f12017d

    .line 27
    invoke-static {v9}, Lcom/e39/ak/e39ibus/app/t1/c;->x(I)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v11, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_8

    .line 28
    invoke-virtual/range {p1 .. p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v9

    goto :goto_8

    .line 29
    :cond_8
    sget-object v11, Lcom/e39/ak/e39ibus/app/t1/c;->j:Landroid/content/SharedPreferences;

    invoke-static {v9}, Lcom/e39/ak/e39ibus/app/t1/c;->x(I)Ljava/lang/String;

    move-result-object v9

    const-wide v12, 0x2d5ed56c38230125L    # 3.784135737346203E-90

    invoke-static {v12, v13}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v12

    invoke-interface {v11, v9, v12}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    :goto_8
    const v11, 0x7f1201e9

    .line 30
    invoke-static {v11}, Lcom/e39/ak/e39ibus/app/t1/c;->x(I)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v12, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 31
    invoke-virtual/range {p1 .. p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v0

    goto :goto_9

    .line 32
    :cond_9
    sget-object v0, Lcom/e39/ak/e39ibus/app/t1/c;->j:Landroid/content/SharedPreferences;

    invoke-static {v11}, Lcom/e39/ak/e39ibus/app/t1/c;->x(I)Ljava/lang/String;

    move-result-object v11

    invoke-interface {v0, v11, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    :goto_9
    move v13, v0

    const-wide v11, 0x2d5ed56e38230125L    # 3.7841394826872866E-90

    .line 33
    invoke-static {v11, v12}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v9, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v11, 0x1

    if-eqz v0, :cond_a

    :goto_a
    const/4 v12, 0x0

    goto :goto_c

    :cond_a
    const-wide v14, 0x2d5ed56838230125L    # 3.7841282466640353E-90

    .line 34
    invoke-static {v14, v15}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v9, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    const/4 v11, 0x0

    :goto_b
    const/4 v12, 0x1

    goto :goto_c

    :cond_b
    const-wide v14, 0x2d5ed56a38230125L    # 3.784131992005119E-90

    .line 35
    invoke-static {v14, v15}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v9, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    goto :goto_b

    :cond_c
    const/4 v11, 0x0

    goto :goto_a

    :goto_c
    move v4, v1

    .line 36
    invoke-static/range {v2 .. v8}, Lcom/e39/ak/e39ibus/app/t1/c;->F(Ljava/lang/String;ZZZZZZ)I

    move-result v14

    sget-object v0, Lcom/e39/ak/e39ibus/app/t1/c;->j:Landroid/content/SharedPreferences;

    const v1, 0x7f1201a9

    invoke-static {v1}, Lcom/e39/ak/e39ibus/app/t1/c;->x(I)Ljava/lang/String;

    move-result-object v1

    const-wide v2, 0x2d5ed56438230125L    # 3.784120755981868E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    sget-object v0, Lcom/e39/ak/e39ibus/app/t1/c;->j:Landroid/content/SharedPreferences;

    const v1, 0x7f1201aa

    invoke-static {v1}, Lcom/e39/ak/e39ibus/app/t1/c;->x(I)Ljava/lang/String;

    move-result-object v1

    const-wide v2, 0x2d5ed56238230125L    # 3.784117010640784E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v16

    invoke-static/range {v10 .. v16}, Lcom/e39/ak/e39ibus/app/t1/c;->k(Ljava/lang/String;ZZZILjava/lang/String;Ljava/lang/String;)[I

    move-result-object v0

    return-object v0
.end method

.method public static m([I)Landroid/os/Bundle;
    .locals 7

    .line 1
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-wide v1, 0x2d5ed6ec38230125L    # 3.7848548428342836E-90

    .line 2
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v3, 0x4

    aget v3, p0, v3

    mul-int/lit16 v3, v3, 0x100

    const/4 v4, 0x5

    aget v4, p0, v4

    add-int/2addr v3, v4

    int-to-float v3, v3

    const/high16 v4, 0x41200000    # 10.0f

    div-float/2addr v3, v4

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-wide v3, 0x2d5ed6ea38230125L    # 3.7848510974932E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 3
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v2, 0x0

    :goto_0
    const/4 v3, 0x3

    if-ge v2, v3, :cond_1

    add-int/lit8 v3, v2, 0x6

    .line 4
    aget v3, p0, v3

    invoke-static {v3}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v3

    .line 5
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    const/4 v5, 0x1

    if-ne v4, v5, :cond_0

    .line 6
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v5, 0x2d5ed6e738230125L    # 3.784845479481574E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 7
    :cond_0
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v3, 0x2d5ed6e138230125L    # 3.784834243458323E-90

    .line 8
    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    const-wide v2, 0x2d5ed6e338230125L    # 3.7848379887994067E-90

    .line 9
    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, p0, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method public static n([I)Landroid/os/Bundle;
    .locals 13

    .line 1
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const/4 v1, 0x4

    .line 2
    aget v1, p0, v1

    mul-int/lit16 v1, v1, 0x100

    const/4 v2, 0x5

    aget v2, p0, v2

    add-int/2addr v1, v2

    const/4 v2, 0x6

    .line 3
    aget v2, p0, v2

    mul-int/lit16 v2, v2, 0x100

    const/4 v3, 0x7

    aget v3, p0, v3

    add-int/2addr v2, v3

    const/16 v3, 0x8

    .line 4
    aget v3, p0, v3

    mul-int/lit16 v3, v3, 0x100

    const/16 v4, 0x9

    aget v4, p0, v4

    add-int/2addr v3, v4

    const/16 v4, 0xa

    .line 5
    aget v4, p0, v4

    mul-int/lit16 v4, v4, 0x100

    const/16 v5, 0xb

    aget v5, p0, v5

    add-int/2addr v4, v5

    const/16 v5, 0xc

    .line 6
    aget v5, p0, v5

    mul-int/lit16 v5, v5, 0x100

    const/16 v6, 0xd

    aget v6, p0, v6

    add-int/2addr v5, v6

    const/16 v6, 0xe

    .line 7
    aget v6, p0, v6

    mul-int/lit16 v6, v6, 0x100

    const/16 v7, 0xf

    aget v7, p0, v7

    add-int/2addr v6, v7

    const/16 v7, 0x10

    .line 8
    aget v7, p0, v7

    mul-int/lit16 v7, v7, 0x100

    const/16 v8, 0x11

    aget v8, p0, v8

    add-int/2addr v7, v8

    const/16 v8, 0x12

    .line 9
    aget v8, p0, v8

    mul-int/lit16 v8, v8, 0x100

    const/16 v9, 0x13

    aget v9, p0, v9

    add-int/2addr v8, v9

    const/16 v9, 0x14

    .line 10
    aget v9, p0, v9

    mul-int/lit16 v9, v9, 0x100

    const/16 v10, 0x15

    aget v10, p0, v10

    add-int/2addr v9, v10

    const/16 v10, 0x16

    .line 11
    aget v10, p0, v10

    mul-int/lit16 v10, v10, 0x100

    const/16 v11, 0x17

    aget p0, p0, v11

    add-int/2addr v10, p0

    const-wide v11, 0x2d5ed78938230125L    # 3.7851488521093582E-90

    .line 12
    invoke-static {v11, v12}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-wide v11, 0x2d5ed67538230125L    # 3.7846319950398002E-90

    .line 13
    invoke-static {v11, v12}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-wide v1, 0x2d5ed66638230125L    # 3.784603904981672E-90

    .line 14
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0, v3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-wide v1, 0x2d5ed65338230125L    # 3.7845683242413764E-90

    .line 15
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0, v4}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-wide v1, 0x2d5ed63e38230125L    # 3.784528998159997E-90

    .line 16
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0, v5}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-wide v1, 0x2d5ed62a38230125L    # 3.7844915447491595E-90

    .line 17
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0, v6}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-wide v1, 0x2d5ed61438230125L    # 3.784450345997238E-90

    .line 18
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0, v7}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-wide v1, 0x2d5ed60e38230125L    # 3.784439109973987E-90

    .line 19
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0, v8}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-wide v1, 0x2d5ed60038230125L    # 3.7844128925864006E-90

    .line 20
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0, v9}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-wide v1, 0x2d5ed6fa38230125L    # 3.78488106022187E-90

    .line 21
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0, v10}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    return-object v0
.end method

.method public static o()V
    .locals 2

    const/4 v0, 0x5

    new-array v0, v0, [I

    .line 1
    fill-array-data v0, :array_0

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/o1;->l0([I)[I

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    return-void

    nop

    :array_0
    .array-data 4
        0xab
        0x3
        0xaa
        0xec
        0x0
    .end array-data
.end method

.method public static p()V
    .locals 2

    const/4 v0, 0x5

    new-array v0, v0, [I

    .line 1
    fill-array-data v0, :array_0

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/o1;->l0([I)[I

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    return-void

    nop

    :array_0
    .array-data 4
        0xab
        0x3
        0xaa
        0x21
        0x0
    .end array-data
.end method

.method public static q(Landroid/content/Context;)[I
    .locals 6

    .line 1
    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const v1, 0x7f1201ca

    .line 2
    invoke-virtual {p0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_0

    const v1, 0x7f1201c9

    .line 3
    invoke-virtual {p0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-wide v3, 0x2d5ed54638230125L    # 3.7840645758656115E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    const/4 v3, 0x3

    new-array v3, v3, [I

    aput v1, v3, v2

    const/4 v1, 0x1

    const v2, 0x7f120190

    .line 4
    invoke-virtual {p0, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-wide v4, 0x2d5ed54038230125L    # 3.7840533398423603E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v0, v2, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    aput v2, v3, v1

    const/4 v1, 0x2

    const v2, 0x7f12018b

    invoke-virtual {p0, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    const-wide v4, 0x2d5ed54238230125L    # 3.784057085183444E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, p0, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    aput p0, v3, v1

    return-object v3
.end method

.method public static r(ILandroid/content/Context;Ljava/lang/String;Ljava/lang/Object;)[I
    .locals 20

    move-object/from16 v0, p1

    move-object/from16 v1, p2

    .line 1
    sput-object v0, Lcom/e39/ak/e39ibus/app/t1/c;->i:Landroid/content/Context;

    const/4 v2, 0x1

    add-int/lit8 v3, p0, -0x1

    .line 2
    invoke-static/range {p1 .. p1}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v4

    const v5, 0x7f12025b

    .line 3
    invoke-virtual {v0, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    const-wide v7, 0x2d5ed5e338230125L    # 3.784358585140686E-90

    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v7

    add-int/lit8 v8, v3, 0x1

    invoke-static {v8}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v6, v7, v9}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_0

    .line 4
    invoke-virtual/range {p3 .. p3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    const-wide v6, 0x2d5ed5dd38230125L    # 3.784347349117435E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    goto :goto_0

    .line 5
    :cond_0
    invoke-virtual {v0, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    const-wide v6, 0x2d5ed5df38230125L    # 3.7843510944585187E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    invoke-static {v8}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v6, v7}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v5

    const-wide v6, 0x2d5ed5d938230125L    # 3.7843398584352674E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v4, v5, v6}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-wide v6, 0x2d5ed5d738230125L    # 3.7843361130941837E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    :goto_0
    const/4 v6, 0x0

    .line 6
    aget-object v7, v5, v6

    invoke-static {v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v7

    .line 7
    aget-object v5, v5, v2

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    .line 8
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v9

    const/16 v10, 0xb

    .line 9
    invoke-virtual {v9, v10, v7}, Ljava/util/Calendar;->set(II)V

    const/16 v7, 0xc

    .line 10
    invoke-virtual {v9, v7, v5}, Ljava/util/Calendar;->set(II)V

    const-wide v11, 0x2d5ed5d138230125L    # 3.7843248770709324E-90

    .line 11
    invoke-static {v11, v12}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object v5

    invoke-static {v5}, Ljava/util/Calendar;->getInstance(Ljava/util/TimeZone;)Ljava/util/Calendar;

    move-result-object v5

    .line 12
    invoke-virtual {v9}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v11

    invoke-virtual {v5, v11, v12}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 13
    invoke-virtual {v5, v10}, Ljava/util/Calendar;->get(I)I

    move-result v10

    .line 14
    invoke-virtual {v5, v7}, Ljava/util/Calendar;->get(I)I

    move-result v7

    const v11, 0x7f120257

    .line 15
    invoke-static {v11}, Lcom/e39/ak/e39ibus/app/t1/c;->x(I)Ljava/lang/String;

    move-result-object v12

    const-wide v13, 0x2d5ed5cd38230125L    # 3.784317386388765E-90

    invoke-static {v13, v14}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v13

    invoke-static {v8}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v12, v13, v14}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v12, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_1

    .line 16
    invoke-virtual/range {p3 .. p3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v11

    goto :goto_1

    .line 17
    :cond_1
    invoke-static {v11}, Lcom/e39/ak/e39ibus/app/t1/c;->x(I)Ljava/lang/String;

    move-result-object v11

    const-wide v12, 0x2d5ed5cf38230125L    # 3.7843211317298487E-90

    invoke-static {v12, v13}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v12

    invoke-static {v8}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v11, v12, v13}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v11

    invoke-interface {v4, v11, v6}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v11

    :goto_1
    const v12, 0x7f120259

    .line 18
    invoke-virtual {v0, v12}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v13

    const-wide v14, 0x2d5ed5c938230125L    # 3.7843098957065974E-90

    invoke-static {v14, v15}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v14

    invoke-static {v8}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v13, v14, v15}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v13, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_2

    .line 19
    invoke-virtual/range {p3 .. p3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v12

    goto :goto_2

    .line 20
    :cond_2
    invoke-virtual {v0, v12}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v12

    const-wide v13, 0x2d5ed5cb38230125L    # 3.784313641047681E-90

    invoke-static {v13, v14}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v13

    invoke-static {v8}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v12, v13, v14}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v12

    const-wide v13, 0x2d5ed5c538230125L    # 3.78430240502443E-90

    invoke-static {v13, v14}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v13

    invoke-interface {v4, v12, v13}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v12

    :goto_2
    const v13, 0x7f12025a

    .line 21
    invoke-virtual {v0, v13}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v14

    const-wide v15, 0x2d5ed5c638230125L    # 3.7843042776949718E-90

    invoke-static/range {v15 .. v16}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v15

    invoke-static {v8}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v14, v15, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 22
    invoke-virtual/range {p3 .. p3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v2

    goto :goto_3

    .line 23
    :cond_3
    invoke-virtual {v0, v13}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-wide v13, 0x2d5ed5c038230125L    # 3.7842930416717205E-90

    invoke-static {v13, v14}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v13

    invoke-static {v8}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v2, v13, v14}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v4, v2, v6}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    :goto_3
    const v13, 0x7f120258

    .line 24
    invoke-virtual {v0, v13}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v14

    const-wide v17, 0x2d5ed5c238230125L    # 3.7842967870128043E-90

    invoke-static/range {v17 .. v18}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v15

    invoke-static {v8}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v14, v15, v6}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_4

    .line 25
    move-object/from16 v6, p3

    check-cast v6, Ljava/util/Set;

    goto :goto_4

    .line 26
    :cond_4
    invoke-virtual {v0, v13}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    const-wide v13, 0x2d5ed5bc38230125L    # 3.784285550989553E-90

    invoke-static {v13, v14}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v13

    invoke-static {v8}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v6, v13, v14}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v6

    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v13

    invoke-interface {v4, v6, v13}, Landroid/content/SharedPreferences;->getStringSet(Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;

    move-result-object v6

    .line 27
    :goto_4
    invoke-interface {v6}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_5
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    const/4 v15, 0x2

    if-eqz v13, :cond_c

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/String;

    .line 28
    invoke-static {v13}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v13

    const/4 v14, 0x7

    invoke-virtual {v9, v14, v13}, Ljava/util/Calendar;->set(II)V

    move/from16 v19, v12

    .line 29
    invoke-virtual {v9}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v12

    invoke-virtual {v5, v12, v13}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 30
    invoke-virtual {v5, v14}, Ljava/util/Calendar;->get(I)I

    move-result v12

    const/4 v13, 0x1

    if-ne v12, v13, :cond_5

    or-int/lit8 v2, v2, 0x2

    .line 31
    :cond_5
    invoke-virtual {v5, v14}, Ljava/util/Calendar;->get(I)I

    move-result v12

    if-ne v12, v15, :cond_6

    or-int/lit8 v2, v2, 0x4

    .line 32
    :cond_6
    invoke-virtual {v5, v14}, Ljava/util/Calendar;->get(I)I

    move-result v12

    const/4 v13, 0x3

    if-ne v12, v13, :cond_7

    or-int/lit8 v2, v2, 0x8

    .line 33
    :cond_7
    invoke-virtual {v5, v14}, Ljava/util/Calendar;->get(I)I

    move-result v12

    const/4 v13, 0x4

    if-ne v12, v13, :cond_8

    or-int/lit8 v2, v2, 0x10

    .line 34
    :cond_8
    invoke-virtual {v5, v14}, Ljava/util/Calendar;->get(I)I

    move-result v12

    const/4 v13, 0x5

    if-ne v12, v13, :cond_9

    or-int/lit8 v2, v2, 0x20

    .line 35
    :cond_9
    invoke-virtual {v5, v14}, Ljava/util/Calendar;->get(I)I

    move-result v12

    const/4 v13, 0x6

    if-ne v12, v13, :cond_a

    or-int/lit8 v2, v2, 0x40

    .line 36
    :cond_a
    invoke-virtual {v5, v14}, Ljava/util/Calendar;->get(I)I

    move-result v12

    if-ne v12, v14, :cond_b

    or-int/lit16 v2, v2, 0x80

    :cond_b
    move/from16 v12, v19

    goto :goto_5

    :cond_c
    move/from16 v19, v12

    const v5, 0x7f12025c

    .line 37
    invoke-virtual {v0, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    const-wide v12, 0x2d5ed5be38230125L    # 3.7842892963306368E-90

    invoke-static {v12, v13}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v9

    invoke-static {v8}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v6, v9, v12}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_d

    .line 38
    move-object/from16 v1, p3

    check-cast v1, Ljava/util/Set;

    goto :goto_6

    .line 39
    :cond_d
    invoke-virtual {v0, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-wide v5, 0x2d5ed5b838230125L    # 3.7842780603073855E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-static {v8}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1, v5, v6}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v5

    invoke-interface {v4, v1, v5}, Landroid/content/SharedPreferences;->getStringSet(Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;

    move-result-object v1

    :goto_6
    const v4, 0x7f1201e9

    .line 40
    invoke-virtual {v0, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-interface {v1, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    const-wide v4, 0x2d5ed5ba38230125L    # 3.7842818056484692E-90

    .line 41
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v1, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_e

    or-int/lit8 v0, v0, 0x2

    :cond_e
    const-wide v4, 0x2d5ed5b338230125L    # 3.784268696954676E-90

    .line 42
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v1, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_f

    or-int/lit8 v0, v0, 0x4

    :cond_f
    const-wide v4, 0x2d5ed5aa38230125L    # 3.784251842919799E-90

    .line 43
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v1, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_10

    or-int/lit8 v0, v0, 0x8

    :cond_10
    const-wide v4, 0x2d5ed59d38230125L    # 3.784227498202755E-90

    .line 44
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v1, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_11

    or-int/lit8 v0, v0, 0x10

    :cond_11
    const-wide v4, 0x2d5ed59438230125L    # 3.784210644167878E-90

    .line 45
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v1, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_12

    or-int/lit8 v0, v0, 0x20

    :cond_12
    const-wide v4, 0x2d5ed58f38230125L    # 3.7842012808151685E-90

    .line 46
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v1, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_13

    or-int/lit8 v0, v0, 0x40

    :cond_13
    if-eqz v11, :cond_14

    or-int/lit16 v0, v0, 0x80

    :cond_14
    const/4 v1, 0x6

    new-array v1, v1, [I

    const/4 v4, 0x0

    aput v3, v1, v4

    const/4 v3, 0x1

    aput v10, v1, v3

    aput v7, v1, v15

    const/4 v3, 0x3

    aput v19, v1, v3

    const/4 v3, 0x4

    aput v2, v1, v3

    const/4 v2, 0x5

    aput v0, v1, v2

    return-object v1
.end method

.method public static s()V
    .locals 2

    const/4 v0, 0x5

    new-array v0, v0, [I

    .line 1
    fill-array-data v0, :array_0

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/o1;->l0([I)[I

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    return-void

    nop

    :array_0
    .array-data 4
        0xab
        0x3
        0xaa
        0xf1
        0x0
    .end array-data
.end method

.method public static t()V
    .locals 2

    const/4 v0, 0x5

    new-array v0, v0, [I

    .line 1
    fill-array-data v0, :array_0

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/o1;->l0([I)[I

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    return-void

    nop

    :array_0
    .array-data 4
        0xab
        0x3
        0xaa
        0x41
        0x0
    .end array-data
.end method

.method public static u(Ljava/lang/String;Ljava/lang/Object;)[I
    .locals 11

    const v0, 0x7f1201a4

    .line 1
    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/t1/c;->x(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 2
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    goto :goto_0

    .line 3
    :cond_0
    sget-object v1, Lcom/e39/ak/e39ibus/app/t1/c;->j:Landroid/content/SharedPreferences;

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/t1/c;->x(I)Ljava/lang/String;

    move-result-object v0

    const-wide v2, 0x2d5ed41438230125L    # 3.783491538679797E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v0, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    :goto_0
    const v1, 0x7f120298

    .line 4
    invoke-static {v1}, Lcom/e39/ak/e39ibus/app/t1/c;->x(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_1

    .line 5
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    div-int/lit8 v1, v1, 0xa

    goto :goto_1

    .line 6
    :cond_1
    sget-object v2, Lcom/e39/ak/e39ibus/app/t1/c;->j:Landroid/content/SharedPreferences;

    invoke-static {v1}, Lcom/e39/ak/e39ibus/app/t1/c;->x(I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v2, v1, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    div-int/lit8 v1, v1, 0xa

    :goto_1
    const v2, 0x7f1201bb

    .line 7
    invoke-static {v2}, Lcom/e39/ak/e39ibus/app/t1/c;->x(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 8
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v2

    goto :goto_2

    .line 9
    :cond_2
    sget-object v4, Lcom/e39/ak/e39ibus/app/t1/c;->j:Landroid/content/SharedPreferences;

    invoke-static {v2}, Lcom/e39/ak/e39ibus/app/t1/c;->x(I)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v4, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    :goto_2
    const v4, 0x7f1201bd

    .line 10
    invoke-static {v4}, Lcom/e39/ak/e39ibus/app/t1/c;->x(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3

    .line 11
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v4

    goto :goto_3

    .line 12
    :cond_3
    sget-object v5, Lcom/e39/ak/e39ibus/app/t1/c;->j:Landroid/content/SharedPreferences;

    invoke-static {v4}, Lcom/e39/ak/e39ibus/app/t1/c;->x(I)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v5, v4, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v4

    :goto_3
    const v5, 0x7f120296

    .line 13
    invoke-static {v5}, Lcom/e39/ak/e39ibus/app/t1/c;->x(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_4

    .line 14
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    div-int/lit8 v5, v5, 0x14

    goto :goto_4

    .line 15
    :cond_4
    sget-object v6, Lcom/e39/ak/e39ibus/app/t1/c;->j:Landroid/content/SharedPreferences;

    invoke-static {v5}, Lcom/e39/ak/e39ibus/app/t1/c;->x(I)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v6, v5, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v5

    div-int/lit8 v5, v5, 0x14

    :goto_4
    const v6, 0x7f1201c0

    .line 16
    invoke-static {v6}, Lcom/e39/ak/e39ibus/app/t1/c;->x(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_5

    .line 17
    move-object v6, p1

    check-cast v6, Ljava/util/Set;

    goto :goto_5

    .line 18
    :cond_5
    sget-object v7, Lcom/e39/ak/e39ibus/app/t1/c;->j:Landroid/content/SharedPreferences;

    invoke-static {v6}, Lcom/e39/ak/e39ibus/app/t1/c;->x(I)Ljava/lang/String;

    move-result-object v6

    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v8

    invoke-interface {v7, v6, v8}, Landroid/content/SharedPreferences;->getStringSet(Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;

    move-result-object v6

    :goto_5
    const v7, 0x7f1204be

    .line 19
    invoke-static {v7}, Lcom/e39/ak/e39ibus/app/t1/c;->x(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_6

    .line 20
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v7

    goto :goto_6

    .line 21
    :cond_6
    sget-object v8, Lcom/e39/ak/e39ibus/app/t1/c;->j:Landroid/content/SharedPreferences;

    invoke-static {v7}, Lcom/e39/ak/e39ibus/app/t1/c;->x(I)Ljava/lang/String;

    move-result-object v7

    const-wide v9, 0x2d5ed41638230125L    # 3.783495284020881E-90

    invoke-static {v9, v10}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v9

    invoke-interface {v8, v7, v9}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v7

    :goto_6
    const v8, 0x7f1201ec

    .line 22
    invoke-static {v8}, Lcom/e39/ak/e39ibus/app/t1/c;->x(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_7

    .line 23
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result p0

    goto :goto_7

    .line 24
    :cond_7
    sget-object p0, Lcom/e39/ak/e39ibus/app/t1/c;->j:Landroid/content/SharedPreferences;

    invoke-static {v8}, Lcom/e39/ak/e39ibus/app/t1/c;->x(I)Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    :goto_7
    if-eqz v4, :cond_8

    or-int/lit8 v1, v1, 0x10

    :cond_8
    if-eqz v2, :cond_9

    or-int/lit8 v1, v1, 0x20

    :cond_9
    const-wide v8, 0x2d5ed41038230125L    # 3.7834840479976297E-90

    .line 25
    invoke-static {v8, v9}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    invoke-interface {v6, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    const-wide v8, 0x2d5ed40a38230125L    # 3.7834728119743784E-90

    .line 26
    invoke-static {v8, v9}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v6, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_a

    or-int/lit8 p1, p1, 0x2

    :cond_a
    const-wide v8, 0x2d5ed4fd38230125L    # 3.7839278709160545E-90

    .line 27
    invoke-static {v8, v9}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v6, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_b

    or-int/lit8 p1, p1, 0x4

    :cond_b
    const-wide v8, 0x2d5ed4f938230125L    # 3.783920380233887E-90

    .line 28
    invoke-static {v8, v9}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v6, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_c

    or-int/lit8 p1, p1, 0x8

    :cond_c
    const/4 v2, 0x2

    if-ne v7, v2, :cond_d

    or-int/lit8 p1, p1, 0x10

    :cond_d
    if-eqz p0, :cond_e

    .line 29
    sget-object p0, Lcom/e39/ak/e39ibus/app/t1/c;->j:Landroid/content/SharedPreferences;

    const v4, 0x7f1201ed

    invoke-static {v4}, Lcom/e39/ak/e39ibus/app/t1/c;->x(I)Ljava/lang/String;

    move-result-object v4

    invoke-interface {p0, v4, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0

    goto :goto_8

    :cond_e
    const/4 p0, 0x0

    :goto_8
    const/16 v4, 0x8

    new-array v4, v4, [I

    aput v0, v4, v3

    const/4 v0, 0x1

    aput v1, v4, v0

    aput v5, v4, v2

    const/4 v0, 0x3

    aput p1, v4, v0

    const/4 p1, 0x4

    aput p0, v4, p1

    const/4 p0, 0x5

    aput v3, v4, p0

    const/4 p0, 0x6

    aput v3, v4, p0

    const/4 p0, 0x7

    aput v3, v4, p0

    return-object v4
.end method

.method public static v([ILandroid/content/Context;)Landroid/os/Bundle;
    .locals 14

    .line 1
    sput-object p1, Lcom/e39/ak/e39ibus/app/t1/c;->i:Landroid/content/Context;

    const/4 v0, 0x4

    .line 2
    aget v0, p0, v0

    mul-int/lit16 v0, v0, 0x100

    mul-int/lit16 v0, v0, 0x100

    mul-int/lit16 v0, v0, 0x100

    const/4 v1, 0x5

    aget v1, p0, v1

    mul-int/lit16 v1, v1, 0x100

    mul-int/lit16 v1, v1, 0x100

    add-int/2addr v0, v1

    const/4 v1, 0x6

    aget v1, p0, v1

    mul-int/lit16 v1, v1, 0x100

    add-int/2addr v0, v1

    const/4 v1, 0x7

    aget v1, p0, v1

    add-int/2addr v0, v1

    int-to-long v0, v0

    const-wide/16 v2, 0x3e8

    mul-long v0, v0, v2

    const/16 v4, 0x8

    .line 3
    aget v4, p0, v4

    mul-int/lit16 v4, v4, 0x100

    const/16 v5, 0x9

    aget v5, p0, v5

    add-int/2addr v4, v5

    int-to-float v4, v4

    const/high16 v5, 0x40800000    # 4.0f

    div-float/2addr v4, v5

    .line 4
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const/16 v6, 0xa

    :goto_0
    const/4 v7, 0x2

    const/16 v8, 0x14

    if-ge v6, v8, :cond_2

    .line 5
    new-instance v8, Ljava/lang/StringBuilder;

    aget v9, p0, v6

    invoke-static {v9}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v9

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 6
    invoke-virtual {v8}, Ljava/lang/StringBuilder;->length()I

    move-result v9

    if-ge v9, v7, :cond_0

    const/4 v7, 0x0

    const-wide v9, 0x2d5ed0b738230125L    # 3.781879169343241E-90

    .line 7
    invoke-static {v9, v10}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v7, v9}, Ljava/lang/StringBuilder;->insert(ILjava/lang/String;)Ljava/lang/StringBuilder;

    .line 8
    :cond_0
    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v7, 0x13

    if-eq v6, v7, :cond_1

    const-wide v7, 0x2d5ed0b138230125L    # 3.78186793331999E-90

    .line 9
    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_1
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 10
    :cond_2
    new-instance v6, Landroid/os/Bundle;

    invoke-direct {v6}, Landroid/os/Bundle;-><init>()V

    .line 11
    new-instance v9, Ljava/text/SimpleDateFormat;

    const-wide v10, 0x2d5ed0b338230125L    # 3.7818716786610737E-90

    invoke-static {v10, v11}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v10

    invoke-direct {v9, v10}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    .line 12
    new-instance v10, Ljava/util/Date;

    invoke-direct {v10, v0, v1}, Ljava/util/Date;-><init>(J)V

    .line 13
    invoke-virtual {v9, v10}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v10

    const-wide v11, 0x2d5ed09938230125L    # 3.781822989226985E-90

    .line 14
    invoke-static {v11, v12}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v6, v11, v12}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 15
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const-wide v11, 0x2d5ed08f38230125L    # 3.781804262521566E-90

    invoke-static {v11, v12}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v11

    const-wide v12, 0x2d5ed08938230125L    # 3.781793026498315E-90

    invoke-static {v12, v13}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v5, v11, v12}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 16
    invoke-static {v5}, Lcom/e39/ak/e39ibus/app/t1/c;->g(Ljava/lang/String;)Z

    .line 17
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v11

    if-ne v11, v8, :cond_3

    .line 18
    sput-object v5, Lcom/e39/ak/e39ibus/app/t1/c;->d:Ljava/lang/String;

    :cond_3
    const-wide v11, 0x2d5ed08838230125L    # 3.781791153827773E-90

    .line 19
    invoke-static {v11, v12}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    new-instance v11, Ljava/util/Date;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v12

    invoke-direct {v11, v12, v13}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v9, v11}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v6, v5, v9}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-wide v11, 0x2d5ed77d38230125L    # 3.7851263800628557E-90

    .line 20
    invoke-static {v11, v12}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v6, v5, v10}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-wide v9, 0x2d5ed77138230125L    # 3.785103908016353E-90

    .line 21
    invoke-static {v9, v10}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v6, v5, v4}, Landroid/os/Bundle;->putFloat(Ljava/lang/String;F)V

    .line 22
    aget v4, p0, v8

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    .line 23
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v8, 0x2d5ed76538230125L    # 3.7850814359698507E-90

    invoke-static {v8, v9}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v4, 0x15

    aget v4, p0, v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 24
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v8, 0x2d5ed76738230125L    # 3.7850851813109344E-90

    invoke-static {v8, v9}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v4, 0x16

    aget v4, p0, v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 25
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v8, 0x2d5ed76138230125L    # 3.785073945287683E-90

    invoke-static {v8, v9}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v4, 0x17

    aget v4, p0, v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 26
    sput-object v4, Lcom/e39/ak/e39ibus/app/t1/c;->c:Ljava/lang/String;

    .line 27
    invoke-static {p1}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v5

    invoke-interface {v5}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v5

    const v8, 0x7f1202ae

    invoke-virtual {p1, v8}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-interface {v5, p1, v4}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    const/16 p1, 0x18

    .line 28
    aget p1, p0, p1

    const/16 v5, 0x19

    .line 29
    aget p0, p0, v5

    const-wide v8, 0x2d5ed76338230125L    # 3.785077690628767E-90

    .line 30
    invoke-static {v8, v9}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v6, v5, v4}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-wide v4, 0x2d5ed75238230125L    # 3.785045855229555E-90

    .line 31
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v6, v4, p0}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const/4 p0, 0x1

    if-nez p1, :cond_4

    const-wide v4, 0x2d5ed73f38230125L    # 3.7850102744892594E-90

    .line 32
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    const-wide v4, 0x2d5ed73338230125L    # 3.784987802442757E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v6, p1, v4}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    :cond_4
    if-ne p1, p0, :cond_5

    const-wide v4, 0x2d5ed72c38230125L    # 3.7849746937489637E-90

    .line 33
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    const-wide v4, 0x2d5ed72038230125L    # 3.784952221702461E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v6, p1, v4}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    :cond_5
    if-ne p1, v7, :cond_6

    const-wide v4, 0x2d5ed70c38230125L    # 3.7849147682916236E-90

    .line 34
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    const-wide v4, 0x2d5ed70038230125L    # 3.784892296245121E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v6, p1, v4}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    :cond_6
    const/4 v4, 0x3

    if-ne p1, v4, :cond_7

    const-wide v4, 0x2d5ed7e738230125L    # 3.7853248831402947E-90

    .line 35
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    const-wide v4, 0x2d5ed7db38230125L    # 3.785302411093792E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v6, p1, v4}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    :cond_7
    const-wide v4, 0x2d5ed7c938230125L    # 3.7852687030240384E-90

    .line 36
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v7, 0x2d5ed7bd38230125L    # 3.785246230977536E-90

    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v6, v4, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 37
    :goto_1
    sget-boolean p1, Lcom/e39/ak/e39ibus/app/t1/c;->f:Z

    if-nez p1, :cond_9

    div-long/2addr v0, v2

    const-wide/16 v4, 0xa

    add-long v7, v0, v4

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v9

    div-long/2addr v9, v2

    cmp-long p1, v7, v9

    if-ltz p1, :cond_8

    sub-long v4, v0, v4

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    div-long/2addr v7, v2

    cmp-long p1, v4, v7

    if-lez p1, :cond_9

    :cond_8
    const-wide v4, 0x2d5ed7ac38230125L    # 3.785214395578324E-90

    .line 38
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v7, 0x2d5ed7a038230125L    # 3.7851919235318214E-90

    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    div-long/2addr v7, v2

    sub-long/2addr v7, v0

    invoke-virtual {v4, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 39
    invoke-static {}, Lcom/e39/ak/e39ibus/app/t1/c;->J()V

    const-wide v0, 0x2d5ed79438230125L    # 3.785169451485319E-90

    .line 40
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v6, p1, p0}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    :cond_9
    return-object v6
.end method

.method public static w()V
    .locals 2

    const/4 v0, 0x5

    new-array v0, v0, [I

    .line 1
    fill-array-data v0, :array_0

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/o1;->l0([I)[I

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    return-void

    nop

    :array_0
    .array-data 4
        0xab
        0x3
        0xaa
        0xe0
        0x0
    .end array-data
.end method

.method public static x(I)Ljava/lang/String;
    .locals 1

    .line 1
    sget-object v0, Lcom/e39/ak/e39ibus/app/t1/c;->i:Landroid/content/Context;

    invoke-virtual {v0, p0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static y([I)Ljava/lang/String;
    .locals 5

    const/4 v0, 0x4

    .line 1
    aget v0, p0, v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    .line 2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v2, 0x2d5ed0b938230125L    # 3.781882914684325E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v0, 0x5

    aget v0, p0, v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 3
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v2, 0x2d5ed0bb38230125L    # 3.7818866600254087E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v0, 0x6

    aget v0, p0, v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x7

    .line 4
    aget v2, p0, v1

    const/16 v3, 0x4f

    if-ge v2, v3, :cond_0

    const/4 v2, 0x1

    .line 5
    sput-boolean v2, Lcom/e39/ak/e39ibus/app/t1/c;->k:Z

    .line 6
    :cond_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v3, 0x2d5ed0b538230125L    # 3.7818754240021575E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget p0, p0, v1

    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static z()V
    .locals 2

    const/4 v0, 0x5

    new-array v0, v0, [I

    .line 1
    fill-array-data v0, :array_0

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/o1;->l0([I)[I

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    return-void

    nop

    :array_0
    .array-data 4
        0xab
        0x3
        0xaa
        0x8
        0x0
    .end array-data
.end method
