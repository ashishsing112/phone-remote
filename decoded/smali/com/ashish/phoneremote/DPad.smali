.class final Lcom/ashish/phoneremote/DPad;
.super Landroid/view/View;
.source "DPad.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ashish/phoneremote/DPad$Listener;
    }
.end annotation


# static fields
.field private static final CENTRE:F = 0.42f

.field private static final CODES:[I


# instance fields
.field private final density:F

.field private down:I

.field private final listener:Lcom/ashish/phoneremote/DPad$Listener;

.field private final paint:Landroid/graphics/Paint;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 19
    const/4 v0, 0x5

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Lcom/ashish/phoneremote/DPad;->CODES:[I

    return-void

    nop

    :array_0
    .array-data 4
        0x4f
        0x51
        0x50
        0x52
        0x28
    .end array-data
.end method

.method constructor <init>(Landroid/content/Context;Lcom/ashish/phoneremote/DPad$Listener;)V
    .locals 2

    .prologue
    .line 28
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 24
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/ashish/phoneremote/DPad;->paint:Landroid/graphics/Paint;

    .line 25
    const/4 v0, -0x1

    iput v0, p0, Lcom/ashish/phoneremote/DPad;->down:I

    .line 29
    iput-object p2, p0, Lcom/ashish/phoneremote/DPad;->listener:Lcom/ashish/phoneremote/DPad$Listener;

    .line 30
    invoke-virtual {p0}, Lcom/ashish/phoneremote/DPad;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    iput v0, p0, Lcom/ashish/phoneremote/DPad;->density:F

    .line 31
    const-string v0, "Direction pad"

    invoke-virtual {p0, v0}, Lcom/ashish/phoneremote/DPad;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 32
    return-void
.end method

.method private zone(FF)I
    .locals 9

    .prologue
    const/4 v8, 0x0

    const/high16 v4, 0x40000000    # 2.0f

    .line 35
    invoke-virtual {p0}, Lcom/ashish/phoneremote/DPad;->getWidth()I

    move-result v0

    int-to-float v0, v0

    div-float/2addr v0, v4

    sub-float v0, p1, v0

    invoke-virtual {p0}, Lcom/ashish/phoneremote/DPad;->getHeight()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v1, v4

    sub-float v1, p2, v1

    .line 36
    invoke-virtual {p0}, Lcom/ashish/phoneremote/DPad;->getWidth()I

    move-result v2

    invoke-virtual {p0}, Lcom/ashish/phoneremote/DPad;->getHeight()I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v2, v4

    .line 37
    float-to-double v4, v0

    float-to-double v6, v1

    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v4

    .line 38
    const v3, 0x3f8a3d71    # 1.08f

    mul-float/2addr v3, v2

    float-to-double v6, v3

    cmpl-double v3, v4, v6

    if-lez v3, :cond_0

    const/4 v0, -0x1

    .line 41
    :goto_0
    return v0

    .line 39
    :cond_0
    const v3, 0x3ed70a3d    # 0.42f

    mul-float/2addr v2, v3

    float-to-double v2, v2

    cmpg-double v2, v4, v2

    if-gtz v2, :cond_1

    const/4 v0, 0x4

    goto :goto_0

    .line 40
    :cond_1
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v2

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v3

    cmpl-float v2, v2, v3

    if-lez v2, :cond_3

    cmpl-float v0, v0, v8

    if-lez v0, :cond_2

    const/4 v0, 0x0

    goto :goto_0

    :cond_2
    const/4 v0, 0x2

    goto :goto_0

    .line 41
    :cond_3
    cmpl-float v0, v1, v8

    if-lez v0, :cond_4

    const/4 v0, 0x1

    goto :goto_0

    :cond_4
    const/4 v0, 0x3

    goto :goto_0
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 10

    .prologue
    .line 45
    invoke-virtual {p0}, Lcom/ashish/phoneremote/DPad;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x40000000    # 2.0f

    div-float v6, v0, v1

    invoke-virtual {p0}, Lcom/ashish/phoneremote/DPad;->getHeight()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x40000000    # 2.0f

    div-float v7, v0, v1

    .line 46
    invoke-virtual {p0}, Lcom/ashish/phoneremote/DPad;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Lcom/ashish/phoneremote/DPad;->getHeight()I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    iget v1, p0, Lcom/ashish/phoneremote/DPad;->density:F

    sub-float v8, v0, v1

    .line 47
    iget-object v0, p0, Lcom/ashish/phoneremote/DPad;->paint:Landroid/graphics/Paint;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 48
    iget-object v0, p0, Lcom/ashish/phoneremote/DPad;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 49
    iget-object v0, p0, Lcom/ashish/phoneremote/DPad;->paint:Landroid/graphics/Paint;

    const v1, -0xe5dfd5

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 50
    iget-object v0, p0, Lcom/ashish/phoneremote/DPad;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v6, v7, v8, v0}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 51
    iget v0, p0, Lcom/ashish/phoneremote/DPad;->down:I

    if-ltz v0, :cond_0

    iget v0, p0, Lcom/ashish/phoneremote/DPad;->down:I

    const/4 v1, 0x4

    if-ge v0, v1, :cond_0

    .line 52
    iget-object v0, p0, Lcom/ashish/phoneremote/DPad;->paint:Landroid/graphics/Paint;

    const v1, -0xd1b57a

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 53
    new-instance v1, Landroid/graphics/RectF;

    sub-float v0, v6, v8

    sub-float v2, v7, v8

    add-float v3, v6, v8

    add-float v4, v7, v8

    invoke-direct {v1, v0, v2, v3, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget v0, p0, Lcom/ashish/phoneremote/DPad;->down:I

    mul-int/lit8 v0, v0, 0x5a

    add-int/lit8 v0, v0, -0x2d

    int-to-float v2, v0

    const/high16 v3, 0x42b40000    # 90.0f

    const/4 v4, 0x1

    iget-object v5, p0, Lcom/ashish/phoneremote/DPad;->paint:Landroid/graphics/Paint;

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 56
    :cond_0
    iget-object v0, p0, Lcom/ashish/phoneremote/DPad;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 57
    iget-object v0, p0, Lcom/ashish/phoneremote/DPad;->paint:Landroid/graphics/Paint;

    iget v1, p0, Lcom/ashish/phoneremote/DPad;->density:F

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 58
    iget-object v0, p0, Lcom/ashish/phoneremote/DPad;->paint:Landroid/graphics/Paint;

    const v1, -0xd7cebe

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 59
    iget-object v0, p0, Lcom/ashish/phoneremote/DPad;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v6, v7, v8, v0}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 62
    const v0, 0x3fb5c28f    # 1.42f

    mul-float/2addr v0, v8

    const/high16 v1, 0x40000000    # 2.0f

    div-float v2, v0, v1

    const/high16 v0, 0x40e00000    # 7.0f

    iget v1, p0, Lcom/ashish/phoneremote/DPad;->density:F

    mul-float v3, v0, v1

    .line 63
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    const/4 v0, 0x4

    if-ge v1, v0, :cond_2

    .line 64
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 65
    invoke-virtual {p1, v6, v7}, Landroid/graphics/Canvas;->translate(FF)V

    .line 66
    mul-int/lit8 v0, v1, 0x5a

    int-to-float v0, v0

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->rotate(F)V

    .line 67
    new-instance v4, Landroid/graphics/Path;

    invoke-direct {v4}, Landroid/graphics/Path;-><init>()V

    .line 68
    const/high16 v0, 0x40000000    # 2.0f

    div-float v0, v3, v0

    sub-float v0, v2, v0

    neg-float v5, v3

    invoke-virtual {v4, v0, v5}, Landroid/graphics/Path;->moveTo(FF)V

    .line 69
    const/high16 v0, 0x40000000    # 2.0f

    div-float v0, v3, v0

    add-float/2addr v0, v2

    const/4 v5, 0x0

    invoke-virtual {v4, v0, v5}, Landroid/graphics/Path;->lineTo(FF)V

    .line 70
    const/high16 v0, 0x40000000    # 2.0f

    div-float v0, v3, v0

    sub-float v0, v2, v0

    invoke-virtual {v4, v0, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 71
    iget-object v0, p0, Lcom/ashish/phoneremote/DPad;->paint:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 72
    iget-object v0, p0, Lcom/ashish/phoneremote/DPad;->paint:Landroid/graphics/Paint;

    const/high16 v5, 0x40200000    # 2.5f

    iget v9, p0, Lcom/ashish/phoneremote/DPad;->density:F

    mul-float/2addr v5, v9

    invoke-virtual {v0, v5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 73
    iget-object v0, p0, Lcom/ashish/phoneremote/DPad;->paint:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v5}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 74
    iget-object v0, p0, Lcom/ashish/phoneremote/DPad;->paint:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v0, v5}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 75
    iget-object v5, p0, Lcom/ashish/phoneremote/DPad;->paint:Landroid/graphics/Paint;

    iget v0, p0, Lcom/ashish/phoneremote/DPad;->down:I

    if-ne v0, v1, :cond_1

    const v0, -0x15110a

    :goto_1
    invoke-virtual {v5, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 76
    iget-object v0, p0, Lcom/ashish/phoneremote/DPad;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v4, v0}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 77
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 63
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0

    .line 75
    :cond_1
    const v0, -0x7a6f5a

    goto :goto_1

    .line 80
    :cond_2
    iget-object v0, p0, Lcom/ashish/phoneremote/DPad;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 81
    iget-object v1, p0, Lcom/ashish/phoneremote/DPad;->paint:Landroid/graphics/Paint;

    iget v0, p0, Lcom/ashish/phoneremote/DPad;->down:I

    const/4 v2, 0x4

    if-ne v0, v2, :cond_3

    const v0, -0xd1b57a

    :goto_2
    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 82
    const v0, 0x3ed70a3d    # 0.42f

    mul-float/2addr v0, v8

    iget-object v1, p0, Lcom/ashish/phoneremote/DPad;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v6, v7, v0, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 83
    iget-object v0, p0, Lcom/ashish/phoneremote/DPad;->paint:Landroid/graphics/Paint;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 84
    iget-object v0, p0, Lcom/ashish/phoneremote/DPad;->paint:Landroid/graphics/Paint;

    const/high16 v1, 0x41900000    # 18.0f

    iget v2, p0, Lcom/ashish/phoneremote/DPad;->density:F

    mul-float/2addr v1, v2

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 85
    iget-object v0, p0, Lcom/ashish/phoneremote/DPad;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 86
    iget-object v0, p0, Lcom/ashish/phoneremote/DPad;->paint:Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setFakeBoldText(Z)V

    .line 87
    const-string v0, "OK"

    const/high16 v1, 0x40d00000    # 6.5f

    iget v2, p0, Lcom/ashish/phoneremote/DPad;->density:F

    mul-float/2addr v1, v2

    add-float/2addr v1, v7

    iget-object v2, p0, Lcom/ashish/phoneremote/DPad;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v6, v1, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 88
    iget-object v0, p0, Lcom/ashish/phoneremote/DPad;->paint:Landroid/graphics/Paint;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setFakeBoldText(Z)V

    .line 89
    return-void

    .line 81
    :cond_3
    const v0, -0xa47301

    goto :goto_2
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 5

    .prologue
    const/4 v4, -0x1

    const/4 v0, 0x1

    .line 92
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v1

    packed-switch v1, :pswitch_data_0

    .line 109
    :goto_0
    :pswitch_0
    return v0

    .line 94
    :pswitch_1
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    invoke-direct {p0, v1, v2}, Lcom/ashish/phoneremote/DPad;->zone(FF)I

    move-result v1

    iput v1, p0, Lcom/ashish/phoneremote/DPad;->down:I

    .line 95
    iget v1, p0, Lcom/ashish/phoneremote/DPad;->down:I

    if-gez v1, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    .line 96
    :cond_0
    invoke-virtual {p0, v0}, Lcom/ashish/phoneremote/DPad;->performHapticFeedback(I)Z

    .line 97
    invoke-virtual {p0}, Lcom/ashish/phoneremote/DPad;->invalidate()V

    goto :goto_0

    .line 100
    :pswitch_2
    iget v1, p0, Lcom/ashish/phoneremote/DPad;->down:I

    if-ltz v1, :cond_1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    invoke-direct {p0, v1, v2}, Lcom/ashish/phoneremote/DPad;->zone(FF)I

    move-result v1

    iget v2, p0, Lcom/ashish/phoneremote/DPad;->down:I

    if-ne v1, v2, :cond_1

    iget-object v1, p0, Lcom/ashish/phoneremote/DPad;->listener:Lcom/ashish/phoneremote/DPad$Listener;

    sget-object v2, Lcom/ashish/phoneremote/DPad;->CODES:[I

    iget v3, p0, Lcom/ashish/phoneremote/DPad;->down:I

    aget v2, v2, v3

    invoke-interface {v1, v2}, Lcom/ashish/phoneremote/DPad$Listener;->press(I)V

    .line 101
    :cond_1
    iput v4, p0, Lcom/ashish/phoneremote/DPad;->down:I

    .line 102
    invoke-virtual {p0}, Lcom/ashish/phoneremote/DPad;->invalidate()V

    goto :goto_0

    .line 105
    :pswitch_3
    iput v4, p0, Lcom/ashish/phoneremote/DPad;->down:I

    .line 106
    invoke-virtual {p0}, Lcom/ashish/phoneremote/DPad;->invalidate()V

    goto :goto_0

    .line 92
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_2
        :pswitch_0
        :pswitch_3
    .end packed-switch
.end method
