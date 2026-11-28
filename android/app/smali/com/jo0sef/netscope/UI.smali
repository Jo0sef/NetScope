.class public Lcom/jo0sef/netscope/UI;
.super Ljava/lang/Object;
.source "UI.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jo0sef/netscope/UI$Gauge;,
        Lcom/jo0sef/netscope/UI$Seg;
    }
.end annotation


# static fields
.field static final ACCENTS:[I

.field static final ACCENT_NAMES:[Ljava/lang/String;

.field static accent:I = -0xf57b01

.field static dark:Z = true

.field static dens:F = 3.0f


# direct methods
.method static constructor <clinit>()V
    .locals 10

    const/16 v0, 0x9

    new-array v0, v0, [I

    .line 14
    fill-array-data v0, :array_0

    sput-object v0, Lcom/jo0sef/netscope/UI;->ACCENTS:[I

    const-string v1, "Ocean"

    const-string v2, "Violet"

    const-string v3, "Mint"

    const-string v4, "Sunset"

    const-string v5, "Rose"

    const-string v6, "Crimson"

    const-string v7, "Gold"

    const-string v8, "Cyber"

    const-string v9, "Graphite"

    .line 15
    filled-new-array/range {v1 .. v9}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/jo0sef/netscope/UI;->ACCENT_NAMES:[Ljava/lang/String;

    return-void

    :array_0
    .array-data 4
        -0xf57b01
        -0x40a50e
        -0xcf2ea8
        -0x60f6
        -0xd2ab
        -0xbac6
        -0x29f6
        -0xff1a01
        -0x71716d
    .end array-data
.end method

.method public constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static bg()I
    .locals 1

    .line 18
    sget-boolean v0, Lcom/jo0sef/netscope/UI;->dark:Z

    if-eqz v0, :cond_0

    const/high16 v0, -0x1000000

    goto :goto_0

    :cond_0
    const/4 v0, -0x1

    :goto_0
    return v0
.end method

.method static button(Landroid/content/Context;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/TextView;
    .locals 2

    .line 55
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 56
    invoke-static {p1}, Lcom/jo0sef/netscope/I18n;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 p0, 0x41800000    # 16.0f

    .line 57
    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 p1, -0x1

    .line 58
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 59
    sget-object p1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/16 p1, 0x11

    .line 60
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    .line 61
    sget p1, Lcom/jo0sef/netscope/UI;->accent:I

    const/4 v1, 0x0

    invoke-static {p1, v1, p0}, Lcom/jo0sef/netscope/UI;->round(IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 p0, 0x41400000    # 12.0f

    .line 62
    invoke-static {p0}, Lcom/jo0sef/netscope/UI;->dp(F)I

    move-result p1

    invoke-static {p0}, Lcom/jo0sef/netscope/UI;->dp(F)I

    move-result p0

    invoke-virtual {v0, p1, v1, p0, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 63
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v0
.end method

.method static card(Landroid/content/Context;)Landroid/widget/LinearLayout;
    .locals 4

    .line 32
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 p0, 0x1

    .line 33
    invoke-virtual {v0, p0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 34
    sget-boolean p0, Lcom/jo0sef/netscope/UI;->dark:Z

    if-eqz p0, :cond_0

    const v1, 0x1cffffff

    goto :goto_0

    :cond_0
    const/high16 v1, 0xd000000

    :goto_0
    if-eqz p0, :cond_1

    const p0, 0x2effffff

    goto :goto_1

    :cond_1
    const/high16 p0, 0x22000000

    :goto_1
    const/high16 v2, 0x41b00000    # 22.0f

    invoke-static {v1, p0, v2}, Lcom/jo0sef/netscope/UI;->round(IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 p0, 0x41800000    # 16.0f

    .line 35
    invoke-static {p0}, Lcom/jo0sef/netscope/UI;->dp(F)I

    move-result v1

    const/high16 v2, 0x41600000    # 14.0f

    invoke-static {v2}, Lcom/jo0sef/netscope/UI;->dp(F)I

    move-result v3

    invoke-static {p0}, Lcom/jo0sef/netscope/UI;->dp(F)I

    move-result p0

    invoke-static {v2}, Lcom/jo0sef/netscope/UI;->dp(F)I

    move-result v2

    invoke-virtual {v0, v1, v3, p0, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    return-object v0
.end method

.method static dp(F)I
    .locals 1

    .line 17
    sget v0, Lcom/jo0sef/netscope/UI;->dens:F

    mul-float/2addr p0, v0

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method static fg()I
    .locals 1

    .line 19
    sget-boolean v0, Lcom/jo0sef/netscope/UI;->dark:Z

    if-eqz v0, :cond_0

    const/4 v0, -0x1

    goto :goto_0

    :cond_0
    const/high16 v0, -0x1000000

    :goto_0
    return v0
.end method

.method static fg2()I
    .locals 1

    .line 20
    sget-boolean v0, Lcom/jo0sef/netscope/UI;->dark:Z

    if-eqz v0, :cond_0

    const v0, -0x66000001

    goto :goto_0

    :cond_0
    const/high16 v0, -0x67000000

    :goto_0
    return v0
.end method

.method static fg3()I
    .locals 1

    .line 21
    sget-boolean v0, Lcom/jo0sef/netscope/UI;->dark:Z

    if-eqz v0, :cond_0

    const v0, 0x66ffffff

    goto :goto_0

    :cond_0
    const/high16 v0, 0x66000000

    :goto_0
    return v0
.end method

.method static lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;
    .locals 1

    .line 40
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, p0, p1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    int-to-float p0, p2

    .line 41
    invoke-static {p0}, Lcom/jo0sef/netscope/UI;->dp(F)I

    move-result p0

    int-to-float p1, p3

    invoke-static {p1}, Lcom/jo0sef/netscope/UI;->dp(F)I

    move-result p1

    int-to-float p2, p4

    invoke-static {p2}, Lcom/jo0sef/netscope/UI;->dp(F)I

    move-result p2

    int-to-float p3, p5

    invoke-static {p3}, Lcom/jo0sef/netscope/UI;->dp(F)I

    move-result p3

    invoke-virtual {v0, p0, p1, p2, p3}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    return-object v0
.end method

.method static round(IIF)Landroid/graphics/drawable/GradientDrawable;
    .locals 1

    .line 24
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 25
    invoke-virtual {v0, p0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 26
    invoke-static {p2}, Lcom/jo0sef/netscope/UI;->dp(F)I

    move-result p0

    int-to-float p0, p0

    invoke-virtual {v0, p0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    if-eqz p1, :cond_0

    const/high16 p0, 0x3f800000    # 1.0f

    .line 27
    invoke-static {p0}, Lcom/jo0sef/netscope/UI;->dp(F)I

    move-result p0

    invoke-virtual {v0, p0, p1}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    :cond_0
    return-object v0
.end method

.method static text(Landroid/content/Context;Ljava/lang/String;FZI)Landroid/widget/TextView;
    .locals 1

    .line 46
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 47
    invoke-static {p1}, Lcom/jo0sef/netscope/I18n;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 48
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 49
    invoke-virtual {v0, p4}, Landroid/widget/TextView;->setTextColor(I)V

    if-eqz p3, :cond_0

    .line 50
    sget-object p0, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    :cond_0
    return-object v0
.end method
