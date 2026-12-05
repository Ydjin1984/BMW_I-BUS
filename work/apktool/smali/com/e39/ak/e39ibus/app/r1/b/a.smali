.class public Lcom/e39/ak/e39ibus/app/r1/b/a;
.super Ljava/lang/Object;
.source "CodesDSP.java"


# static fields
.field private static final a:[Lcom/e39/ak/e39ibus/app/r1/b/i;

.field private static final b:[Lcom/e39/ak/e39ibus/app/r1/b/i;

.field private static final c:[Lcom/e39/ak/e39ibus/app/r1/b/i;

.field private static final d:[Lcom/e39/ak/e39ibus/app/r1/b/i;

.field private static final e:[Lcom/e39/ak/e39ibus/app/r1/b/i;


# direct methods
.method static constructor <clinit>()V
    .locals 17

    const/4 v0, 0x5

    new-array v1, v0, [Lcom/e39/ak/e39ibus/app/r1/b/i;

    .line 1
    new-instance v2, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/4 v3, 0x1

    const-string v4, "I-BUS-Kollision"

    invoke-direct {v2, v3, v4}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/4 v4, 0x0

    aput-object v2, v1, v4

    new-instance v2, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/4 v5, 0x2

    const-string v6, "kein polling des DSP"

    invoke-direct {v2, v5, v6}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v2, v1, v3

    new-instance v2, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/4 v6, 0x4

    const-string v7, "kein I-BUS Echo am DSP"

    invoke-direct {v2, v6, v7}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v2, v1, v5

    new-instance v2, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v7, "unbekannten Diagnosebefehl erhalten"

    invoke-direct {v2, v0, v7}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/4 v7, 0x3

    aput-object v2, v1, v7

    new-instance v2, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v8, 0xff

    const-string v9, "unbekannter Fehlerort"

    invoke-direct {v2, v8, v9}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v2, v1, v6

    sput-object v1, Lcom/e39/ak/e39ibus/app/r1/b/a;->a:[Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v1, 0xe

    new-array v1, v1, [Lcom/e39/ak/e39ibus/app/r1/b/i;

    .line 2
    new-instance v2, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v10, "Fehler DSP_1"

    invoke-direct {v2, v3, v10}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v2, v1, v4

    new-instance v2, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v11, "Fehler DSP_2"

    invoke-direct {v2, v5, v11}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v2, v1, v3

    new-instance v2, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v12, "Fehler externes RAM"

    invoke-direct {v2, v7, v12}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v2, v1, v5

    new-instance v2, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v13, "Checksummenfehler Controller-Flash"

    invoke-direct {v2, v6, v13}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v2, v1, v7

    new-instance v2, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v13, "Checksummenfehler im internen EEPROM"

    invoke-direct {v2, v0, v13}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v2, v1, v6

    new-instance v2, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/4 v13, 0x6

    const-string v14, "Checksummenfehler im externen EEPROM (Lear)"

    invoke-direct {v2, v13, v14}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v2, v1, v0

    new-instance v2, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/4 v14, 0x7

    const-string v15, "Checksummenfehler im externen EEPROM (BMW)"

    invoke-direct {v2, v14, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v2, v1, v13

    new-instance v2, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v13, 0x8

    const-string v0, "Initialisierungsfehler AK-Receiver"

    invoke-direct {v2, v13, v0}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v2, v1, v14

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v2, 0x9

    const-string v14, "Uebertemperatur InRoom1 - Subwooferabschaltung"

    invoke-direct {v0, v2, v14}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v0, v1, v13

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v14, 0x10

    const-string v13, "Uebertemperatur InRoom2 - Endstufenabschaltung"

    invoke-direct {v0, v14, v13}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v0, v1, v2

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v13, 0x11

    const-string v14, "Uebertemperatur Schaltnetzteil - Subwooferabschaltung"

    invoke-direct {v0, v13, v14}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v13, 0xa

    aput-object v0, v1, v13

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v14, 0x12

    const-string v13, "Unterspannung Klemme 30 bei Selbsttest erkannt"

    invoke-direct {v0, v14, v13}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v14, 0xb

    aput-object v0, v1, v14

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v14, 0x13

    const-string v2, "Unterspannung Radio ein bei Selbsttest erkannt"

    invoke-direct {v0, v14, v2}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v14, 0xc

    aput-object v0, v1, v14

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    invoke-direct {v0, v8, v9}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v16, 0xd

    aput-object v0, v1, v16

    sput-object v1, Lcom/e39/ak/e39ibus/app/r1/b/a;->b:[Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v0, 0xd

    new-array v0, v0, [Lcom/e39/ak/e39ibus/app/r1/b/i;

    .line 3
    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    invoke-direct {v1, v3, v10}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v4

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    invoke-direct {v1, v5, v11}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v3

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    invoke-direct {v1, v7, v12}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v10, "Checksummenfehler Controller-Flash"

    invoke-direct {v1, v6, v10}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v7

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v10, "Checksummenfehler im internen EEPROM"

    const/4 v11, 0x5

    invoke-direct {v1, v11, v10}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v6

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v10, "Checksummenfehler im externen EEPROM (Lear)"

    const/4 v12, 0x6

    invoke-direct {v1, v12, v10}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v11

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/4 v10, 0x7

    invoke-direct {v1, v10, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v12

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v11, "Initialisierungsfehler AK-Receiver"

    const/16 v12, 0x8

    invoke-direct {v1, v12, v11}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v10

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v10, "Uebertemperatur 1 - Subwooferabschaltung"

    const/16 v11, 0x9

    invoke-direct {v1, v11, v10}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v12

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v10, "Uebertemperatur 2 - Notabschaltung"

    const/16 v12, 0x10

    invoke-direct {v1, v12, v10}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v11

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v10, 0x12

    invoke-direct {v1, v10, v13}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v10, 0xa

    aput-object v1, v0, v10

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v10, 0x13

    invoke-direct {v1, v10, v2}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v10, 0xb

    aput-object v1, v0, v10

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    invoke-direct {v1, v8, v9}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v14

    sput-object v0, Lcom/e39/ak/e39ibus/app/r1/b/a;->c:[Lcom/e39/ak/e39ibus/app/r1/b/i;

    new-array v0, v14, [Lcom/e39/ak/e39ibus/app/r1/b/i;

    .line 4
    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v10, "Fehler DSP Funktion links"

    invoke-direct {v1, v3, v10}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v4

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v10, "Fehler DSP Funktion rechts"

    invoke-direct {v1, v5, v10}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v3

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v10, "Fehler externes RAM links"

    invoke-direct {v1, v7, v10}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v10, "Fehler externes RAM rechts"

    invoke-direct {v1, v6, v10}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v7

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v7, "DSP konnte nicht initialisiert werden"

    const/4 v10, 0x5

    invoke-direct {v1, v10, v7}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v6

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/4 v6, 0x6

    invoke-direct {v1, v6, v13}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v10

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/4 v7, 0x7

    invoke-direct {v1, v7, v2}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v6

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v2, "Uebertemperatur SW-Kanal abgeschaltet"

    const/16 v6, 0x8

    invoke-direct {v1, v6, v2}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v7

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v2, "Checksummenfehler im internen EEPROM (UTL)"

    const/16 v7, 0x9

    invoke-direct {v1, v7, v2}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v6

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v2, "Checksummenfehler im externen EEPROM (UTL)"

    const/16 v6, 0x10

    invoke-direct {v1, v6, v2}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v7

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v2, 0x11

    invoke-direct {v1, v2, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v2, 0xa

    aput-object v1, v0, v2

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    invoke-direct {v1, v8, v9}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v2, 0xb

    aput-object v1, v0, v2

    sput-object v0, Lcom/e39/ak/e39ibus/app/r1/b/a;->d:[Lcom/e39/ak/e39ibus/app/r1/b/i;

    new-array v0, v5, [Lcom/e39/ak/e39ibus/app/r1/b/i;

    .line 5
    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v2, "Fehler momentan nicht vorhanden"

    invoke-direct {v1, v4, v2}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v4

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v2, 0x20

    const-string v4, "Fehler momentan vorhanden"

    invoke-direct {v1, v2, v4}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v3

    sput-object v0, Lcom/e39/ak/e39ibus/app/r1/b/a;->e:[Lcom/e39/ak/e39ibus/app/r1/b/i;

    return-void
.end method

.method public static a(I)Ljava/lang/String;
    .locals 5

    .line 1
    sget-object v0, Lcom/e39/ak/e39ibus/app/r1/b/a;->d:[Lcom/e39/ak/e39ibus/app/r1/b/i;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 2
    iget v4, v3, Lcom/e39/ak/e39ibus/app/r1/b/i;->a:I

    if-ne v4, p0, :cond_0

    .line 3
    iget-object p0, v3, Lcom/e39/ak/e39ibus/app/r1/b/i;->b:Ljava/lang/String;

    return-object p0

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 4
    :cond_1
    sget-object p0, Lcom/e39/ak/e39ibus/app/r1/b/a;->d:[Lcom/e39/ak/e39ibus/app/r1/b/i;

    array-length v0, p0

    add-int/lit8 v0, v0, -0x1

    aget-object p0, p0, v0

    iget-object p0, p0, Lcom/e39/ak/e39ibus/app/r1/b/i;->b:Ljava/lang/String;

    return-object p0
.end method

.method public static b(I)Ljava/lang/String;
    .locals 5

    .line 1
    sget-object v0, Lcom/e39/ak/e39ibus/app/r1/b/a;->c:[Lcom/e39/ak/e39ibus/app/r1/b/i;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 2
    iget v4, v3, Lcom/e39/ak/e39ibus/app/r1/b/i;->a:I

    if-ne v4, p0, :cond_0

    .line 3
    iget-object p0, v3, Lcom/e39/ak/e39ibus/app/r1/b/i;->b:Ljava/lang/String;

    return-object p0

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 4
    :cond_1
    sget-object p0, Lcom/e39/ak/e39ibus/app/r1/b/a;->c:[Lcom/e39/ak/e39ibus/app/r1/b/i;

    array-length v0, p0

    add-int/lit8 v0, v0, -0x1

    aget-object p0, p0, v0

    iget-object p0, p0, Lcom/e39/ak/e39ibus/app/r1/b/i;->b:Ljava/lang/String;

    return-object p0
.end method

.method public static c(I)Ljava/lang/String;
    .locals 5

    .line 1
    sget-object v0, Lcom/e39/ak/e39ibus/app/r1/b/a;->a:[Lcom/e39/ak/e39ibus/app/r1/b/i;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 2
    iget v4, v3, Lcom/e39/ak/e39ibus/app/r1/b/i;->a:I

    if-ne v4, p0, :cond_0

    .line 3
    iget-object p0, v3, Lcom/e39/ak/e39ibus/app/r1/b/i;->b:Ljava/lang/String;

    return-object p0

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 4
    :cond_1
    sget-object p0, Lcom/e39/ak/e39ibus/app/r1/b/a;->a:[Lcom/e39/ak/e39ibus/app/r1/b/i;

    array-length v0, p0

    add-int/lit8 v0, v0, -0x1

    aget-object p0, p0, v0

    iget-object p0, p0, Lcom/e39/ak/e39ibus/app/r1/b/i;->b:Ljava/lang/String;

    return-object p0
.end method

.method public static d(I)Ljava/lang/String;
    .locals 3

    .line 1
    sget-object v0, Lcom/e39/ak/e39ibus/app/r1/b/a;->e:[Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/4 v1, 0x1

    aget-object v2, v0, v1

    iget v2, v2, Lcom/e39/ak/e39ibus/app/r1/b/i;->a:I

    and-int/2addr p0, v2

    aget-object v2, v0, v1

    iget v2, v2, Lcom/e39/ak/e39ibus/app/r1/b/i;->a:I

    if-ne p0, v2, :cond_0

    .line 2
    aget-object p0, v0, v1

    iget-object p0, p0, Lcom/e39/ak/e39ibus/app/r1/b/i;->b:Ljava/lang/String;

    return-object p0

    :cond_0
    const/4 p0, 0x0

    .line 3
    aget-object p0, v0, p0

    iget-object p0, p0, Lcom/e39/ak/e39ibus/app/r1/b/i;->b:Ljava/lang/String;

    return-object p0
.end method

.method public static e(I)Ljava/lang/String;
    .locals 5

    .line 1
    sget-object v0, Lcom/e39/ak/e39ibus/app/r1/b/a;->b:[Lcom/e39/ak/e39ibus/app/r1/b/i;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 2
    iget v4, v3, Lcom/e39/ak/e39ibus/app/r1/b/i;->a:I

    if-ne v4, p0, :cond_0

    .line 3
    iget-object p0, v3, Lcom/e39/ak/e39ibus/app/r1/b/i;->b:Ljava/lang/String;

    return-object p0

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 4
    :cond_1
    sget-object p0, Lcom/e39/ak/e39ibus/app/r1/b/a;->b:[Lcom/e39/ak/e39ibus/app/r1/b/i;

    array-length v0, p0

    add-int/lit8 v0, v0, -0x1

    aget-object p0, p0, v0

    iget-object p0, p0, Lcom/e39/ak/e39ibus/app/r1/b/i;->b:Ljava/lang/String;

    return-object p0
.end method

.method public static f(II)Ljava/lang/String;
    .locals 1

    const/4 v0, 0x1

    if-eq p0, v0, :cond_2

    const/4 v0, 0x6

    if-eq p0, v0, :cond_1

    const/4 v0, 0x3

    if-eq p0, v0, :cond_0

    const/4 v0, 0x4

    if-eq p0, v0, :cond_1

    .line 1
    invoke-static {p1}, Lcom/e39/ak/e39ibus/app/r1/b/a;->a(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 2
    :cond_0
    invoke-static {p1}, Lcom/e39/ak/e39ibus/app/r1/b/a;->e(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 3
    :cond_1
    invoke-static {p1}, Lcom/e39/ak/e39ibus/app/r1/b/a;->b(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 4
    :cond_2
    invoke-static {p1}, Lcom/e39/ak/e39ibus/app/r1/b/a;->c(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
