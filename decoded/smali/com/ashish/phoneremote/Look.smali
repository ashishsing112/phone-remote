.class final Lcom/ashish/phoneremote/Look;
.super Ljava/lang/Object;
.source "Look.java"


# static fields
.field static final ACCENT:I = -0xa47301

.field static final BACK:I = 0x1

.field static final BAD:I = -0x9486

.field static final BG:I = -0xf2efe9

.field static final DELETE:I = 0x3

.field static final EDGE:I = -0xd7cebe

.field static final GOOD:I = -0xc22369

.field static final HOME:I = 0x2

.field static final MIC:I = 0x9

.field static final MINUS:I = 0x7

.field static final MUTE:I = 0x4

.field static final MUTED:I = -0x7a6f5a

.field static final PLAY:I = 0x5

.field static final PLUS:I = 0x6

.field static final PRESSED:I = -0xd1b57a

.field static final SETTINGS:I = 0x8

.field static final SURFACE:I = -0xe5dfd5

.field static final TEXT:I = -0x15110a

.field static final WAIT:I = -0x47b3


# direct methods
.method constructor <init>()V
    .locals 0

    .prologue
    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static card(Landroid/graphics/Canvas;FFFIIFLandroid/graphics/Paint;)V
    .locals 5

    .prologue
    const/high16 v4, 0x40000000    # 2.0f

    .line 85
    new-instance v0, Landroid/graphics/RectF;

    div-float v1, p6, v4

    div-float v2, p6, v4

    div-float v3, p6, v4

    sub-float v3, p1, v3

    div-float v4, p6, v4

    sub-float v4, p2, v4

    invoke-direct {v0, v1, v2, v3, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 86
    const/4 v1, 0x0

    invoke-virtual {p7, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 87
    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p7, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 88
    invoke-virtual {p7, p4}, Landroid/graphics/Paint;->setColor(I)V

    .line 89
    invoke-virtual {p0, v0, p3, p3, p7}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 90
    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p7, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 91
    invoke-virtual {p7, p6}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 92
    invoke-virtual {p7, p5}, Landroid/graphics/Paint;->setColor(I)V

    .line 93
    invoke-virtual {p0, v0, p3, p3, p7}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 94
    return-void
.end method

.method static icon(Landroid/graphics/Canvas;IFFFILandroid/graphics/Paint;)V
    .locals 7

    .prologue
    const/4 v6, 0x6

    const/high16 v2, 0x41400000    # 12.0f

    const/high16 v5, 0x40400000    # 3.0f

    const/16 v4, 0x8

    const/4 v3, 0x4

    .line 17
    const/high16 v0, 0x41c00000    # 24.0f

    div-float v0, p4, v0

    .line 18
    const/4 v1, 0x0

    invoke-virtual {p6, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 19
    invoke-virtual {p6, p5}, Landroid/graphics/Paint;->setColor(I)V

    .line 20
    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p6, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 21
    const/high16 v1, 0x40000000    # 2.0f

    mul-float/2addr v1, v0

    invoke-virtual {p6, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 22
    sget-object v1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {p6, v1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 23
    sget-object v1, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {p6, v1}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 24
    invoke-virtual {p0}, Landroid/graphics/Canvas;->save()I

    .line 25
    mul-float v1, v2, v0

    sub-float v1, p2, v1

    mul-float/2addr v2, v0

    sub-float v2, p3, v2

    invoke-virtual {p0, v1, v2}, Landroid/graphics/Canvas;->translate(FF)V

    .line 26
    new-instance v1, Landroid/graphics/Path;

    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    .line 27
    packed-switch p1, :pswitch_data_0

    .line 69
    :goto_0
    invoke-virtual {p0, v1, p6}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 70
    if-ne p1, v4, :cond_0

    .line 71
    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p6, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 72
    const/high16 v1, 0x41100000    # 9.0f

    mul-float/2addr v1, v0

    const/high16 v2, 0x40e00000    # 7.0f

    mul-float/2addr v2, v0

    mul-float v3, v5, v0

    invoke-virtual {p0, v1, v2, v3, p6}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 73
    const/high16 v1, 0x41700000    # 15.0f

    mul-float/2addr v1, v0

    const/high16 v2, 0x41880000    # 17.0f

    mul-float/2addr v2, v0

    mul-float/2addr v0, v5

    invoke-virtual {p0, v1, v2, v0, p6}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 75
    :cond_0
    invoke-virtual {p0}, Landroid/graphics/Canvas;->restore()V

    .line 76
    return-void

    .line 29
    :pswitch_0
    new-array v2, v3, [F

    fill-array-data v2, :array_0

    invoke-static {v1, v0, v2}, Lcom/ashish/phoneremote/Look;->line(Landroid/graphics/Path;F[F)V

    .line 30
    new-array v2, v6, [F

    fill-array-data v2, :array_1

    invoke-static {v1, v0, v2}, Lcom/ashish/phoneremote/Look;->line(Landroid/graphics/Path;F[F)V

    goto :goto_0

    .line 33
    :pswitch_1
    new-array v2, v6, [F

    fill-array-data v2, :array_2

    invoke-static {v1, v0, v2}, Lcom/ashish/phoneremote/Look;->line(Landroid/graphics/Path;F[F)V

    .line 34
    new-array v2, v4, [F

    fill-array-data v2, :array_3

    invoke-static {v1, v0, v2}, Lcom/ashish/phoneremote/Look;->line(Landroid/graphics/Path;F[F)V

    goto :goto_0

    .line 37
    :pswitch_2
    const/16 v2, 0xc

    new-array v2, v2, [F

    fill-array-data v2, :array_4

    invoke-static {v1, v0, v2}, Lcom/ashish/phoneremote/Look;->line(Landroid/graphics/Path;F[F)V

    .line 38
    new-array v2, v3, [F

    fill-array-data v2, :array_5

    invoke-static {v1, v0, v2}, Lcom/ashish/phoneremote/Look;->line(Landroid/graphics/Path;F[F)V

    .line 39
    new-array v2, v3, [F

    fill-array-data v2, :array_6

    invoke-static {v1, v0, v2}, Lcom/ashish/phoneremote/Look;->line(Landroid/graphics/Path;F[F)V

    goto :goto_0

    .line 42
    :pswitch_3
    const/16 v2, 0xe

    new-array v2, v2, [F

    fill-array-data v2, :array_7

    invoke-static {v1, v0, v2}, Lcom/ashish/phoneremote/Look;->line(Landroid/graphics/Path;F[F)V

    .line 43
    new-array v2, v3, [F

    fill-array-data v2, :array_8

    invoke-static {v1, v0, v2}, Lcom/ashish/phoneremote/Look;->line(Landroid/graphics/Path;F[F)V

    .line 44
    new-array v2, v3, [F

    fill-array-data v2, :array_9

    invoke-static {v1, v0, v2}, Lcom/ashish/phoneremote/Look;->line(Landroid/graphics/Path;F[F)V

    goto :goto_0

    .line 47
    :pswitch_4
    new-array v2, v4, [F

    fill-array-data v2, :array_a

    invoke-static {v1, v0, v2}, Lcom/ashish/phoneremote/Look;->line(Landroid/graphics/Path;F[F)V

    .line 48
    new-array v2, v3, [F

    fill-array-data v2, :array_b

    invoke-static {v1, v0, v2}, Lcom/ashish/phoneremote/Look;->line(Landroid/graphics/Path;F[F)V

    .line 49
    new-array v2, v3, [F

    fill-array-data v2, :array_c

    invoke-static {v1, v0, v2}, Lcom/ashish/phoneremote/Look;->line(Landroid/graphics/Path;F[F)V

    goto/16 :goto_0

    .line 52
    :pswitch_5
    new-array v2, v3, [F

    fill-array-data v2, :array_d

    invoke-static {v1, v0, v2}, Lcom/ashish/phoneremote/Look;->line(Landroid/graphics/Path;F[F)V

    .line 53
    new-array v2, v3, [F

    fill-array-data v2, :array_e

    invoke-static {v1, v0, v2}, Lcom/ashish/phoneremote/Look;->line(Landroid/graphics/Path;F[F)V

    goto/16 :goto_0

    .line 56
    :pswitch_6
    new-array v2, v3, [F

    fill-array-data v2, :array_f

    invoke-static {v1, v0, v2}, Lcom/ashish/phoneremote/Look;->line(Landroid/graphics/Path;F[F)V

    goto/16 :goto_0

    .line 59
    :pswitch_7
    const/16 v2, 0x12

    new-array v2, v2, [F

    fill-array-data v2, :array_10

    invoke-static {v1, v0, v2}, Lcom/ashish/phoneremote/Look;->line(Landroid/graphics/Path;F[F)V

    .line 60
    const/16 v2, 0xe

    new-array v2, v2, [F

    fill-array-data v2, :array_11

    invoke-static {v1, v0, v2}, Lcom/ashish/phoneremote/Look;->line(Landroid/graphics/Path;F[F)V

    .line 61
    new-array v2, v3, [F

    fill-array-data v2, :array_12

    invoke-static {v1, v0, v2}, Lcom/ashish/phoneremote/Look;->line(Landroid/graphics/Path;F[F)V

    .line 62
    new-array v2, v3, [F

    fill-array-data v2, :array_13

    invoke-static {v1, v0, v2}, Lcom/ashish/phoneremote/Look;->line(Landroid/graphics/Path;F[F)V

    goto/16 :goto_0

    .line 65
    :pswitch_8
    new-array v2, v3, [F

    fill-array-data v2, :array_14

    invoke-static {v1, v0, v2}, Lcom/ashish/phoneremote/Look;->line(Landroid/graphics/Path;F[F)V

    .line 66
    new-array v2, v3, [F

    fill-array-data v2, :array_15

    invoke-static {v1, v0, v2}, Lcom/ashish/phoneremote/Look;->line(Landroid/graphics/Path;F[F)V

    goto/16 :goto_0

    :pswitch_9
    const/high16 v3, 0x40a00000    # 5.0f
    mul-float/2addr v3, v0
    const/high16 v5, 0x41980000    # 19.0f
    mul-float/2addr v5, v0
    new-instance v2, Landroid/graphics/RectF;
    invoke-direct {v2, v3, v3, v5, v5}, Landroid/graphics/RectF;-><init>(FFFF)V
    const/high16 v3, -0x3d900000    # -60.0f
    const/high16 v5, 0x43960000    # 300.0f
    invoke-virtual {v1, v2, v3, v5}, Landroid/graphics/Path;->addArc(Landroid/graphics/RectF;FF)V
    const/4 v3, 0x4
    new-array v2, v3, [F
    fill-array-data v2, :array_power
    invoke-static {v1, v0, v2}, Lcom/ashish/phoneremote/Look;->line(Landroid/graphics/Path;F[F)V
    goto/16 :goto_0

    .line 27
    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_3
        :pswitch_4
        :pswitch_5
        :pswitch_6
        :pswitch_8
        :pswitch_7
        :pswitch_9
    .end packed-switch

    .line 29
    :array_0
    .array-data 4
        0x41a00000    # 20.0f
        0x41400000    # 12.0f
        0x40a00000    # 5.0f
        0x41400000    # 12.0f
    .end array-data

    .line 30
    :array_1
    .array-data 4
        0x41300000    # 11.0f
        0x40c00000    # 6.0f
        0x40a00000    # 5.0f
        0x41400000    # 12.0f
        0x41300000    # 11.0f
        0x41900000    # 18.0f
    .end array-data

    .line 33
    :array_2
    .array-data 4
        0x40400000    # 3.0f
        0x41300000    # 11.0f
        0x41400000    # 12.0f
        0x40800000    # 4.0f
        0x41a80000    # 21.0f
        0x41300000    # 11.0f
    .end array-data

    .line 34
    :array_3
    .array-data 4
        0x40b00000    # 5.5f
        0x41200000    # 10.0f
        0x40b00000    # 5.5f
        0x41a00000    # 20.0f
        0x41940000    # 18.5f
        0x41a00000    # 20.0f
        0x41940000    # 18.5f
        0x41200000    # 10.0f
    .end array-data

    .line 37
    :array_4
    .array-data 4
        0x41000000    # 8.0f
        0x40a00000    # 5.0f
        0x41a80000    # 21.0f
        0x40a00000    # 5.0f
        0x41a80000    # 21.0f
        0x41980000    # 19.0f
        0x41000000    # 8.0f
        0x41980000    # 19.0f
        0x40000000    # 2.0f
        0x41400000    # 12.0f
        0x41000000    # 8.0f
        0x40a00000    # 5.0f
    .end array-data

    .line 38
    :array_5
    .array-data 4
        0x41300000    # 11.0f
        0x41100000    # 9.0f
        0x41880000    # 17.0f
        0x41700000    # 15.0f
    .end array-data

    .line 39
    :array_6
    .array-data 4
        0x41880000    # 17.0f
        0x41100000    # 9.0f
        0x41300000    # 11.0f
        0x41700000    # 15.0f
    .end array-data

    .line 42
    :array_7
    .array-data 4
        0x40400000    # 3.0f
        0x41100000    # 9.0f
        0x40e00000    # 7.0f
        0x41100000    # 9.0f
        0x41400000    # 12.0f
        0x40a00000    # 5.0f
        0x41400000    # 12.0f
        0x41980000    # 19.0f
        0x40e00000    # 7.0f
        0x41700000    # 15.0f
        0x40400000    # 3.0f
        0x41700000    # 15.0f
        0x40400000    # 3.0f
        0x41100000    # 9.0f
    .end array-data

    .line 43
    :array_8
    .array-data 4
        0x41800000    # 16.0f
        0x41180000    # 9.5f
        0x41a80000    # 21.0f
        0x41680000    # 14.5f
    .end array-data

    .line 44
    :array_9
    .array-data 4
        0x41a80000    # 21.0f
        0x41180000    # 9.5f
        0x41800000    # 16.0f
        0x41680000    # 14.5f
    .end array-data

    .line 47
    :array_a
    .array-data 4
        0x40400000    # 3.0f
        0x40c00000    # 6.0f
        0x41400000    # 12.0f
        0x41400000    # 12.0f
        0x40400000    # 3.0f
        0x41900000    # 18.0f
        0x40400000    # 3.0f
        0x40c00000    # 6.0f
    .end array-data

    .line 48
    :array_b
    .array-data 4
        0x41800000    # 16.0f
        0x40c00000    # 6.0f
        0x41800000    # 16.0f
        0x41900000    # 18.0f
    .end array-data

    .line 49
    :array_c
    .array-data 4
        0x41a80000    # 21.0f
        0x40c00000    # 6.0f
        0x41a80000    # 21.0f
        0x41900000    # 18.0f
    .end array-data

    .line 52
    :array_d
    .array-data 4
        0x40a00000    # 5.0f
        0x41400000    # 12.0f
        0x41980000    # 19.0f
        0x41400000    # 12.0f
    .end array-data

    .line 53
    :array_e
    .array-data 4
        0x41400000    # 12.0f
        0x40a00000    # 5.0f
        0x41400000    # 12.0f
        0x41980000    # 19.0f
    .end array-data

    .line 56
    :array_f
    .array-data 4
        0x40a00000    # 5.0f
        0x41400000    # 12.0f
        0x41980000    # 19.0f
        0x41400000    # 12.0f
    .end array-data

    .line 59
    :array_10
    .array-data 4
        0x41100000    # 9.0f
        0x40a00000    # 5.0f
        0x41280000    # 10.5f
        0x40400000    # 3.0f
        0x41580000    # 13.5f
        0x40400000    # 3.0f
        0x41700000    # 15.0f
        0x40a00000    # 5.0f
        0x41700000    # 15.0f
        0x41300000    # 11.0f
        0x41580000    # 13.5f
        0x41500000    # 13.0f
        0x41280000    # 10.5f
        0x41500000    # 13.0f
        0x41100000    # 9.0f
        0x41300000    # 11.0f
        0x41100000    # 9.0f
        0x40a00000    # 5.0f
    .end array-data

    .line 60
    :array_11
    .array-data 4
        0x40b00000    # 5.5f
        0x41280000    # 10.5f
        0x40c00000    # 6.0f
        0x41500000    # 13.0f
        0x41000000    # 8.0f
        0x41780000    # 15.5f
        0x41400000    # 12.0f
        0x41880000    # 17.0f
        0x41800000    # 16.0f
        0x41780000    # 15.5f
        0x41900000    # 18.0f
        0x41500000    # 13.0f
        0x41940000    # 18.5f
        0x41280000    # 10.5f
    .end array-data

    .line 61
    :array_12
    .array-data 4
        0x41400000    # 12.0f
        0x41880000    # 17.0f
        0x41400000    # 12.0f
        0x41a80000    # 21.0f
    .end array-data

    .line 62
    :array_13
    .array-data 4
        0x41080000    # 8.5f
        0x41a80000    # 21.0f
        0x41780000    # 15.5f
        0x41a80000    # 21.0f
    .end array-data

    .line 65
    :array_14
    .array-data 4
        0x40800000    # 4.0f
        0x40e00000    # 7.0f
        0x41a00000    # 20.0f
        0x40e00000    # 7.0f
    .end array-data

    .line 66
    :array_15
    .array-data 4
        0x40800000    # 4.0f
        0x41880000    # 17.0f
        0x41a00000    # 20.0f
        0x41880000    # 17.0f
    .end array-data

    :array_power
    .array-data 4
        0x41400000    # 12.0f
        0x40400000    # 3.0f
        0x41400000    # 12.0f
        0x41300000    # 11.0f
    .end array-data
.end method

.method private static varargs line(Landroid/graphics/Path;F[F)V
    .locals 3

    .prologue
    .line 79
    const/4 v0, 0x0

    aget v0, p2, v0

    mul-float/2addr v0, p1

    const/4 v1, 0x1

    aget v1, p2, v1

    mul-float/2addr v1, p1

    invoke-virtual {p0, v0, v1}, Landroid/graphics/Path;->moveTo(FF)V

    .line 80
    const/4 v0, 0x2

    :goto_0
    array-length v1, p2

    if-ge v0, v1, :cond_0

    aget v1, p2, v0

    mul-float/2addr v1, p1

    add-int/lit8 v2, v0, 0x1

    aget v2, p2, v2

    mul-float/2addr v2, p1

    invoke-virtual {p0, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    add-int/lit8 v0, v0, 0x2

    goto :goto_0

    .line 81
    :cond_0
    return-void
.end method
