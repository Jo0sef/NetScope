.class Lcom/jo0sef/netscope/UI$Seg;
.super Landroid/widget/LinearLayout;
.source "UI.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jo0sef/netscope/UI;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "Seg"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jo0sef/netscope/UI$Seg$OnSel;
    }
.end annotation


# instance fields
.field cb:Lcom/jo0sef/netscope/UI$Seg$OnSel;

.field sel:I

.field tabs:[Landroid/widget/TextView;


# direct methods
.method constructor <init>(Landroid/content/Context;[Ljava/lang/String;IZLcom/jo0sef/netscope/UI$Seg$OnSel;)V
    .locals 5

    .line 73
    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 74
    iput-object p5, p0, Lcom/jo0sef/netscope/UI$Seg;->cb:Lcom/jo0sef/netscope/UI$Seg$OnSel;

    const/4 p5, 0x0

    .line 75
    invoke-virtual {p0, p5}, Lcom/jo0sef/netscope/UI$Seg;->setOrientation(I)V

    .line 76
    sget-boolean v0, Lcom/jo0sef/netscope/UI;->dark:Z

    if-eqz v0, :cond_0

    const v0, 0x22ffffff

    goto :goto_0

    :cond_0
    const/high16 v0, 0x14000000

    :goto_0
    const/high16 v1, 0x41200000    # 10.0f

    invoke-static {v0, p5, v1}, Lcom/jo0sef/netscope/UI;->round(IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/jo0sef/netscope/UI$Seg;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v0, 0x40000000    # 2.0f

    .line 77
    invoke-static {v0}, Lcom/jo0sef/netscope/UI;->dp(F)I

    move-result v1

    invoke-static {v0}, Lcom/jo0sef/netscope/UI;->dp(F)I

    move-result v2

    invoke-static {v0}, Lcom/jo0sef/netscope/UI;->dp(F)I

    move-result v3

    invoke-static {v0}, Lcom/jo0sef/netscope/UI;->dp(F)I

    move-result v0

    invoke-virtual {p0, v1, v2, v3, v0}, Lcom/jo0sef/netscope/UI$Seg;->setPadding(IIII)V

    .line 78
    array-length v0, p2

    new-array v0, v0, [Landroid/widget/TextView;

    iput-object v0, p0, Lcom/jo0sef/netscope/UI$Seg;->tabs:[Landroid/widget/TextView;

    move v0, p5

    .line 79
    :goto_1
    array-length v1, p2

    if-ge v0, v1, :cond_2

    .line 81
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    if-eqz p4, :cond_1

    .line 82
    aget-object v2, p2, v0

    invoke-static {v2}, Lcom/jo0sef/netscope/I18n;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto :goto_2

    :cond_1
    aget-object v2, p2, v0

    :goto_2
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/16 v2, 0x11

    .line 83
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setGravity(I)V

    const/high16 v2, 0x41600000    # 14.0f

    .line 84
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 85
    sget-object v2, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/high16 v2, 0x41000000    # 8.0f

    .line 86
    invoke-static {v2}, Lcom/jo0sef/netscope/UI;->dp(F)I

    move-result v3

    invoke-static {v2}, Lcom/jo0sef/netscope/UI;->dp(F)I

    move-result v2

    invoke-virtual {v1, p5, v3, p5, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 87
    new-instance v2, Lcom/jo0sef/netscope/UI$Seg$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, v0}, Lcom/jo0sef/netscope/UI$Seg$$ExternalSyntheticLambda0;-><init>(Lcom/jo0sef/netscope/UI$Seg;I)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 88
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {v2, p5, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {p0, v1, v2}, Lcom/jo0sef/netscope/UI$Seg;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 89
    iget-object v2, p0, Lcom/jo0sef/netscope/UI$Seg;->tabs:[Landroid/widget/TextView;

    aput-object v1, v2, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 91
    :cond_2
    invoke-virtual {p0, p3}, Lcom/jo0sef/netscope/UI$Seg;->select(I)V

    return-void
.end method


# virtual methods
.method synthetic lambda$new$0$com-jo0sef-netscope-UI$Seg(ILandroid/view/View;)V
    .locals 0

    .line 87
    invoke-virtual {p0, p1}, Lcom/jo0sef/netscope/UI$Seg;->select(I)V

    iget-object p2, p0, Lcom/jo0sef/netscope/UI$Seg;->cb:Lcom/jo0sef/netscope/UI$Seg$OnSel;

    if-eqz p2, :cond_0

    invoke-interface {p2, p1}, Lcom/jo0sef/netscope/UI$Seg$OnSel;->sel(I)V

    :cond_0
    return-void
.end method

.method select(I)V
    .locals 6

    .line 94
    iput p1, p0, Lcom/jo0sef/netscope/UI$Seg;->sel:I

    const/4 v0, 0x0

    move v1, v0

    .line 95
    :goto_0
    iget-object v2, p0, Lcom/jo0sef/netscope/UI$Seg;->tabs:[Landroid/widget/TextView;

    array-length v3, v2

    if-ge v1, v3, :cond_5

    .line 96
    aget-object v2, v2, v1

    const/4 v3, -0x1

    if-ne v1, p1, :cond_1

    sget-boolean v4, Lcom/jo0sef/netscope/UI;->dark:Z

    if-eqz v4, :cond_0

    move v4, v3

    goto :goto_1

    :cond_0
    const/high16 v4, -0x1000000

    goto :goto_1

    :cond_1
    invoke-static {}, Lcom/jo0sef/netscope/UI;->fg2()I

    move-result v4

    :goto_1
    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 97
    iget-object v2, p0, Lcom/jo0sef/netscope/UI$Seg;->tabs:[Landroid/widget/TextView;

    aget-object v2, v2, v1

    const/high16 v4, 0x41000000    # 8.0f

    if-ne v1, p1, :cond_3

    sget-boolean v5, Lcom/jo0sef/netscope/UI;->dark:Z

    if-eqz v5, :cond_2

    const v5, 0x44ffffff    # 2047.9999f

    goto :goto_2

    :cond_2
    const v5, 0x33ffffff

    :goto_2
    invoke-static {v5, v0, v4}, Lcom/jo0sef/netscope/UI;->round(IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v5

    goto :goto_3

    :cond_3
    const/4 v5, 0x0

    :goto_3
    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    if-ne v1, p1, :cond_4

    .line 98
    sget-boolean v2, Lcom/jo0sef/netscope/UI;->dark:Z

    if-nez v2, :cond_4

    iget-object v2, p0, Lcom/jo0sef/netscope/UI$Seg;->tabs:[Landroid/widget/TextView;

    aget-object v2, v2, v1

    const/high16 v5, 0x22000000

    invoke-static {v3, v5, v4}, Lcom/jo0sef/netscope/UI;->round(IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    :cond_4
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_5
    return-void
.end method
