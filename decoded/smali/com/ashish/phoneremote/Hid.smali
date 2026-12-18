.class final Lcom/ashish/phoneremote/Hid;
.super Ljava/lang/Object;
.source "Hid.java"


# static fields
.field static final AC_BACK:I = 0x224

.field static final AC_HOME:I = 0x223

.field static final BACKSPACE:I = 0x2a

.field static final CONSUMER:I = 0x3

.field static final DESCRIPTOR:[B

.field static final DOWN:I = 0x51

.field static final ENTER:I = 0x28

.field static final KEYBOARD:I = 0x1

.field static final LEFT:I = 0x50

.field static final MOUSE:I = 0x2

.field static final MUTE:I = 0xe2

.field private static final PLAIN:Ljava/lang/String; = "-=[]\\;\'`,./"

.field private static final PLAIN_CODES:[I

.field static final PLAY_PAUSE:I = 0xcd

.field static final RIGHT:I = 0x4f

.field static final SHIFT:I = 0x2

.field private static final SHIFTED:Ljava/lang/String; = "_+{}|:\"~<>?"

.field private static final SHIFTED_DIGITS:Ljava/lang/String; = "!@#$%^&*()"

.field static final UP:I = 0x52

.field static final VOL_DOWN:I = 0xea

.field static final VOL_UP:I = 0xe9


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 10
    const/16 v0, 0x8d

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    invoke-static {v0}, Lcom/ashish/phoneremote/Hid;->bytes([I)[B

    move-result-object v0

    sput-object v0, Lcom/ashish/phoneremote/Hid;->DESCRIPTOR:[B

    .line 64
    const/16 v0, 0xb

    new-array v0, v0, [I

    fill-array-data v0, :array_1

    sput-object v0, Lcom/ashish/phoneremote/Hid;->PLAIN_CODES:[I

    return-void

    .line 10
    nop

    :array_0
    .array-data 4
        0x5
        0x1
        0x9
        0x6
        0xa1
        0x1
        0x85
        0x1
        0x5
        0x7
        0x19
        0xe0
        0x29
        0xe7
        0x15
        0x0
        0x25
        0x1
        0x75
        0x1
        0x95
        0x8
        0x81
        0x2
        0x75
        0x8
        0x95
        0x1
        0x81
        0x1
        0x75
        0x8
        0x95
        0x6
        0x15
        0x0
        0x25
        0x65
        0x5
        0x7
        0x19
        0x0
        0x29
        0x65
        0x81
        0x0
        0xc0
        0x5
        0x1
        0x9
        0x2
        0xa1
        0x1
        0x85
        0x2
        0x9
        0x1
        0xa1
        0x0
        0x5
        0x9
        0x19
        0x1
        0x29
        0x3
        0x15
        0x0
        0x25
        0x1
        0x75
        0x1
        0x95
        0x3
        0x81
        0x2
        0x75
        0x5
        0x95
        0x1
        0x81
        0x1
        0x5
        0x1
        0x9
        0x30
        0x9
        0x31
        0x9
        0x38
        0x15
        0x81
        0x25
        0x7f
        0x75
        0x8
        0x95
        0x3
        0x81
        0x6
        0x5
        0xc
        0xa
        0x38
        0x2
        0x15
        0x81
        0x25
        0x7f
        0x75
        0x8
        0x95
        0x1
        0x81
        0x6
        0xc0
        0xc0
        0x5
        0xc
        0x9
        0x1
        0xa1
        0x1
        0x85
        0x3
        0x15
        0x0
        0x26
        0xff
        0x3
        0x19
        0x0
        0x2a
        0xff
        0x3
        0x75
        0x10
        0x95
        0x1
        0x81
        0x0
        0xc0
    .end array-data

    .line 64
    :array_1
    .array-data 4
        0x2d
        0x2e
        0x2f
        0x30
        0x31
        0x33
        0x34
        0x35
        0x36
        0x37
        0x38
    .end array-data
.end method

.method constructor <init>()V
    .locals 0

    .prologue
    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static varargs bytes([I)[B
    .locals 3

    .prologue
    .line 30
    array-length v0, p0

    new-array v1, v0, [B

    .line 31
    const/4 v0, 0x0

    :goto_0
    array-length v2, p0

    if-ge v0, v2, :cond_0

    aget v2, p0, v0

    int-to-byte v2, v2

    aput-byte v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 32
    :cond_0
    return-object v1
.end method

.method static clamp(I)B
    .locals 2

    .prologue
    .line 48
    const/16 v0, -0x7f

    const/16 v1, 0x7f

    invoke-static {v1, p0}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    int-to-byte v0, v0

    return v0
.end method

.method static consumer(I)[B
    .locals 3

    .prologue
    .line 44
    const/4 v0, 0x2

    new-array v0, v0, [B

    const/4 v1, 0x0

    int-to-byte v2, p0

    aput-byte v2, v0, v1

    const/4 v1, 0x1

    shr-int/lit8 v2, p0, 0x8

    int-to-byte v2, v2

    aput-byte v2, v0, v1

    return-object v0
.end method

.method static key(C)[I
    .locals 5

    .prologue
    const/4 v4, 0x1

    const/4 v3, 0x0

    const/4 v2, 0x2

    .line 70
    const/16 v0, 0x61

    if-lt p0, v0, :cond_0

    const/16 v0, 0x7a

    if-gt p0, v0, :cond_0

    new-array v0, v2, [I

    aput v3, v0, v3

    add-int/lit8 v1, p0, 0x4

    add-int/lit8 v1, v1, -0x61

    aput v1, v0, v4

    .line 83
    :goto_0
    return-object v0

    .line 71
    :cond_0
    const/16 v0, 0x41

    if-lt p0, v0, :cond_1

    const/16 v0, 0x5a

    if-gt p0, v0, :cond_1

    new-array v0, v2, [I

    aput v2, v0, v3

    add-int/lit8 v1, p0, 0x4

    add-int/lit8 v1, v1, -0x41

    aput v1, v0, v4

    goto :goto_0

    .line 72
    :cond_1
    const/16 v0, 0x31

    if-lt p0, v0, :cond_2

    const/16 v0, 0x39

    if-gt p0, v0, :cond_2

    new-array v0, v2, [I

    aput v3, v0, v3

    add-int/lit8 v1, p0, 0x1e

    add-int/lit8 v1, v1, -0x31

    aput v1, v0, v4

    goto :goto_0

    .line 73
    :cond_2
    const/16 v0, 0x30

    if-ne p0, v0, :cond_3

    new-array v0, v2, [I

    fill-array-data v0, :array_0

    goto :goto_0

    .line 74
    :cond_3
    const/16 v0, 0x20

    if-ne p0, v0, :cond_4

    new-array v0, v2, [I

    fill-array-data v0, :array_1

    goto :goto_0

    .line 75
    :cond_4
    const/16 v0, 0xa

    if-ne p0, v0, :cond_5

    new-array v0, v2, [I

    fill-array-data v0, :array_2

    goto :goto_0

    .line 76
    :cond_5
    const/16 v0, 0x9

    if-ne p0, v0, :cond_6

    new-array v0, v2, [I

    fill-array-data v0, :array_3

    goto :goto_0

    .line 77
    :cond_6
    const-string v0, "!@#$%^&*()"

    invoke-virtual {v0, p0}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    .line 78
    if-ltz v1, :cond_7

    new-array v0, v2, [I

    aput v2, v0, v3

    add-int/lit8 v1, v1, 0x1e

    aput v1, v0, v4

    goto :goto_0

    .line 79
    :cond_7
    const-string v0, "-=[]\\;\'`,./"

    invoke-virtual {v0, p0}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    .line 80
    if-ltz v1, :cond_8

    new-array v0, v2, [I

    aput v3, v0, v3

    sget-object v2, Lcom/ashish/phoneremote/Hid;->PLAIN_CODES:[I

    aget v1, v2, v1

    aput v1, v0, v4

    goto :goto_0

    .line 81
    :cond_8
    const-string v0, "_+{}|:\"~<>?"

    invoke-virtual {v0, p0}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    .line 82
    if-ltz v1, :cond_9

    new-array v0, v2, [I

    aput v2, v0, v3

    sget-object v2, Lcom/ashish/phoneremote/Hid;->PLAIN_CODES:[I

    aget v1, v2, v1

    aput v1, v0, v4

    goto/16 :goto_0

    .line 83
    :cond_9
    const/4 v0, 0x0

    goto/16 :goto_0

    .line 73
    nop

    :array_0
    .array-data 4
        0x0
        0x27
    .end array-data

    .line 74
    :array_1
    .array-data 4
        0x0
        0x2c
    .end array-data

    .line 75
    :array_2
    .array-data 4
        0x0
        0x28
    .end array-data

    .line 76
    :array_3
    .array-data 4
        0x0
        0x2b
    .end array-data
.end method

.method static keyboard(II)[B
    .locals 4

    .prologue
    const/4 v3, 0x0

    .line 36
    const/16 v0, 0x8

    new-array v0, v0, [B

    int-to-byte v1, p0

    aput-byte v1, v0, v3

    const/4 v1, 0x1

    aput-byte v3, v0, v1

    const/4 v1, 0x2

    int-to-byte v2, p1

    aput-byte v2, v0, v1

    const/4 v1, 0x3

    aput-byte v3, v0, v1

    const/4 v1, 0x4

    aput-byte v3, v0, v1

    const/4 v1, 0x5

    aput-byte v3, v0, v1

    const/4 v1, 0x6

    aput-byte v3, v0, v1

    const/4 v1, 0x7

    aput-byte v3, v0, v1

    return-object v0
.end method

.method static mouse(IIIII)[B
    .locals 3

    .prologue
    .line 40
    const/4 v0, 0x5

    new-array v0, v0, [B

    const/4 v1, 0x0

    int-to-byte v2, p0

    aput-byte v2, v0, v1

    const/4 v1, 0x1

    invoke-static {p1}, Lcom/ashish/phoneremote/Hid;->clamp(I)B

    move-result v2

    aput-byte v2, v0, v1

    const/4 v1, 0x2

    invoke-static {p2}, Lcom/ashish/phoneremote/Hid;->clamp(I)B

    move-result v2

    aput-byte v2, v0, v1

    const/4 v1, 0x3

    invoke-static {p3}, Lcom/ashish/phoneremote/Hid;->clamp(I)B

    move-result v2

    aput-byte v2, v0, v1

    const/4 v1, 0x4

    invoke-static {p4}, Lcom/ashish/phoneremote/Hid;->clamp(I)B

    move-result v2

    aput-byte v2, v0, v1

    return-object v0
.end method

.method static plain(Ljava/lang/String;)Ljava/lang/String;
    .locals 6

    .prologue
    const/16 v3, 0x27

    const/16 v2, 0x22

    .line 53
    sget-object v0, Ljava/text/Normalizer$Form;->NFD:Ljava/text/Normalizer$Form;

    invoke-static {p0, v0}, Ljava/text/Normalizer;->normalize(Ljava/lang/CharSequence;Ljava/text/Normalizer$Form;)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x2018

    .line 54
    invoke-virtual {v0, v1, v3}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x2019

    invoke-virtual {v0, v1, v3}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x201c

    .line 55
    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x201d

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    .line 56
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 57
    invoke-virtual {v0}, Ljava/lang/String;->toCharArray()[C

    move-result-object v2

    array-length v3, v2

    const/4 v0, 0x0

    :goto_0
    if-ge v0, v3, :cond_1

    aget-char v4, v2, v0

    .line 58
    invoke-static {v4}, Lcom/ashish/phoneremote/Hid;->key(C)[I

    move-result-object v5

    if-eqz v5, :cond_0

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 57
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 60
    :cond_1
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
