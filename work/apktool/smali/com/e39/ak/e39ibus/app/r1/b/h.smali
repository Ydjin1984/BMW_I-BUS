.class public Lcom/e39/ak/e39ibus/app/r1/b/h;
.super Ljava/lang/Object;
.source "ECUIdentity.java"


# instance fields
.field public a:I

.field public b:I

.field public c:I

.field public d:I

.field public e:I

.field public f:Ljava/lang/String;

.field public g:I

.field public h:I

.field public i:I

.field public j:Ljava/lang/String;

.field public k:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>([I)V
    .locals 4

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x4

    new-array v1, v0, [I

    .line 3
    aget v0, p1, v0

    const/4 v2, 0x0

    aput v0, v1, v2

    const/4 v0, 0x5

    aget v0, p1, v0

    const/4 v2, 0x1

    aput v0, v1, v2

    const/4 v0, 0x6

    aget v0, p1, v0

    const/4 v3, 0x2

    aput v0, v1, v3

    const/4 v0, 0x7

    aget v0, p1, v0

    const/4 v3, 0x3

    aput v0, v1, v3

    invoke-static {v1}, Lcom/e39/ak/e39ibus/app/d3/c/a;->b([I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, " "

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/r1/b/h;->j:Ljava/lang/String;

    const/16 v0, 0x8

    .line 4
    aget v0, p1, v0

    iput v0, p0, Lcom/e39/ak/e39ibus/app/r1/b/h;->h:I

    const/16 v0, 0x9

    .line 5
    aget v0, p1, v0

    iput v0, p0, Lcom/e39/ak/e39ibus/app/r1/b/h;->a:I

    const/16 v0, 0xa

    .line 6
    aget v0, p1, v0

    iput v0, p0, Lcom/e39/ak/e39ibus/app/r1/b/h;->b:I

    const/16 v0, 0xb

    .line 7
    aget v0, p1, v0

    iput v0, p0, Lcom/e39/ak/e39ibus/app/r1/b/h;->c:I

    const/16 v0, 0xc

    .line 8
    aget v0, p1, v0

    iput v0, p0, Lcom/e39/ak/e39ibus/app/r1/b/h;->d:I

    const/16 v0, 0xd

    .line 9
    aget v0, p1, v0

    iput v0, p0, Lcom/e39/ak/e39ibus/app/r1/b/h;->e:I

    const/16 v0, 0xe

    .line 10
    aget v0, p1, v0

    iput v0, p0, Lcom/e39/ak/e39ibus/app/r1/b/h;->g:I

    .line 11
    invoke-virtual {p0, v0}, Lcom/e39/ak/e39ibus/app/r1/b/h;->b(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/r1/b/h;->f:Ljava/lang/String;

    const/16 v0, 0xf

    .line 12
    aget p1, p1, v0

    iput p1, p0, Lcom/e39/ak/e39ibus/app/r1/b/h;->i:I

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/String;)Ljava/lang/String;
    .locals 13

    .line 1
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v1, 0x3

    const-string v2, "DSP"

    const/4 v3, 0x2

    const/4 v4, 0x1

    const/4 v5, 0x4

    const/4 v6, -0x1

    sparse-switch v0, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string v0, "LCM/LSZ"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v6, 0x4

    goto :goto_0

    :sswitch_1
    const-string v0, "IHKA"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v6, 0x3

    goto :goto_0

    :sswitch_2
    const-string v0, "PDC"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2

    goto :goto_0

    :cond_2
    const/4 v6, 0x2

    goto :goto_0

    :sswitch_3
    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3

    goto :goto_0

    :cond_3
    const/4 v6, 0x1

    goto :goto_0

    :sswitch_4
    const-string v0, "GM"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    goto :goto_0

    :cond_4
    const/4 v6, 0x0

    :goto_0
    const-string p1, "IHKS85"

    const/16 v0, 0x30

    const/16 v7, 0x50

    const/16 v8, 0x81

    const/16 v9, 0x23

    const/16 v10, 0x40

    const/16 v11, 0x10

    const/16 v12, 0x20

    packed-switch v6, :pswitch_data_0

    goto/16 :goto_4

    .line 2
    :pswitch_0
    iget p1, p0, Lcom/e39/ak/e39ibus/app/r1/b/h;->b:I

    const/16 v1, 0x9

    if-gt p1, v1, :cond_5

    const-string v2, "LME38"

    goto/16 :goto_7

    :cond_5
    if-ne p1, v11, :cond_6

    const-string v2, "LCM"

    goto/16 :goto_7

    :cond_6
    const/16 v1, 0x11

    if-ne p1, v1, :cond_7

    const-string v2, "LCM A"

    goto/16 :goto_7

    :cond_7
    const/16 v1, 0x12

    if-ne p1, v1, :cond_8

    .line 3
    iget v2, p0, Lcom/e39/ak/e39ibus/app/r1/b/h;->a:I

    const/16 v3, 0x16

    if-ne v2, v3, :cond_8

    const-string v2, "LCM II"

    goto/16 :goto_7

    :cond_8
    const/16 v2, 0x13

    if-eq p1, v2, :cond_d

    if-ne p1, v1, :cond_9

    .line 4
    iget v1, p0, Lcom/e39/ak/e39ibus/app/r1/b/h;->a:I

    const/16 v2, 0x17

    if-ne v1, v2, :cond_9

    goto :goto_1

    :cond_9
    const/16 v1, 0x14

    if-ne p1, v1, :cond_a

    const-string v2, "LCM IV"

    goto/16 :goto_7

    :cond_a
    if-lt p1, v12, :cond_b

    const/16 v1, 0x2f

    if-gt p1, v1, :cond_b

    const-string v2, "LSZ"

    goto/16 :goto_7

    :cond_b
    if-ne p1, v0, :cond_c

    const-string v2, "LSZ 2"

    goto/16 :goto_7

    :cond_c
    if-ne p1, v10, :cond_34

    const-string v2, "LM2 83"

    goto/16 :goto_7

    :cond_d
    :goto_1
    const-string v2, "LCM III"

    goto/16 :goto_7

    .line 5
    :pswitch_1
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/r1/b/h;->j:Ljava/lang/String;

    const-string v2, " "

    const-string v6, ""

    invoke-virtual {v1, v2, v6}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v3, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v11}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v1

    if-ne v1, v5, :cond_e

    const-string p1, "ATC40"

    return-object p1

    .line 6
    :cond_e
    iget v1, p0, Lcom/e39/ak/e39ibus/app/r1/b/h;->b:I

    if-nez v1, :cond_f

    const-string v2, "IHKA38"

    goto/16 :goto_7

    :cond_f
    if-ne v1, v4, :cond_10

    const-string v2, "IHKA38 2"

    goto/16 :goto_7

    :cond_10
    if-ne v1, v3, :cond_11

    const-string v2, "IHKA38 3"

    goto/16 :goto_7

    :cond_11
    if-ne v1, v5, :cond_12

    const-string v2, "IHKR38"

    goto/16 :goto_7

    :cond_12
    if-ne v1, v11, :cond_13

    const-string v2, "IHKA36"

    goto/16 :goto_7

    :cond_13
    if-ne v1, v12, :cond_14

    const-string v2, "IHKA39"

    goto/16 :goto_7

    :cond_14
    const/16 v2, 0x21

    if-ne v1, v2, :cond_15

    const-string v2, "IHKA39 2"

    goto/16 :goto_7

    :cond_15
    const/16 v2, 0x22

    if-ne v1, v2, :cond_16

    const-string v2, "IHKA39 3"

    goto/16 :goto_7

    :cond_16
    if-ne v1, v9, :cond_17

    const-string v2, "IHKA39 4"

    goto/16 :goto_7

    :cond_17
    if-ne v1, v7, :cond_18

    const-string v2, "IHKA39 5"

    goto/16 :goto_7

    :cond_18
    const/16 v2, 0x24

    if-ne v1, v2, :cond_19

    const-string v2, "IHR39"

    goto/16 :goto_7

    :cond_19
    if-ne v1, v0, :cond_1a

    const-string v2, "IHKA46"

    goto/16 :goto_7

    :cond_1a
    const/16 v0, 0x31

    if-eq v1, v0, :cond_25

    const/16 v0, 0x32

    if-ne v1, v0, :cond_1b

    goto :goto_3

    :cond_1b
    const/16 v0, 0x33

    if-ne v1, v0, :cond_1c

    const-string v2, "IHKA46 3"

    goto/16 :goto_7

    :cond_1c
    const/16 v0, 0x34

    if-ne v1, v0, :cond_1d

    const-string v2, "IHKR39"

    goto/16 :goto_7

    :cond_1d
    if-ne v1, v10, :cond_1e

    const-string v2, "IHKS52"

    goto/16 :goto_7

    :cond_1e
    const/16 v0, 0x44

    if-ne v1, v0, :cond_1f

    const-string v2, "IHKR46"

    goto/16 :goto_7

    :cond_1f
    const/16 v0, 0x60

    if-ne v1, v0, :cond_20

    const-string v2, "IHKA85"

    goto/16 :goto_7

    :cond_20
    const/16 v0, 0x64

    if-ne v1, v0, :cond_21

    :goto_2
    move-object v2, p1

    goto/16 :goto_7

    :cond_21
    const/16 v0, 0x68

    if-ne v1, v0, :cond_22

    goto :goto_2

    :cond_22
    const/16 p1, 0x80

    if-ne v1, p1, :cond_23

    const-string v2, "IHKAR50"

    goto/16 :goto_7

    :cond_23
    if-ne v1, v8, :cond_24

    const-string v2, "IHKAR50R"

    goto/16 :goto_7

    :cond_24
    const/16 p1, 0x83

    if-ne v1, p1, :cond_34

    const-string v2, "IHKA83"

    goto/16 :goto_7

    :cond_25
    :goto_3
    const-string v2, "IHKA46 2"

    goto/16 :goto_7

    .line 7
    :pswitch_2
    iget p1, p0, Lcom/e39/ak/e39ibus/app/r1/b/h;->b:I

    if-nez p1, :cond_26

    const-string v2, "PDCE38"

    goto/16 :goto_7

    :cond_26
    if-ne p1, v4, :cond_34

    const-string v2, "PDCACT"

    goto/16 :goto_7

    .line 8
    :pswitch_3
    iget p1, p0, Lcom/e39/ak/e39ibus/app/r1/b/h;->b:I

    if-ne p1, v4, :cond_27

    goto/16 :goto_7

    :cond_27
    if-ne p1, v1, :cond_28

    const-string v2, "TOP DSP"

    goto/16 :goto_7

    :cond_28
    if-ne p1, v5, :cond_29

    const-string v2, "DSP2 R"

    goto/16 :goto_7

    :cond_29
    const/4 v0, 0x5

    if-ne p1, v0, :cond_2a

    const-string v2, "DSP R50"

    goto/16 :goto_7

    :cond_2a
    const/4 v0, 0x6

    if-ne p1, v0, :cond_2b

    const-string v2, "TOP DSP2"

    goto/16 :goto_7

    :cond_2b
    const/4 v0, 0x7

    if-lt p1, v0, :cond_34

    const-string v2, "DSP2"

    goto/16 :goto_7

    .line 9
    :pswitch_4
    iget p1, p0, Lcom/e39/ak/e39ibus/app/r1/b/h;->b:I

    if-ltz p1, :cond_2c

    if-ge p1, v12, :cond_2c

    const-string v2, "ZKE4"

    goto :goto_7

    :cond_2c
    if-lt p1, v12, :cond_2d

    if-ge p1, v9, :cond_2d

    const-string v2, "ZKE3 GM1"

    goto :goto_7

    :cond_2d
    const/16 v0, 0x25

    if-ne p1, v0, :cond_2e

    const-string v2, "ZKE3 GM5"

    goto :goto_7

    :cond_2e
    if-ne p1, v8, :cond_2f

    const-string v2, "ZKE3 GM4"

    goto :goto_7

    :cond_2f
    const/16 v0, 0x85

    if-ne p1, v0, :cond_30

    const-string v2, "ZKE3 GM6"

    goto :goto_7

    :cond_30
    if-eq p1, v10, :cond_36

    if-eq p1, v7, :cond_36

    const/16 v0, 0x41

    if-eq p1, v0, :cond_36

    const/16 v0, 0x51

    if-eq p1, v0, :cond_36

    const/16 v0, 0x42

    if-eq p1, v0, :cond_36

    const/16 v0, 0x52

    if-ne p1, v0, :cond_31

    goto :goto_6

    :cond_31
    const/16 v0, 0x45

    if-eq p1, v0, :cond_35

    const/16 v0, 0x55

    if-eq p1, v0, :cond_35

    const/16 v0, 0x46

    if-eq p1, v0, :cond_35

    const/16 v0, 0x56

    if-ne p1, v0, :cond_32

    goto :goto_5

    :cond_32
    const/16 v0, 0xa0

    if-ne p1, v0, :cond_33

    const-string v2, "BC1"

    goto :goto_7

    :cond_33
    const/16 v0, 0xa3

    if-ne p1, v0, :cond_34

    const-string v2, "BC1RD"

    goto :goto_7

    :cond_34
    :goto_4
    const-string v2, "Unknown ECU Name"

    goto :goto_7

    :cond_35
    :goto_5
    const-string v2, "ZKE5 S12"

    goto :goto_7

    :cond_36
    :goto_6
    const-string v2, "ZKE5"

    :goto_7
    return-object v2

    nop

    :sswitch_data_0
    .sparse-switch
        0x8e6 -> :sswitch_4
        0x109a1 -> :sswitch_3
        0x134cf -> :sswitch_2
        0x2246b5 -> :sswitch_1
        0x2b01dfda -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method b(I)Ljava/lang/String;
    .locals 1

    const/16 v0, 0x38

    if-eq p1, v0, :cond_1

    const/16 v0, 0x39

    if-eq p1, v0, :cond_0

    packed-switch p1, :pswitch_data_0

    packed-switch p1, :pswitch_data_1

    packed-switch p1, :pswitch_data_2

    packed-switch p1, :pswitch_data_3

    packed-switch p1, :pswitch_data_4

    packed-switch p1, :pswitch_data_5

    packed-switch p1, :pswitch_data_6

    packed-switch p1, :pswitch_data_7

    const-string p1, "unbekannter Hersteller"

    goto/16 :goto_0

    :pswitch_0
    const-string p1, "CEL"

    goto/16 :goto_0

    :pswitch_1
    const-string p1, "BERU Electronics GmbH"

    goto/16 :goto_0

    :pswitch_2
    const-string p1, "Schrader"

    goto/16 :goto_0

    :pswitch_3
    const-string p1, "Shorlock"

    goto/16 :goto_0

    :pswitch_4
    const-string p1, "ASIN AWCO.LTD"

    goto/16 :goto_0

    :pswitch_5
    const-string p1, "NSI B.V"

    goto/16 :goto_0

    :pswitch_6
    const-string p1, "Koyo Steering Europe"

    goto/16 :goto_0

    :pswitch_7
    const-string p1, "Magna-Donelly"

    goto/16 :goto_0

    :pswitch_8
    const-string p1, "Atena GmbH"

    goto/16 :goto_0

    :pswitch_9
    const-string p1, "Gentex GmbH"

    goto/16 :goto_0

    :pswitch_a
    const-string p1, "Thyssen Krupp Automotive Mechatronics"

    goto/16 :goto_0

    :pswitch_b
    const-string p1, "Hoerbiger Electronics"

    goto/16 :goto_0

    :pswitch_c
    const-string p1, "Hirschmann Electronics"

    goto/16 :goto_0

    :pswitch_d
    const-string p1, "Siemens VDO Borg"

    goto/16 :goto_0

    :pswitch_e
    const-string p1, "AB-Elektronik"

    goto/16 :goto_0

    :pswitch_f
    const-string p1, "Marquardt"

    goto/16 :goto_0

    :pswitch_10
    const-string p1, "Magna Steyr"

    goto/16 :goto_0

    :pswitch_11
    const-string p1, "Haberl"

    goto/16 :goto_0

    :pswitch_12
    const-string p1, "Autoliv"

    goto/16 :goto_0

    :pswitch_13
    const-string p1, "Visteon"

    goto/16 :goto_0

    :pswitch_14
    const-string p1, "Siemens VDO Automotive"

    goto/16 :goto_0

    :pswitch_15
    const-string p1, "BHTC (Behr Hella Thermocontrol)"

    goto/16 :goto_0

    :pswitch_16
    const-string p1, "GETRAG"

    goto/16 :goto_0

    :pswitch_17
    const-string p1, "Borg Instruments"

    goto/16 :goto_0

    :pswitch_18
    const-string p1, "Magneti Marelli"

    goto/16 :goto_0

    :pswitch_19
    const-string p1, "ZF Lenksysteme"

    goto/16 :goto_0

    :pswitch_1a
    const-string p1, "Remes"

    goto/16 :goto_0

    :pswitch_1b
    const-string p1, "Harman Kardon"

    goto/16 :goto_0

    :pswitch_1c
    const-string p1, "GMPT"

    goto/16 :goto_0

    :pswitch_1d
    const-string p1, "ZF"

    goto/16 :goto_0

    :pswitch_1e
    const-string p1, "Gemel"

    goto/16 :goto_0

    :pswitch_1f
    const-string p1, "HEC (Hella Electronics Corporation)"

    goto/16 :goto_0

    :pswitch_20
    const-string p1, "ISAD Electronic Systems"

    goto/16 :goto_0

    :pswitch_21
    const-string p1, "Wabco"

    goto/16 :goto_0

    :pswitch_22
    const-string p1, "TRW"

    goto/16 :goto_0

    :pswitch_23
    const-string p1, "Megamos"

    goto/16 :goto_0

    :pswitch_24
    const-string p1, "FTE"

    goto/16 :goto_0

    :pswitch_25
    const-string p1, "AABG"

    goto/16 :goto_0

    :pswitch_26
    const-string p1, "UK-NSI"

    goto/16 :goto_0

    :pswitch_27
    const-string p1, "Fuba"

    goto/16 :goto_0

    :pswitch_28
    const-string p1, "Jatco"

    goto/16 :goto_0

    :pswitch_29
    const-string p1, "Pioneer"

    goto/16 :goto_0

    :pswitch_2a
    const-string p1, "DASA"

    goto/16 :goto_0

    :pswitch_2b
    const-string p1, "NEC"

    goto/16 :goto_0

    :pswitch_2c
    const-string p1, "DENSO"

    goto/16 :goto_0

    :pswitch_2d
    const-string p1, "DODUCO => BERU"

    goto/16 :goto_0

    :pswitch_2e
    const-string p1, "Delphi PHI"

    goto/16 :goto_0

    :pswitch_2f
    const-string p1, "MotoMeter"

    goto/16 :goto_0

    :pswitch_30
    const-string p1, "Webasto"

    goto/16 :goto_0

    :pswitch_31
    const-string p1, "Temic"

    goto :goto_0

    :pswitch_32
    const-string p1, "Motorola"

    goto :goto_0

    :pswitch_33
    const-string p1, "Alps"

    goto :goto_0

    :pswitch_34
    const-string p1, "Preh"

    goto :goto_0

    :pswitch_35
    const-string p1, "Becker"

    goto :goto_0

    :pswitch_36
    const-string p1, "Elektromatik Suedafrika"

    goto :goto_0

    :pswitch_37
    const-string p1, "Teves"

    goto :goto_0

    :pswitch_38
    const-string p1, "Alpine"

    goto :goto_0

    :pswitch_39
    const-string p1, "Philips"

    goto :goto_0

    :pswitch_3a
    const-string p1, "Blaupunkt"

    goto :goto_0

    :pswitch_3b
    const-string p1, "SWF"

    goto :goto_0

    :pswitch_3c
    const-string p1, "Kammerer"

    goto :goto_0

    :pswitch_3d
    const-string p1, "MBB"

    goto :goto_0

    :pswitch_3e
    const-string p1, "Valeo"

    goto :goto_0

    :pswitch_3f
    const-string p1, "VDO"

    goto :goto_0

    :pswitch_40
    const-string p1, "Loewe => Lear"

    goto :goto_0

    :pswitch_41
    const-string p1, "Bosch"

    goto :goto_0

    :pswitch_42
    const-string p1, "Helbako"

    goto :goto_0

    :pswitch_43
    const-string p1, "UTA"

    goto :goto_0

    :pswitch_44
    const-string p1, "Eaton"

    goto :goto_0

    :pswitch_45
    const-string p1, "Siemens"

    goto :goto_0

    :pswitch_46
    const-string p1, "Hella"

    goto :goto_0

    :pswitch_47
    const-string p1, "Kostal"

    goto :goto_0

    :pswitch_48
    const-string p1, "Reinshagen => Delphi"

    goto :goto_0

    :cond_0
    const-string p1, "ITT"

    goto :goto_0

    :cond_1
    const-string p1, "Sachs"

    :goto_0
    return-object p1

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_48
        :pswitch_47
        :pswitch_46
        :pswitch_45
        :pswitch_44
        :pswitch_43
        :pswitch_42
        :pswitch_41
        :pswitch_40
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x10
        :pswitch_3f
        :pswitch_3e
        :pswitch_3d
        :pswitch_3c
        :pswitch_3b
        :pswitch_3a
        :pswitch_39
        :pswitch_38
        :pswitch_37
        :pswitch_36
    .end packed-switch

    :pswitch_data_2
    .packed-switch 0x20
        :pswitch_35
        :pswitch_34
        :pswitch_33
        :pswitch_32
        :pswitch_31
        :pswitch_30
        :pswitch_2f
        :pswitch_2e
        :pswitch_2d
        :pswitch_2c
    .end packed-switch

    :pswitch_data_3
    .packed-switch 0x30
        :pswitch_2b
        :pswitch_2a
        :pswitch_29
        :pswitch_28
        :pswitch_27
        :pswitch_26
        :pswitch_25
    .end packed-switch

    :pswitch_data_4
    .packed-switch 0x40
        :pswitch_24
        :pswitch_23
        :pswitch_22
        :pswitch_21
        :pswitch_20
        :pswitch_1f
        :pswitch_1e
        :pswitch_1d
        :pswitch_1c
        :pswitch_1b
    .end packed-switch

    :pswitch_data_5
    .packed-switch 0x50
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
    .end packed-switch

    :pswitch_data_6
    .packed-switch 0x60
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
    .end packed-switch

    :pswitch_data_7
    .packed-switch 0x70
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
