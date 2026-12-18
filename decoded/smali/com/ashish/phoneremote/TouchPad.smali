.class final Lcom/ashish/phoneremote/TouchPad;
.super Landroid/view/View;
.source "TouchPad.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ashish/phoneremote/TouchPad$Listener;
    }
.end annotation


# static fields
.field private static final HOLD_MS:I = 0x1f4

.field private static final SLOP:F = 14.0f


# instance fields
.field private final density:F

.field private held:Z

.field private final hold:Ljava/lang/Runnable;

.field private lastX:F

.field private lastY:F

.field private final listener:Lcom/ashish/phoneremote/TouchPad$Listener;

.field private final paint:Landroid/graphics/Paint;

.field private panned:F

.field private restX:F

.field private restY:F

.field private scrolled:F

.field private touching:Z

.field private travelled:F

.field private twoFingers:Z


# direct methods
.method constructor <init>(Landroid/content/Context;Lcom/ashish/phoneremote/TouchPad$Listener;)V
    .locals 3

    .prologue
    .line 41
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 28
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/ashish/phoneremote/TouchPad;->paint:Landroid/graphics/Paint;

    .line 32
    new-instance v0, Lcom/ashish/phoneremote/TouchPad$1;

    invoke-direct {v0, p0}, Lcom/ashish/phoneremote/TouchPad$1;-><init>(Lcom/ashish/phoneremote/TouchPad;)V

    iput-object v0, p0, Lcom/ashish/phoneremote/TouchPad;->hold:Ljava/lang/Runnable;

    .line 42
    iput-object p2, p0, Lcom/ashish/phoneremote/TouchPad;->listener:Lcom/ashish/phoneremote/TouchPad$Listener;

    .line 43
    invoke-virtual {p0}, Lcom/ashish/phoneremote/TouchPad;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    iput v0, p0, Lcom/ashish/phoneremote/TouchPad;->density:F

    .line 44
    iget-object v0, p0, Lcom/ashish/phoneremote/TouchPad;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 45
    iget-object v0, p0, Lcom/ashish/phoneremote/TouchPad;->paint:Landroid/graphics/Paint;

    const/high16 v1, 0x41600000    # 14.0f

    iget v2, p0, Lcom/ashish/phoneremote/TouchPad;->density:F

    mul-float/2addr v1, v2

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 46
    return-void
.end method

.method static synthetic access$002(Lcom/ashish/phoneremote/TouchPad;Z)Z
    .locals 0

    .prologue
    .line 15
    iput-boolean p1, p0, Lcom/ashish/phoneremote/TouchPad;->held:Z

    return p1
.end method

