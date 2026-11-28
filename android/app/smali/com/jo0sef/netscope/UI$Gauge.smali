.class Lcom/jo0sef/netscope/UI$Gauge;
.super Landroid/view/View;
.source "UI.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jo0sef/netscope/UI;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "Gauge"
.end annotation


# instance fields
.field main:Ljava/lang/String;

.field p:Landroid/graphics/Paint;

.field sub:Ljava/lang/String;

.field value:D


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 107
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const-string p1, "0"

    .line 105
    iput-object p1, p0, Lcom/jo0sef/netscope/UI$Gauge;->main:Ljava/lang/String;

    const-string p1, ""

    iput-object p1, p0, Lcom/jo0sef/netscope/UI$Gauge;->sub:Ljava/lang/String;

    .line 106
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/jo0sef/netscope/UI$Gauge;->p:Landroid/graphics/Paint;

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 12

    .line 116
    invoke-virtual {p0}, Lcom/jo0sef/netscope/UI$Gauge;->getWidth()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0}, Lcom/jo0sef/netscope/UI$Gauge;->getHeight()I

    move-result v1

    int-to-float v1, v1

    .line 117
    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v2

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    const/high16 v4, 0x41600000    # 14.0f

    invoke-static {v4}, Lcom/jo0sef/netscope/UI;->dp(F)I

    move-result v5

    int-to-float v5, v5

    sub-float/2addr v2, v5

    .line 118
    new-instance v11, Landroid/graphics/RectF;

    div-float/2addr v0, v3

    sub-float v5, v0, v2

    div-float/2addr v1, v3

    sub-float v3, v1, v2

    add-float v6, v0, v2

    add-float/2addr v2, v1

    invoke-direct {v11, v5, v3, v6, v2}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 119
    iget-object v2, p0, Lcom/jo0sef/netscope/UI$Gauge;->p:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v2, p0, Lcom/jo0sef/netscope/UI$Gauge;->p:Landroid/graphics/Paint;

    invoke-static {v4}, Lcom/jo0sef/netscope/UI;->dp(F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v2, p0, Lcom/jo0sef/netscope/UI$Gauge;->p:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 120
    iget-object v2, p0, Lcom/jo0sef/netscope/UI$Gauge;->p:Landroid/graphics/Paint;

    sget-boolean v3, Lcom/jo0sef/netscope/UI;->dark:Z

    if-eqz v3, :cond_0

    const v3, 0x22ffffff

    goto :goto_0

    :cond_0
    const/high16 v3, 0x1a000000

    :goto_0
    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v7, 0x43070000    # 135.0f

    const/high16 v8, 0x43870000    # 270.0f

    const/4 v9, 0x0

    .line 121
    iget-object v10, p0, Lcom/jo0sef/netscope/UI$Gauge;->p:Landroid/graphics/Paint;

    move-object v5, p1

    move-object v6, v11

    invoke-virtual/range {v5 .. v10}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 122
    iget-wide v2, p0, Lcom/jo0sef/netscope/UI$Gauge;->value:D

    const-wide/high16 v4, 0x3ff0000000000000L    # 1.0

    add-double/2addr v2, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->log10(D)D

    move-result-wide v2

    const-wide v6, 0x408f480000000000L    # 1001.0

    invoke-static {v6, v7}, Ljava/lang/Math;->log10(D)D

    move-result-wide v6

    div-double/2addr v2, v6

    invoke-static {v4, v5, v2, v3}, Ljava/lang/Math;->min(DD)D

    move-result-wide v2

    const-wide v4, 0x3f689374bc6a7efaL    # 0.003

    cmpl-double v4, v2, v4

    if-lez v4, :cond_1

    .line 123
    iget-object v4, p0, Lcom/jo0sef/netscope/UI$Gauge;->p:Landroid/graphics/Paint;

    sget v5, Lcom/jo0sef/netscope/UI;->accent:I

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v7, 0x43070000    # 135.0f

    const-wide v4, 0x4070e00000000000L    # 270.0

    mul-double/2addr v2, v4

    double-to-float v8, v2

    const/4 v9, 0x0

    iget-object v10, p0, Lcom/jo0sef/netscope/UI$Gauge;->p:Landroid/graphics/Paint;

    move-object v5, p1

    move-object v6, v11

    invoke-virtual/range {v5 .. v10}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 124
    :cond_1
    iget-object v2, p0, Lcom/jo0sef/netscope/UI$Gauge;->p:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v2, p0, Lcom/jo0sef/netscope/UI$Gauge;->p:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 125
    iget-object v2, p0, Lcom/jo0sef/netscope/UI$Gauge;->p:Landroid/graphics/Paint;

    invoke-static {}, Lcom/jo0sef/netscope/UI;->fg()I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v2, p0, Lcom/jo0sef/netscope/UI$Gauge;->p:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    iget-object v2, p0, Lcom/jo0sef/netscope/UI$Gauge;->p:Landroid/graphics/Paint;

    const/high16 v3, 0x42400000    # 48.0f

    invoke-static {v3}, Lcom/jo0sef/netscope/UI;->dp(F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 126
    iget-object v2, p0, Lcom/jo0sef/netscope/UI$Gauge;->main:Ljava/lang/String;

    const/high16 v3, 0x41000000    # 8.0f

    invoke-static {v3}, Lcom/jo0sef/netscope/UI;->dp(F)I

    move-result v3

    int-to-float v3, v3

    add-float/2addr v3, v1

    iget-object v4, p0, Lcom/jo0sef/netscope/UI$Gauge;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v0, v3, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 127
    iget-object v2, p0, Lcom/jo0sef/netscope/UI$Gauge;->p:Landroid/graphics/Paint;

    invoke-static {}, Lcom/jo0sef/netscope/UI;->fg2()I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v2, p0, Lcom/jo0sef/netscope/UI$Gauge;->p:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    iget-object v2, p0, Lcom/jo0sef/netscope/UI$Gauge;->p:Landroid/graphics/Paint;

    const/high16 v3, 0x41700000    # 15.0f

    invoke-static {v3}, Lcom/jo0sef/netscope/UI;->dp(F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 128
    iget-object v2, p0, Lcom/jo0sef/netscope/UI$Gauge;->sub:Ljava/lang/String;

    const/high16 v3, 0x42080000    # 34.0f

    invoke-static {v3}, Lcom/jo0sef/netscope/UI;->dp(F)I

    move-result v3

    int-to-float v3, v3

    add-float/2addr v1, v3

    iget-object v3, p0, Lcom/jo0sef/netscope/UI$Gauge;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v0, v1, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return-void
.end method

.method set(DLjava/lang/String;)V
    .locals 2

    .line 109
    iput-wide p1, p0, Lcom/jo0sef/netscope/UI$Gauge;->value:D

    const-wide/high16 v0, 0x4024000000000000L    # 10.0

    cmpg-double v0, p1, v0

    if-gez v0, :cond_0

    .line 110
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {p1, p2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string p2, "%.2f"

    invoke-static {v0, p2, p1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    const-wide/high16 v0, 0x4059000000000000L    # 100.0

    cmpg-double v0, p1, v0

    if-gez v0, :cond_1

    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {p1, p2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string p2, "%.1f"

    invoke-static {v0, p2, p1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_1
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {p1, p2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string p2, "%.0f"

    invoke-static {v0, p2, p1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    :goto_0
    iput-object p1, p0, Lcom/jo0sef/netscope/UI$Gauge;->main:Ljava/lang/String;

    .line 111
    invoke-static {p3}, Lcom/jo0sef/netscope/I18n;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/jo0sef/netscope/UI$Gauge;->sub:Ljava/lang/String;

    .line 112
    invoke-virtual {p0}, Lcom/jo0sef/netscope/UI$Gauge;->invalidate()V

    return-void
.end method

.method setSub(Ljava/lang/String;)V
    .locals 0

    .line 114
    invoke-static {p1}, Lcom/jo0sef/netscope/I18n;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/jo0sef/netscope/UI$Gauge;->sub:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/jo0sef/netscope/UI$Gauge;->invalidate()V

    return-void
.end method
