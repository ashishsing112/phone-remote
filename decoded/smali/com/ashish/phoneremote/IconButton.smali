.class final Lcom/ashish/phoneremote/IconButton;
.super Landroid/view/View;
.source "IconButton.java"


# instance fields
.field private final density:F

.field private final icon:I

.field private final label:Ljava/lang/String;

.field private final paint:Landroid/graphics/Paint;


# direct methods
.method constructor <init>(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)V
    .locals 2

    .prologue
    const/4 v1, 0x1

    .line 16
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 13
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/ashish/phoneremote/IconButton;->paint:Landroid/graphics/Paint;

    .line 17
    iput p2, p0, Lcom/ashish/phoneremote/IconButton;->icon:I

    .line 18
    iput-object p3, p0, Lcom/ashish/phoneremote/IconButton;->label:Ljava/lang/String;

    .line 19
    invoke-virtual {p0}, Lcom/ashish/phoneremote/IconButton;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    iput v0, p0, Lcom/ashish/phoneremote/IconButton;->density:F

    .line 20
    invoke-virtual {p0, v1}, Lcom/ashish/phoneremote/IconButton;->setClickable(Z)V

    .line 21
    invoke-virtual {p0, p4}, Lcom/ashish/phoneremote/IconButton;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 22
    return-void
.end method


# virtual methods
.method protected drawableStateChanged()V
    .locals 0

    .prologue
    .line 25
    invoke-super {p0}, Landroid/view/View;->drawableStateChanged()V

    .line 26
    invoke-virtual {p0}, Lcom/ashish/phoneremote/IconButton;->invalidate()V

    .line 27
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 11

    .prologue
    const v10, -0x15110a

    const/4 v8, 0x0

    const/high16 v9, 0x40000000    # 2.0f

    .line 30
    invoke-virtual {p0}, Lcom/ashish/phoneremote/IconButton;->getWidth()I

    move-result v0

    int-to-float v1, v0

    invoke-virtual {p0}, Lcom/ashish/phoneremote/IconButton;->getHeight()I

    move-result v0

    int-to-float v2, v0

    .line 31
    invoke-virtual {p0}, Lcom/ashish/phoneremote/IconButton;->isPressed()Z

    move-result v0

    .line 32
    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v3

    const v4, 0x3eae147b    # 0.34f

    mul-float/2addr v3, v4

    if-eqz v0, :cond_3

    const v4, -0xd1b57a

    .line 33
    :goto_0
    if-eqz v0, :cond_4

    const v5, -0xa47301

    :goto_1
    iget v6, p0, Lcom/ashish/phoneremote/IconButton;->density:F

    iget-object v7, p0, Lcom/ashish/phoneremote/IconButton;->paint:Landroid/graphics/Paint;

    move-object v0, p1

    .line 32
    invoke-static/range {v0 .. v7}, Lcom/ashish/phoneremote/Look;->card(Landroid/graphics/Canvas;FFFIIFLandroid/graphics/Paint;)V

    .line 34
    iget-object v0, p0, Lcom/ashish/phoneremote/IconButton;->paint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 35
    iget-object v0, p0, Lcom/ashish/phoneremote/IconButton;->paint:Landroid/graphics/Paint;

    const/high16 v3, 0x41600000    # 14.0f

    iget v4, p0, Lcom/ashish/phoneremote/IconButton;->density:F

    mul-float/2addr v3, v4

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 36
    iget-object v0, p0, Lcom/ashish/phoneremote/IconButton;->paint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 37
    iget v0, p0, Lcom/ashish/phoneremote/IconButton;->icon:I

    if-nez v0, :cond_5

    move v4, v8

    .line 38
    :goto_2
    iget-object v0, p0, Lcom/ashish/phoneremote/IconButton;->label:Ljava/lang/String;

    if-nez v0, :cond_6

    move v0, v8

    .line 39
    :goto_3
    iget v3, p0, Lcom/ashish/phoneremote/IconButton;->icon:I

    if-eqz v3, :cond_0

    iget-object v3, p0, Lcom/ashish/phoneremote/IconButton;->label:Ljava/lang/String;

    if-eqz v3, :cond_0

    const/high16 v3, 0x41000000    # 8.0f

    iget v5, p0, Lcom/ashish/phoneremote/IconButton;->density:F

    mul-float v8, v3, v5

    .line 40
    :cond_0
    sub-float/2addr v1, v4

    sub-float/2addr v1, v8

    sub-float v0, v1, v0

    div-float/2addr v0, v9

    .line 41
    iget-object v1, p0, Lcom/ashish/phoneremote/IconButton;->label:Ljava/lang/String;

    if-eqz v1, :cond_1

    .line 42
    iget-object v1, p0, Lcom/ashish/phoneremote/IconButton;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v10}, Landroid/graphics/Paint;->setColor(I)V

    .line 43
    iget-object v1, p0, Lcom/ashish/phoneremote/IconButton;->label:Ljava/lang/String;

    add-float v3, v0, v4

    add-float/2addr v3, v8

    div-float v5, v2, v9

    const/high16 v6, 0x40a00000    # 5.0f

    iget v7, p0, Lcom/ashish/phoneremote/IconButton;->density:F

    mul-float/2addr v6, v7

    add-float/2addr v5, v6

    iget-object v6, p0, Lcom/ashish/phoneremote/IconButton;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v3, v5, v6}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 45
    :cond_1
    iget v1, p0, Lcom/ashish/phoneremote/IconButton;->icon:I

    if-eqz v1, :cond_2

    iget v1, p0, Lcom/ashish/phoneremote/IconButton;->icon:I

    div-float v3, v4, v9

    add-float v5, v0, v3

    div-float v3, v2, v9

    iget-object v6, p0, Lcom/ashish/phoneremote/IconButton;->paint:Landroid/graphics/Paint;

    move-object v0, p1

    move v2, v5

    move v5, v10

    invoke-static/range {v0 .. v6}, Lcom/ashish/phoneremote/Look;->icon(Landroid/graphics/Canvas;IFFFILandroid/graphics/Paint;)V

    .line 46
    :cond_2
    return-void

    .line 32
    :cond_3
    const v4, -0xe5dfd5

    goto :goto_0

    .line 33
    :cond_4
    const v5, -0xd7cebe

    goto :goto_1

    .line 37
    :cond_5
    const/high16 v0, 0x41b00000    # 22.0f

    iget v3, p0, Lcom/ashish/phoneremote/IconButton;->density:F

    mul-float v4, v0, v3

    goto :goto_2

    .line 38
    :cond_6
    iget-object v0, p0, Lcom/ashish/phoneremote/IconButton;->paint:Landroid/graphics/Paint;

    iget-object v3, p0, Lcom/ashish/phoneremote/IconButton;->label:Ljava/lang/String;

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v0

    goto :goto_3
.end method