.method static synthetic access$100(Lcom/ashish/phoneremote/TouchPad;)Lcom/ashish/phoneremote/TouchPad$Listener;
    .locals 1

    .prologue
    .line 15
    iget-object v0, p0, Lcom/ashish/phoneremote/TouchPad;->listener:Lcom/ashish/phoneremote/TouchPad$Listener;

    return-object v0
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 16

    .prologue
    .line 49
    invoke-virtual/range {p0 .. p0}, Lcom/ashish/phoneremote/TouchPad;->getWidth()I

    move-result v1

    int-to-float v13, v1

    invoke-virtual/range {p0 .. p0}, Lcom/ashish/phoneremote/TouchPad;->getHeight()I

    move-result v1

    int-to-float v5, v1

    const/high16 v1, 0x41c00000    # 24.0f

    move-object/from16 v0, p0

    iget v2, v0, Lcom/ashish/phoneremote/TouchPad;->density:F

    mul-float v14, v1, v2

    .line 50
    new-instance v15, Landroid/graphics/RectF;

    move-object/from16 v0, p0

    iget v1, v0, Lcom/ashish/phoneremote/TouchPad;->density:F

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    move-object/from16 v0, p0

    iget v2, v0, Lcom/ashish/phoneremote/TouchPad;->density:F

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    move-object/from16 v0, p0

    iget v3, v0, Lcom/ashish/phoneremote/TouchPad;->density:F

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    sub-float v3, v13, v3

    move-object/from16 v0, p0

    iget v4, v0, Lcom/ashish/phoneremote/TouchPad;->density:F

    const/high16 v6, 0x40000000    # 2.0f

    div-float/2addr v4, v6

    sub-float v4, v5, v4

    invoke-direct {v15, v1, v2, v3, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 51
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/ashish/phoneremote/TouchPad;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 52
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/ashish/phoneremote/TouchPad;->paint:Landroid/graphics/Paint;

    const/4 v2, -0x1

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 53
    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/ashish/phoneremote/TouchPad;->paint:Landroid/graphics/Paint;

    new-instance v1, Landroid/graphics/LinearGradient;

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const v6, -0xe3dbcc

    const v7, -0xece7de

    sget-object v8, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct/range {v1 .. v8}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v9, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 54
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/ashish/phoneremote/TouchPad;->paint:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    invoke-virtual {v0, v15, v14, v14, v1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 55
    move-object/from16 v0, p0

    iget-boolean v1, v0, Lcom/ashish/phoneremote/TouchPad;->touching:Z

    if-eqz v1, :cond_0

    .line 56
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/ashish/phoneremote/TouchPad;->paint:Landroid/graphics/Paint;

    new-instance v6, Landroid/graphics/RadialGradient;

    move-object/from16 v0, p0

    iget v7, v0, Lcom/ashish/phoneremote/TouchPad;->lastX:F

    move-object/from16 v0, p0

    iget v8, v0, Lcom/ashish/phoneremote/TouchPad;->lastY:F

    const/high16 v2, 0x428c0000    # 70.0f

    move-object/from16 v0, p0

    iget v3, v0, Lcom/ashish/phoneremote/TouchPad;->density:F

    mul-float v9, v2, v3

    const v10, -0x77a47301

    const v11, 0x5b8cff

    sget-object v12, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct/range {v6 .. v12}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v1, v6}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 58
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/ashish/phoneremote/TouchPad;->paint:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    invoke-virtual {v0, v15, v14, v14, v1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 60
    :cond_0
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/ashish/phoneremote/TouchPad;->paint:Landroid/graphics/Paint;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 61
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/ashish/phoneremote/TouchPad;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 62
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/ashish/phoneremote/TouchPad;->paint:Landroid/graphics/Paint;

    move-object/from16 v0, p0

    iget v2, v0, Lcom/ashish/phoneremote/TouchPad;->density:F

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 63
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/ashish/phoneremote/TouchPad;->paint:Landroid/graphics/Paint;

    move-object/from16 v0, p0

    iget-boolean v1, v0, Lcom/ashish/phoneremote/TouchPad;->touching:Z

    if-eqz v1, :cond_2

    const v1, -0xa47301

    :goto_0
    invoke-virtual {v2, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 64
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/ashish/phoneremote/TouchPad;->paint:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    invoke-virtual {v0, v15, v14, v14, v1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 65
    move-object/from16 v0, p0

    iget-boolean v1, v0, Lcom/ashish/phoneremote/TouchPad;->touching:Z

    if-nez v1, :cond_1

    const/high16 v1, 0x428c0000    # 70.0f

    move-object/from16 v0, p0

    iget v2, v0, Lcom/ashish/phoneremote/TouchPad;->density:F

    mul-float/2addr v1, v2

    cmpl-float v1, v5, v1

    if-lez v1, :cond_1

    .line 66
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/ashish/phoneremote/TouchPad;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 67
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/ashish/phoneremote/TouchPad;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 68
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/ashish/phoneremote/TouchPad;->paint:Landroid/graphics/Paint;

    const/high16 v2, 0x41600000    # 14.0f

    move-object/from16 v0, p0

    iget v3, v0, Lcom/ashish/phoneremote/TouchPad;->density:F

    mul-float/2addr v2, v3

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 69
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/ashish/phoneremote/TouchPad;->paint:Landroid/graphics/Paint;

    const v2, -0x7a6f5a

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 70
    const-string v1, "Drag to point  \u00b7  Tap to click"

    const/high16 v2, 0x40000000    # 2.0f

    div-float v2, v13, v2

    const/high16 v3, 0x40000000    # 2.0f

    div-float v3, v5, v3

    const/high16 v4, 0x40c00000    # 6.0f

    move-object/from16 v0, p0

    iget v6, v0, Lcom/ashish/phoneremote/TouchPad;->density:F

    mul-float/2addr v4, v6

    sub-float/2addr v3, v4

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/ashish/phoneremote/TouchPad;->paint:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 71
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/ashish/phoneremote/TouchPad;->paint:Landroid/graphics/Paint;

    const/high16 v2, 0x41400000    # 12.0f

    move-object/from16 v0, p0

    iget v3, v0, Lcom/ashish/phoneremote/TouchPad;->density:F

    mul-float/2addr v2, v3

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 72
    const-string v1, "Hold for OK  \u00b7  Two fingers to scroll"

    const/high16 v2, 0x40000000    # 2.0f

    div-float v2, v13, v2

    const/high16 v3, 0x40000000    # 2.0f

    div-float v3, v5, v3

    const/high16 v4, 0x41800000    # 16.0f

    move-object/from16 v0, p0

    iget v5, v0, Lcom/ashish/phoneremote/TouchPad;->density:F

    mul-float/2addr v4, v5

    add-float/2addr v3, v4

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/ashish/phoneremote/TouchPad;->paint:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 74
    :cond_1
    return-void

    .line 63
    :cond_2
    const v1, -0xd7cebe

    goto/16 :goto_0
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 10

    .prologue
    const/high16 v9, 0x41a00000    # 20.0f

    const/high16 v8, 0x41600000    # 14.0f

    const v7, 0x3fe66666    # 1.8f

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 77
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v2

    packed-switch v2, :pswitch_data_0

    .line 141
    :cond_0
    :goto_0
    :pswitch_0
    return v1

    .line 79
    :pswitch_1
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    iput v2, p0, Lcom/ashish/phoneremote/TouchPad;->lastX:F

    .line 80
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    iput v2, p0, Lcom/ashish/phoneremote/TouchPad;->lastY:F

    .line 81
    const/4 v2, 0x0

    iput v2, p0, Lcom/ashish/phoneremote/TouchPad;->restY:F

    iput v2, p0, Lcom/ashish/phoneremote/TouchPad;->restX:F

    iput v2, p0, Lcom/ashish/phoneremote/TouchPad;->panned:F

    iput v2, p0, Lcom/ashish/phoneremote/TouchPad;->scrolled:F

    iput v2, p0, Lcom/ashish/phoneremote/TouchPad;->travelled:F

    .line 82
    iput-boolean v0, p0, Lcom/ashish/phoneremote/TouchPad;->held:Z

    iput-boolean v0, p0, Lcom/ashish/phoneremote/TouchPad;->twoFingers:Z

    .line 83
    iget-object v0, p0, Lcom/ashish/phoneremote/TouchPad;->hold:Ljava/lang/Runnable;

    const-wide/16 v2, 0x1f4

    invoke-virtual {p0, v0, v2, v3}, Lcom/ashish/phoneremote/TouchPad;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 84
    iput-boolean v1, p0, Lcom/ashish/phoneremote/TouchPad;->touching:Z

    .line 85
    invoke-virtual {p0}, Lcom/ashish/phoneremote/TouchPad;->invalidate()V

    .line 86
    invoke-virtual {p0}, Lcom/ashish/phoneremote/TouchPad;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    invoke-interface {v0, v1}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    goto :goto_0

    .line 89
    :pswitch_2
    iput-boolean v1, p0, Lcom/ashish/phoneremote/TouchPad;->twoFingers:Z

    .line 90
    iget-object v0, p0, Lcom/ashish/phoneremote/TouchPad;->hold:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lcom/ashish/phoneremote/TouchPad;->removeCallbacks(Ljava/lang/Runnable;)Z

    goto :goto_0

    .line 93
    :pswitch_3
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    iget v3, p0, Lcom/ashish/phoneremote/TouchPad;->lastX:F

    sub-float/2addr v2, v3

    iget v3, p0, Lcom/ashish/phoneremote/TouchPad;->density:F

    div-float/2addr v2, v3

    .line 94
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v3

    iget v4, p0, Lcom/ashish/phoneremote/TouchPad;->lastY:F

    sub-float/2addr v3, v4

    iget v4, p0, Lcom/ashish/phoneremote/TouchPad;->density:F

    div-float/2addr v3, v4

    .line 95
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v4

    iput v4, p0, Lcom/ashish/phoneremote/TouchPad;->lastX:F

    .line 96
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v4

    iput v4, p0, Lcom/ashish/phoneremote/TouchPad;->lastY:F

    .line 97
    iget v4, p0, Lcom/ashish/phoneremote/TouchPad;->travelled:F

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v5

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v6

    add-float/2addr v5, v6

    add-float/2addr v4, v5

    iput v4, p0, Lcom/ashish/phoneremote/TouchPad;->travelled:F

    .line 98
    invoke-virtual {p0}, Lcom/ashish/phoneremote/TouchPad;->invalidate()V

    .line 99
    iget v4, p0, Lcom/ashish/phoneremote/TouchPad;->travelled:F

    cmpl-float v4, v4, v8

    if-ltz v4, :cond_1

    iget-object v4, p0, Lcom/ashish/phoneremote/TouchPad;->hold:Ljava/lang/Runnable;

    invoke-virtual {p0, v4}, Lcom/ashish/phoneremote/TouchPad;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 100
    :cond_1
    iget-boolean v4, p0, Lcom/ashish/phoneremote/TouchPad;->twoFingers:Z

    if-eqz v4, :cond_5

    .line 102
    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v4

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v5

    cmpl-float v4, v4, v5

    if-lez v4, :cond_2

    move v0, v1

    .line 104
    :cond_2
    if-eqz v0, :cond_4

    iget v0, p0, Lcom/ashish/phoneremote/TouchPad;->panned:F

    div-float/2addr v2, v9

    sub-float/2addr v0, v2

    iput v0, p0, Lcom/ashish/phoneremote/TouchPad;->panned:F

    .line 106
    :goto_1
    iget v0, p0, Lcom/ashish/phoneremote/TouchPad;->scrolled:F

    float-to-int v0, v0

    iget v2, p0, Lcom/ashish/phoneremote/TouchPad;->panned:F

    float-to-int v2, v2

    .line 107
    if-nez v0, :cond_3

    if-eqz v2, :cond_0

    .line 108
    :cond_3
    iget v3, p0, Lcom/ashish/phoneremote/TouchPad;->scrolled:F

    int-to-float v4, v0

    sub-float/2addr v3, v4

    iput v3, p0, Lcom/ashish/phoneremote/TouchPad;->scrolled:F

    .line 109
    iget v3, p0, Lcom/ashish/phoneremote/TouchPad;->panned:F

    int-to-float v4, v2

    sub-float/2addr v3, v4

    iput v3, p0, Lcom/ashish/phoneremote/TouchPad;->panned:F

    .line 110
    iget-object v3, p0, Lcom/ashish/phoneremote/TouchPad;->listener:Lcom/ashish/phoneremote/TouchPad$Listener;

    invoke-interface {v3, v0, v2}, Lcom/ashish/phoneremote/TouchPad$Listener;->scroll(II)V

    goto/16 :goto_0

    .line 105
    :cond_4
    iget v0, p0, Lcom/ashish/phoneremote/TouchPad;->scrolled:F

    div-float v2, v3, v9

    add-float/2addr v0, v2

    iput v0, p0, Lcom/ashish/phoneremote/TouchPad;->scrolled:F

    goto :goto_1

    .line 113
    :cond_5
    iget v0, p0, Lcom/ashish/phoneremote/TouchPad;->restX:F

    mul-float/2addr v2, v7

    add-float/2addr v0, v2

    iput v0, p0, Lcom/ashish/phoneremote/TouchPad;->restX:F

    .line 114
    iget v0, p0, Lcom/ashish/phoneremote/TouchPad;->restY:F

    mul-float v2, v3, v7

    add-float/2addr v0, v2

    iput v0, p0, Lcom/ashish/phoneremote/TouchPad;->restY:F

    .line 115
    iget v0, p0, Lcom/ashish/phoneremote/TouchPad;->restX:F

    float-to-int v0, v0

    iget v2, p0, Lcom/ashish/phoneremote/TouchPad;->restY:F

    float-to-int v2, v2

    .line 116
    if-nez v0, :cond_6

    if-eqz v2, :cond_0

    .line 117
    :cond_6
    iget v3, p0, Lcom/ashish/phoneremote/TouchPad;->restX:F

    int-to-float v4, v0

    sub-float/2addr v3, v4

    iput v3, p0, Lcom/ashish/phoneremote/TouchPad;->restX:F

    .line 118
    iget v3, p0, Lcom/ashish/phoneremote/TouchPad;->restY:F

    int-to-float v4, v2

    sub-float/2addr v3, v4

    iput v3, p0, Lcom/ashish/phoneremote/TouchPad;->restY:F

    .line 119
    iget-object v3, p0, Lcom/ashish/phoneremote/TouchPad;->listener:Lcom/ashish/phoneremote/TouchPad$Listener;

    invoke-interface {v3, v0, v2}, Lcom/ashish/phoneremote/TouchPad$Listener;->move(II)V

    goto/16 :goto_0

    .line 125
    :pswitch_4
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionIndex()I

    move-result v2

    if-nez v2, :cond_7

    move v0, v1

    .line 126
    :cond_7
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getX(I)F

    move-result v2

    iput v2, p0, Lcom/ashish/phoneremote/TouchPad;->lastX:F

    .line 127
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getY(I)F

    move-result v0

    iput v0, p0, Lcom/ashish/phoneremote/TouchPad;->lastY:F

    goto/16 :goto_0

    .line 130
    :pswitch_5
    iput-boolean v0, p0, Lcom/ashish/phoneremote/TouchPad;->touching:Z

    .line 131
    invoke-virtual {p0}, Lcom/ashish/phoneremote/TouchPad;->invalidate()V

    .line 132
    iget-object v0, p0, Lcom/ashish/phoneremote/TouchPad;->hold:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lcom/ashish/phoneremote/TouchPad;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 133
    iget-boolean v0, p0, Lcom/ashish/phoneremote/TouchPad;->twoFingers:Z

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/ashish/phoneremote/TouchPad;->held:Z

    if-nez v0, :cond_0

    iget v0, p0, Lcom/ashish/phoneremote/TouchPad;->travelled:F

    cmpg-float v0, v0, v8

    if-gez v0, :cond_0

    iget-object v0, p0, Lcom/ashish/phoneremote/TouchPad;->listener:Lcom/ashish/phoneremote/TouchPad$Listener;

    invoke-interface {v0}, Lcom/ashish/phoneremote/TouchPad$Listener;->click()V

    goto/16 :goto_0

    .line 136
    :pswitch_6
    iput-boolean v0, p0, Lcom/ashish/phoneremote/TouchPad;->touching:Z

    .line 137
    invoke-virtual {p0}, Lcom/ashish/phoneremote/TouchPad;->invalidate()V

    .line 138
    iget-object v0, p0, Lcom/ashish/phoneremote/TouchPad;->hold:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lcom/ashish/phoneremote/TouchPad;->removeCallbacks(Ljava/lang/Runnable;)Z

    goto/16 :goto_0

    .line 77
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_5
        :pswitch_3
        :pswitch_6
        :pswitch_0
        :pswitch_2
        :pswitch_4
    .end packed-switch
.end method
