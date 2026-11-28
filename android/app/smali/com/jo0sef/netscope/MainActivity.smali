.class public Lcom/jo0sef/netscope/MainActivity;
.super Landroid/app/Activity;
.source "MainActivity.java"


# instance fields
.field bonjour:Lcom/jo0sef/netscope/Net$Bonjour;

.field content:Landroid/widget/FrameLayout;

.field curTab:I

.field devCount:Landroid/widget/TextView;

.field devList:Landroid/widget/LinearLayout;

.field devNet:Landroid/widget/TextView;

.field final devices:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/jo0sef/netscope/Net$Dev;",
            ">;"
        }
    .end annotation
.end field

.field filter:Lcom/jo0sef/netscope/UI$Seg;

.field gauge:Lcom/jo0sef/netscope/UI$Gauge;

.field hist:Landroid/widget/TextView;

.field lastRebuild:J

.field final main:Landroid/os/Handler;

.field pages:[Landroid/view/View;

.field permDialog:Z

.field prefs:Landroid/content/SharedPreferences;

.field prog:Landroid/widget/ProgressBar;

.field root:Landroid/widget/FrameLayout;

.field sDl:Landroid/widget/TextView;

.field sJit:Landroid/widget/TextView;

.field sPing:Landroid/widget/TextView;

.field sUl:Landroid/widget/TextView;

.field scanBtn:Landroid/widget/TextView;

.field scanning:Z

.field speed:Lcom/jo0sef/netscope/Speed;

.field speedBtn:Landroid/widget/TextView;

.field final stack:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field tabBar:Landroid/widget/LinearLayout;

.field tabIcons:[Landroid/widget/ImageView;

.field tabViews:[Landroid/widget/TextView;

.field updSubV:Landroid/widget/TextView;

.field updTitleV:Landroid/widget/TextView;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 24
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 26
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/jo0sef/netscope/MainActivity;->main:Landroid/os/Handler;

    const/4 v0, 0x4

    new-array v1, v0, [Landroid/view/View;

    .line 29
    iput-object v1, p0, Lcom/jo0sef/netscope/MainActivity;->pages:[Landroid/view/View;

    new-array v1, v0, [Landroid/widget/TextView;

    .line 30
    iput-object v1, p0, Lcom/jo0sef/netscope/MainActivity;->tabViews:[Landroid/widget/TextView;

    new-array v0, v0, [Landroid/widget/ImageView;

    .line 31
    iput-object v0, p0, Lcom/jo0sef/netscope/MainActivity;->tabIcons:[Landroid/widget/ImageView;

    const/4 v0, 0x0

    .line 32
    iput v0, p0, Lcom/jo0sef/netscope/MainActivity;->curTab:I

    .line 33
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/jo0sef/netscope/MainActivity;->stack:Ljava/util/ArrayList;

    .line 37
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/jo0sef/netscope/MainActivity;->devices:Ljava/util/ArrayList;

    return-void
.end method

.method static synthetic lambda$openDevice$10(Ljava/util/List;Landroid/widget/TextView;Lcom/jo0sef/netscope/Net$Dev;)V
    .locals 6

    .line 347
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 348
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    sget-object v5, Lcom/jo0sef/netscope/Net;->PORT_NAMES:Ljava/util/Map;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v5, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    filled-new-array {v4, v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v4, "%-6d open   %s\n"

    invoke-static {v3, v4, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 349
    :cond_0
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    const-string v0, "No open ports found."

    invoke-static {v0}, Lcom/jo0sef/netscope/I18n;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_1
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 350
    iput-object p0, p2, Lcom/jo0sef/netscope/Net$Dev;->ports:Ljava/util/List;

    return-void
.end method

.method static synthetic lambda$post$24(Landroid/widget/TextView;Ljava/lang/String;)V
    .locals 0

    .line 577
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->append(Ljava/lang/CharSequence;)V

    return-void
.end method

.method static synthetic lambda$publicIp$25(Landroid/widget/TextView;Ljava/lang/String;)V
    .locals 0

    .line 599
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method static synthetic lambda$publicIp$26(Landroid/widget/TextView;)V
    .locals 2

    .line 600
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "No internet connection."

    invoke-static {v1}, Lcom/jo0sef/netscope/I18n;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method static synthetic lambda$streamPing$16(Landroid/widget/TextView;Ljava/lang/String;)V
    .locals 1

    .line 387
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\n"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->append(Ljava/lang/CharSequence;)V

    return-void
.end method

.method static synthetic lambda$streamPing$17(Landroid/widget/TextView;Ljava/lang/Exception;)V
    .locals 1

    .line 389
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\n"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->append(Ljava/lang/CharSequence;)V

    return-void
.end method


# virtual methods
.method R_ic_gear()I
    .locals 4

    .line 107
    invoke-virtual {p0}, Lcom/jo0sef/netscope/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "drawable"

    invoke-virtual {p0}, Lcom/jo0sef/netscope/MainActivity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "ic_gear"

    invoke-virtual {v0, v3, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method R_ic_speed()I
    .locals 4

    .line 105
    invoke-virtual {p0}, Lcom/jo0sef/netscope/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "drawable"

    invoke-virtual {p0}, Lcom/jo0sef/netscope/MainActivity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "ic_speed"

    invoke-virtual {v0, v3, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method R_ic_tools()I
    .locals 4

    .line 106
    invoke-virtual {p0}, Lcom/jo0sef/netscope/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "drawable"

    invoke-virtual {p0}, Lcom/jo0sef/netscope/MainActivity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "ic_tools"

    invoke-virtual {v0, v3, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method R_ic_wifi()I
    .locals 4

    .line 104
    invoke-virtual {p0}, Lcom/jo0sef/netscope/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "drawable"

    invoke-virtual {p0}, Lcom/jo0sef/netscope/MainActivity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "ic_wifi"

    invoke-virtual {v0, v3, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method build(I)V
    .locals 20

    move-object/from16 v0, p0

    .line 59
    invoke-virtual/range {p0 .. p0}, Lcom/jo0sef/netscope/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object v1

    .line 60
    invoke-static {}, Lcom/jo0sef/netscope/UI;->bg()I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/view/Window;->setStatusBarColor(I)V

    invoke-static {}, Lcom/jo0sef/netscope/UI;->bg()I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/view/Window;->setNavigationBarColor(I)V

    .line 61
    sget-boolean v2, Lcom/jo0sef/netscope/UI;->dark:Z

    const/4 v3, 0x0

    if-eqz v2, :cond_0

    move v2, v3

    goto :goto_0

    :cond_0
    const/16 v2, 0x10

    or-int/lit16 v2, v2, 0x2000

    .line 62
    :goto_0
    invoke-virtual {v1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/view/View;->setSystemUiVisibility(I)V

    .line 63
    new-instance v1, Landroid/widget/FrameLayout;

    invoke-direct {v1, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v1, v0, Lcom/jo0sef/netscope/MainActivity;->root:Landroid/widget/FrameLayout;

    .line 64
    invoke-static {}, Lcom/jo0sef/netscope/UI;->bg()I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 65
    iget-object v1, v0, Lcom/jo0sef/netscope/MainActivity;->root:Landroid/widget/FrameLayout;

    sget-boolean v2, Lcom/jo0sef/netscope/I18n;->ar:Z

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->setLayoutDirection(I)V

    .line 66
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x1

    .line 67
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 68
    new-instance v4, Landroid/widget/FrameLayout;

    invoke-direct {v4, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v4, v0, Lcom/jo0sef/netscope/MainActivity;->content:Landroid/widget/FrameLayout;

    .line 69
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x1

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v5, v6, v3, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 70
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v4, v0, Lcom/jo0sef/netscope/MainActivity;->tabBar:Landroid/widget/LinearLayout;

    .line 71
    invoke-virtual {v4, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 72
    iget-object v4, v0, Lcom/jo0sef/netscope/MainActivity;->tabBar:Landroid/widget/LinearLayout;

    sget-boolean v5, Lcom/jo0sef/netscope/UI;->dark:Z

    if-eqz v5, :cond_1

    const v5, -0xf4f4f4

    goto :goto_1

    :cond_1
    const v5, -0xb0b0a

    :goto_1
    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    const-string v4, "Tools"

    const-string v5, "Settings"

    const-string v8, "Devices"

    const-string v9, "Speed"

    .line 73
    filled-new-array {v8, v9, v4, v5}, [Ljava/lang/String;

    move-result-object v4

    .line 74
    invoke-virtual/range {p0 .. p0}, Lcom/jo0sef/netscope/MainActivity;->R_ic_wifi()I

    move-result v5

    invoke-virtual/range {p0 .. p0}, Lcom/jo0sef/netscope/MainActivity;->R_ic_speed()I

    move-result v8

    invoke-virtual/range {p0 .. p0}, Lcom/jo0sef/netscope/MainActivity;->R_ic_tools()I

    move-result v9

    invoke-virtual/range {p0 .. p0}, Lcom/jo0sef/netscope/MainActivity;->R_ic_gear()I

    move-result v10

    filled-new-array {v5, v8, v9, v10}, [I

    move-result-object v5

    move v8, v3

    :goto_2
    const/4 v9, 0x4

    const/4 v10, -0x2

    if-ge v8, v9, :cond_2

    .line 77
    new-instance v9, Landroid/widget/LinearLayout;

    invoke-direct {v9, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 78
    invoke-virtual {v9, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v11, 0x11

    .line 79
    invoke-virtual {v9, v11}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v12, 0x41000000    # 8.0f

    .line 80
    invoke-static {v12}, Lcom/jo0sef/netscope/UI;->dp(F)I

    move-result v12

    const/high16 v13, 0x40c00000    # 6.0f

    invoke-static {v13}, Lcom/jo0sef/netscope/UI;->dp(F)I

    move-result v13

    invoke-virtual {v9, v3, v12, v3, v13}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 81
    new-instance v12, Landroid/widget/ImageView;

    invoke-direct {v12, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 82
    aget v13, v5, v8

    invoke-virtual {v12, v13}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 83
    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v14, 0x41d00000    # 26.0f

    invoke-static {v14}, Lcom/jo0sef/netscope/UI;->dp(F)I

    move-result v15

    invoke-static {v14}, Lcom/jo0sef/netscope/UI;->dp(F)I

    move-result v14

    invoke-direct {v13, v15, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v9, v12, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 84
    new-instance v13, Landroid/widget/TextView;

    invoke-direct {v13, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 85
    invoke-virtual {v13, v11}, Landroid/widget/TextView;->setGravity(I)V

    .line 86
    aget-object v11, v4, v8

    invoke-static {v11}, Lcom/jo0sef/netscope/I18n;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v13, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v11, 0x41300000    # 11.0f

    .line 87
    invoke-virtual {v13, v11}, Landroid/widget/TextView;->setTextSize(F)V

    .line 88
    invoke-virtual {v13, v2}, Landroid/widget/TextView;->setSingleLine(Z)V

    const/4 v14, -0x2

    const/4 v15, -0x2

    const/16 v16, 0x0

    const/16 v17, 0x2

    const/16 v18, 0x0

    const/16 v19, 0x0

    .line 89
    invoke-static/range {v14 .. v19}, Lcom/jo0sef/netscope/UI;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v11

    invoke-virtual {v9, v13, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 90
    new-instance v11, Lcom/jo0sef/netscope/MainActivity$$ExternalSyntheticLambda14;

    invoke-direct {v11, v0, v8}, Lcom/jo0sef/netscope/MainActivity$$ExternalSyntheticLambda14;-><init>(Lcom/jo0sef/netscope/MainActivity;I)V

    invoke-virtual {v9, v11}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 91
    iget-object v11, v0, Lcom/jo0sef/netscope/MainActivity;->tabBar:Landroid/widget/LinearLayout;

    new-instance v14, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v14, v3, v10, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v11, v9, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 92
    iget-object v9, v0, Lcom/jo0sef/netscope/MainActivity;->tabViews:[Landroid/widget/TextView;

    aput-object v13, v9, v8

    iget-object v9, v0, Lcom/jo0sef/netscope/MainActivity;->tabIcons:[Landroid/widget/ImageView;

    aput-object v12, v9, v8

    add-int/lit8 v8, v8, 0x1

    goto/16 :goto_2

    .line 94
    :cond_2
    iget-object v4, v0, Lcom/jo0sef/netscope/MainActivity;->tabBar:Landroid/widget/LinearLayout;

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v6, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 95
    iget-object v4, v0, Lcom/jo0sef/netscope/MainActivity;->root:Landroid/widget/FrameLayout;

    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v5, v6, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v1, v5}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 96
    iget-object v1, v0, Lcom/jo0sef/netscope/MainActivity;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v1}, Lcom/jo0sef/netscope/MainActivity;->setContentView(Landroid/view/View;)V

    .line 97
    iget-object v1, v0, Lcom/jo0sef/netscope/MainActivity;->pages:[Landroid/view/View;

    invoke-virtual/range {p0 .. p0}, Lcom/jo0sef/netscope/MainActivity;->devicesPage()Landroid/view/View;

    move-result-object v4

    aput-object v4, v1, v3

    iget-object v1, v0, Lcom/jo0sef/netscope/MainActivity;->pages:[Landroid/view/View;

    invoke-virtual/range {p0 .. p0}, Lcom/jo0sef/netscope/MainActivity;->speedPage()Landroid/view/View;

    move-result-object v4

    aput-object v4, v1, v2

    iget-object v1, v0, Lcom/jo0sef/netscope/MainActivity;->pages:[Landroid/view/View;

    const/4 v2, 0x2

    invoke-virtual/range {p0 .. p0}, Lcom/jo0sef/netscope/MainActivity;->toolsPage()Landroid/view/View;

    move-result-object v4

    aput-object v4, v1, v2

    iget-object v1, v0, Lcom/jo0sef/netscope/MainActivity;->pages:[Landroid/view/View;

    const/4 v2, 0x3

    invoke-virtual/range {p0 .. p0}, Lcom/jo0sef/netscope/MainActivity;->settingsPage()Landroid/view/View;

    move-result-object v4

    aput-object v4, v1, v2

    .line 98
    iget-object v1, v0, Lcom/jo0sef/netscope/MainActivity;->pages:[Landroid/view/View;

    array-length v2, v1

    :goto_3
    if-ge v3, v2, :cond_3

    aget-object v4, v1, v3

    iget-object v5, v0, Lcom/jo0sef/netscope/MainActivity;->content:Landroid/widget/FrameLayout;

    new-instance v7, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v7, v6, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v4, v7}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_3

    .line 99
    :cond_3
    iget-object v1, v0, Lcom/jo0sef/netscope/MainActivity;->stack:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    .line 100
    invoke-virtual/range {p0 .. p1}, Lcom/jo0sef/netscope/MainActivity;->selectTab(I)V

    .line 101
    invoke-virtual/range {p0 .. p0}, Lcom/jo0sef/netscope/MainActivity;->requestLocationOnce()V

    return-void
.end method

.method col()Landroid/widget/LinearLayout;
    .locals 2

    .line 141
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    return-object v0
.end method

.method copy(Ljava/lang/String;)V
    .locals 2

    const-string v0, "clipboard"

    .line 152
    invoke-virtual {p0, v0}, Lcom/jo0sef/netscope/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/ClipboardManager;

    const-string v1, "netscope"

    invoke-static {v1, p1}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    return-void
.end method

.method deviceRow(Lcom/jo0sef/netscope/Net$Dev;)Landroid/view/View;
    .locals 13

    .line 289
    invoke-static {p0}, Lcom/jo0sef/netscope/UI;->card(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    const/4 v1, 0x0

    .line 290
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    .line 291
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 292
    invoke-virtual {p1}, Lcom/jo0sef/netscope/Net$Dev;->icon()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_0

    const-string v2, "\ud83d\udcf1"

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Lcom/jo0sef/netscope/Net$Dev;->icon()Ljava/lang/String;

    move-result-object v2

    :goto_0
    const/high16 v3, 0x41d00000    # 26.0f

    sget v4, Lcom/jo0sef/netscope/UI;->accent:I

    invoke-static {p0, v2, v3, v1, v4}, Lcom/jo0sef/netscope/UI;->text(Landroid/content/Context;Ljava/lang/String;FZI)Landroid/widget/TextView;

    move-result-object v2

    const/high16 v3, 0x42100000    # 36.0f

    .line 293
    invoke-static {v3}, Lcom/jo0sef/netscope/UI;->dp(F)I

    move-result v3

    const/4 v4, 0x1

    div-int/lit8 v5, v3, 0x1

    const/4 v6, -0x2

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/16 v9, 0xc

    const/4 v10, 0x0

    invoke-static/range {v5 .. v10}, Lcom/jo0sef/netscope/UI;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 294
    invoke-virtual {p0}, Lcom/jo0sef/netscope/MainActivity;->col()Landroid/widget/LinearLayout;

    move-result-object v2

    .line 295
    invoke-virtual {p1, p0}, Lcom/jo0sef/netscope/Net$Dev;->title(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    const/high16 v5, 0x41880000    # 17.0f

    invoke-static {}, Lcom/jo0sef/netscope/UI;->fg()I

    move-result v6

    invoke-static {p0, v3, v5, v4, v6}, Lcom/jo0sef/netscope/UI;->text(Landroid/content/Context;Ljava/lang/String;FZI)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 296
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Lcom/jo0sef/netscope/Net$Dev;->ipStr()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "  \u00b7  "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/jo0sef/netscope/Net$Dev;->kind()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lcom/jo0sef/netscope/I18n;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 297
    iget-object v6, p1, Lcom/jo0sef/netscope/Net$Dev;->vendor:Ljava/lang/String;

    if-eqz v6, :cond_1

    invoke-virtual {p1}, Lcom/jo0sef/netscope/Net$Dev;->randomMac()Z

    move-result v6

    if-nez v6, :cond_1

    invoke-virtual {p1, p0}, Lcom/jo0sef/netscope/Net$Dev;->title(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v6

    iget-object v7, p1, Lcom/jo0sef/netscope/Net$Dev;->vendor:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_1

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p1, Lcom/jo0sef/netscope/Net$Dev;->vendor:Ljava/lang/String;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 298
    :cond_1
    invoke-static {}, Lcom/jo0sef/netscope/UI;->fg2()I

    move-result v5

    const/high16 v6, 0x41500000    # 13.0f

    invoke-static {p0, v3, v6, v1, v5}, Lcom/jo0sef/netscope/UI;->text(Landroid/content/Context;Ljava/lang/String;FZI)Landroid/widget/TextView;

    move-result-object v3

    .line 299
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 300
    iget-object v3, p1, Lcom/jo0sef/netscope/Net$Dev;->mac:Ljava/lang/String;

    if-eqz v3, :cond_2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v5, "MAC: "

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v5, p1, Lcom/jo0sef/netscope/Net$Dev;->mac:Ljava/lang/String;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_1

    :cond_2
    const-string v3, "MAC: unavailable"

    const-string v5, "MAC: \u063a\u064a\u0631 \u0645\u062a\u0627\u062d"

    invoke-static {v3, v5}, Lcom/jo0sef/netscope/Updater;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    :goto_1
    iget-object v5, p1, Lcom/jo0sef/netscope/Net$Dev;->mac:Ljava/lang/String;

    if-eqz v5, :cond_3

    invoke-static {}, Lcom/jo0sef/netscope/UI;->fg()I

    move-result v5

    goto :goto_2

    :cond_3
    invoke-static {}, Lcom/jo0sef/netscope/UI;->fg3()I

    move-result v5

    :goto_2
    const/high16 v7, 0x41400000    # 12.0f

    invoke-static {p0, v3, v7, v1, v5}, Lcom/jo0sef/netscope/UI;->text(Landroid/content/Context;Ljava/lang/String;FZI)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 301
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x2

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v3, v1, v5, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 302
    invoke-virtual {p0}, Lcom/jo0sef/netscope/MainActivity;->col()Landroid/widget/LinearLayout;

    move-result-object v2

    const v3, 0x800005

    .line 303
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 304
    iget-wide v7, p1, Lcom/jo0sef/netscope/Net$Dev;->ping:D

    const-wide/16 v9, 0x0

    cmpl-double v3, v7, v9

    if-ltz v3, :cond_4

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-wide v7, p1, Lcom/jo0sef/netscope/Net$Dev;->ping:D

    invoke-static {v7, v8}, Ljava/lang/Math;->round(D)J

    move-result-wide v7

    invoke-virtual {v3, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v5, " ms"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_3

    :cond_4
    const-string v3, ""

    :goto_3
    invoke-static {}, Lcom/jo0sef/netscope/UI;->fg2()I

    move-result v5

    invoke-static {p0, v3, v6, v1, v5}, Lcom/jo0sef/netscope/UI;->text(Landroid/content/Context;Ljava/lang/String;FZI)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 305
    sget v3, Lcom/jo0sef/netscope/UI;->accent:I

    .line 306
    iget-boolean v5, p1, Lcom/jo0sef/netscope/Net$Dev;->me:Z

    if-eqz v5, :cond_5

    const-string v5, "YOU"

    goto :goto_4

    :cond_5
    invoke-virtual {p1}, Lcom/jo0sef/netscope/Net$Dev;->kind()Ljava/lang/String;

    move-result-object v5

    const-string v6, "Router"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_6

    const-string v5, "ROUTER"

    const/16 v3, -0x60f6

    goto :goto_4

    :cond_6
    iget-boolean v5, p1, Lcom/jo0sef/netscope/Net$Dev;->isNew:Z

    if-eqz v5, :cond_7

    const-string v5, "NEW"

    const v3, -0xcf2ea8

    goto :goto_4

    :cond_7
    const/4 v5, 0x0

    :goto_4
    if-eqz v5, :cond_8

    const/high16 v6, 0x41200000    # 10.0f

    const/4 v7, -0x1

    .line 308
    invoke-static {p0, v5, v6, v4, v7}, Lcom/jo0sef/netscope/UI;->text(Landroid/content/Context;Ljava/lang/String;FZI)Landroid/widget/TextView;

    move-result-object v4

    const/high16 v5, 0x41000000    # 8.0f

    .line 309
    invoke-static {v3, v1, v5}, Lcom/jo0sef/netscope/UI;->round(IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v4, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-static {v5}, Lcom/jo0sef/netscope/UI;->dp(F)I

    move-result v1

    const/high16 v3, 0x40000000    # 2.0f

    invoke-static {v3}, Lcom/jo0sef/netscope/UI;->dp(F)I

    move-result v6

    invoke-static {v5}, Lcom/jo0sef/netscope/UI;->dp(F)I

    move-result v5

    invoke-static {v3}, Lcom/jo0sef/netscope/UI;->dp(F)I

    move-result v3

    invoke-virtual {v4, v1, v6, v5, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    const/4 v7, -0x2

    const/4 v8, -0x2

    const/4 v9, 0x0

    const/4 v10, 0x4

    const/4 v11, 0x0

    const/4 v12, 0x0

    .line 310
    invoke-static/range {v7 .. v12}, Lcom/jo0sef/netscope/UI;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v2, v4, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 312
    :cond_8
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 313
    new-instance v1, Lcom/jo0sef/netscope/MainActivity$$ExternalSyntheticLambda11;

    invoke-direct {v1, p0, p1}, Lcom/jo0sef/netscope/MainActivity$$ExternalSyntheticLambda11;-><init>(Lcom/jo0sef/netscope/MainActivity;Lcom/jo0sef/netscope/Net$Dev;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v0
.end method

.method devicesPage()Landroid/view/View;
    .locals 18

    move-object/from16 v6, p0

    .line 188
    new-instance v7, Landroid/widget/FrameLayout;

    invoke-direct {v7, v6}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 189
    invoke-virtual/range {p0 .. p0}, Lcom/jo0sef/netscope/MainActivity;->col()Landroid/widget/LinearLayout;

    move-result-object v8

    const-string v0, "Devices"

    .line 190
    invoke-virtual {v6, v0}, Lcom/jo0sef/netscope/MainActivity;->title(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 191
    invoke-static/range {p0 .. p0}, Lcom/jo0sef/netscope/UI;->card(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 192
    sget v1, Lcom/jo0sef/netscope/UI;->accent:I

    const-string v2, "0"

    const/high16 v3, 0x42300000    # 44.0f

    const/4 v9, 0x1

    invoke-static {v6, v2, v3, v9, v1}, Lcom/jo0sef/netscope/UI;->text(Landroid/content/Context;Ljava/lang/String;FZI)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, v6, Lcom/jo0sef/netscope/MainActivity;->devCount:Landroid/widget/TextView;

    .line 193
    invoke-static {}, Lcom/jo0sef/netscope/UI;->fg2()I

    move-result v1

    const-string v2, "devices online"

    const/high16 v3, 0x41500000    # 13.0f

    const/4 v4, 0x0

    invoke-static {v6, v2, v3, v4, v1}, Lcom/jo0sef/netscope/UI;->text(Landroid/content/Context;Ljava/lang/String;FZI)Landroid/widget/TextView;

    move-result-object v1

    .line 194
    invoke-static {}, Lcom/jo0sef/netscope/UI;->fg()I

    move-result v2

    const-string v3, ""

    const/high16 v10, 0x41600000    # 14.0f

    invoke-static {v6, v3, v10, v4, v2}, Lcom/jo0sef/netscope/UI;->text(Landroid/content/Context;Ljava/lang/String;FZI)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, v6, Lcom/jo0sef/netscope/MainActivity;->devNet:Landroid/widget/TextView;

    .line 195
    new-instance v2, Lcom/jo0sef/netscope/MainActivity$$ExternalSyntheticLambda2;

    invoke-direct {v2, v6}, Lcom/jo0sef/netscope/MainActivity$$ExternalSyntheticLambda2;-><init>(Lcom/jo0sef/netscope/MainActivity;)V

    const-string v3, "Scan network"

    invoke-static {v6, v3, v2}, Lcom/jo0sef/netscope/UI;->button(Landroid/content/Context;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, v6, Lcom/jo0sef/netscope/MainActivity;->scanBtn:Landroid/widget/TextView;

    .line 196
    new-instance v2, Landroid/widget/ProgressBar;

    const/4 v3, 0x0

    const v5, 0x1010078

    invoke-direct {v2, v6, v3, v5}, Landroid/widget/ProgressBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    iput-object v2, v6, Lcom/jo0sef/netscope/MainActivity;->prog:Landroid/widget/ProgressBar;

    const/16 v3, 0x64

    .line 197
    invoke-virtual {v2, v3}, Landroid/widget/ProgressBar;->setMax(I)V

    iget-object v2, v6, Lcom/jo0sef/netscope/MainActivity;->prog:Landroid/widget/ProgressBar;

    const/4 v3, 0x4

    invoke-virtual {v2, v3}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 198
    iget-object v2, v6, Lcom/jo0sef/netscope/MainActivity;->prog:Landroid/widget/ProgressBar;

    invoke-virtual {v2}, Landroid/widget/ProgressBar;->getProgressDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v2

    sget v3, Lcom/jo0sef/netscope/UI;->accent:I

    sget-object v5, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v2, v3, v5}, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    .line 199
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v3, 0x50

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 200
    iget-object v3, v6, Lcom/jo0sef/netscope/MainActivity;->devCount:Landroid/widget/TextView;

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/4 v11, -0x2

    const/4 v12, -0x2

    const/16 v13, 0x8

    const/4 v14, 0x0

    const/16 v15, 0x8

    const/16 v16, 0x8

    invoke-static/range {v11 .. v16}, Lcom/jo0sef/netscope/UI;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v2, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 201
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-object v1, v6, Lcom/jo0sef/netscope/MainActivity;->devNet:Landroid/widget/TextView;

    const/4 v11, -0x1

    const/4 v13, 0x0

    const/4 v14, 0x2

    const/4 v15, 0x0

    const/16 v16, 0x0

    invoke-static/range {v11 .. v16}, Lcom/jo0sef/netscope/UI;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 202
    iget-object v1, v6, Lcom/jo0sef/netscope/MainActivity;->scanBtn:Landroid/widget/TextView;

    const/high16 v2, 0x42400000    # 48.0f

    invoke-static {v2}, Lcom/jo0sef/netscope/UI;->dp(F)I

    move-result v3

    sget v4, Lcom/jo0sef/netscope/UI;->dens:F

    float-to-int v4, v4

    div-int/2addr v3, v4

    if-lez v3, :cond_0

    invoke-static {v2}, Lcom/jo0sef/netscope/UI;->dp(F)I

    move-result v2

    goto :goto_0

    :cond_0
    const/16 v2, 0x8c

    :goto_0
    move v12, v2

    const/4 v13, 0x0

    const/16 v14, 0xc

    const/4 v15, 0x0

    const/16 v16, 0x0

    invoke-static/range {v11 .. v16}, Lcom/jo0sef/netscope/UI;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 203
    iget-object v1, v6, Lcom/jo0sef/netscope/MainActivity;->prog:Landroid/widget/ProgressBar;

    const/4 v11, -0x1

    const/high16 v2, 0x40c00000    # 6.0f

    invoke-static {v2}, Lcom/jo0sef/netscope/UI;->dp(F)I

    move-result v12

    const/16 v14, 0x8

    invoke-static/range {v11 .. v16}, Lcom/jo0sef/netscope/UI;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 204
    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 205
    new-instance v11, Lcom/jo0sef/netscope/UI$Seg;

    const-string v0, "New"

    const-string v1, "Slow"

    const-string v2, "All"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    const/4 v4, 0x1

    new-instance v5, Lcom/jo0sef/netscope/MainActivity$$ExternalSyntheticLambda3;

    invoke-direct {v5, v6}, Lcom/jo0sef/netscope/MainActivity$$ExternalSyntheticLambda3;-><init>(Lcom/jo0sef/netscope/MainActivity;)V

    move-object v0, v11

    move-object/from16 v1, p0

    invoke-direct/range {v0 .. v5}, Lcom/jo0sef/netscope/UI$Seg;-><init>(Landroid/content/Context;[Ljava/lang/String;IZLcom/jo0sef/netscope/UI$Seg$OnSel;)V

    iput-object v11, v6, Lcom/jo0sef/netscope/MainActivity;->filter:Lcom/jo0sef/netscope/UI$Seg;

    const/4 v12, -0x1

    const/4 v13, -0x2

    const/4 v14, 0x0

    const/16 v15, 0xc

    const/16 v17, 0x6

    .line 206
    invoke-static/range {v12 .. v17}, Lcom/jo0sef/netscope/UI;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v8, v11, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 207
    invoke-virtual/range {p0 .. p0}, Lcom/jo0sef/netscope/MainActivity;->col()Landroid/widget/LinearLayout;

    move-result-object v0

    iput-object v0, v6, Lcom/jo0sef/netscope/MainActivity;->devList:Landroid/widget/LinearLayout;

    .line 208
    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 209
    invoke-virtual {v6, v8}, Lcom/jo0sef/netscope/MainActivity;->scroll(Landroid/widget/LinearLayout;)Landroid/widget/ScrollView;

    move-result-object v0

    .line 210
    invoke-virtual {v7, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    const/high16 v0, 0x41b00000    # 22.0f

    .line 212
    sget v1, Lcom/jo0sef/netscope/UI;->accent:I

    const-string v2, "\u21ea"

    invoke-static {v6, v2, v0, v9, v1}, Lcom/jo0sef/netscope/UI;->text(Landroid/content/Context;Ljava/lang/String;FZI)Landroid/widget/TextView;

    move-result-object v0

    .line 213
    invoke-static {v10}, Lcom/jo0sef/netscope/UI;->dp(F)I

    move-result v1

    const/high16 v2, 0x41200000    # 10.0f

    invoke-static {v2}, Lcom/jo0sef/netscope/UI;->dp(F)I

    move-result v3

    invoke-static {v10}, Lcom/jo0sef/netscope/UI;->dp(F)I

    move-result v4

    invoke-static {v2}, Lcom/jo0sef/netscope/UI;->dp(F)I

    move-result v5

    invoke-virtual {v0, v1, v3, v4, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 214
    new-instance v1, Lcom/jo0sef/netscope/MainActivity$$ExternalSyntheticLambda4;

    invoke-direct {v1, v6}, Lcom/jo0sef/netscope/MainActivity$$ExternalSyntheticLambda4;-><init>(Lcom/jo0sef/netscope/MainActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 215
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const v3, 0x800035

    const/4 v4, -0x2

    invoke-direct {v1, v4, v4, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 216
    invoke-static {v2}, Lcom/jo0sef/netscope/UI;->dp(F)I

    move-result v2

    iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    const/high16 v2, 0x41000000    # 8.0f

    invoke-static {v2}, Lcom/jo0sef/netscope/UI;->dp(F)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout$LayoutParams;->setMarginEnd(I)V

    .line 217
    invoke-virtual {v7, v0, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 218
    invoke-virtual/range {p0 .. p0}, Lcom/jo0sef/netscope/MainActivity;->updateNet()V

    return-object v7
.end method

.method hasLoc()Z
    .locals 1

    const-string v0, "android.permission.ACCESS_FINE_LOCATION"

    .line 155
    invoke-virtual {p0, v0}, Lcom/jo0sef/netscope/MainActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method synthetic lambda$build$0$com-jo0sef-netscope-MainActivity(ILandroid/view/View;)V
    .locals 0

    .line 90
    invoke-virtual {p0, p1}, Lcom/jo0sef/netscope/MainActivity;->selectTab(I)V

    return-void
.end method

.method synthetic lambda$deviceRow$7$com-jo0sef-netscope-MainActivity(Lcom/jo0sef/netscope/Net$Dev;Landroid/view/View;)V
    .locals 0

    .line 313
    invoke-virtual {p0, p1}, Lcom/jo0sef/netscope/MainActivity;->openDevice(Lcom/jo0sef/netscope/Net$Dev;)V

    return-void
.end method

.method synthetic lambda$devicesPage$4$com-jo0sef-netscope-MainActivity(Landroid/view/View;)V
    .locals 0

    .line 195
    invoke-virtual {p0}, Lcom/jo0sef/netscope/MainActivity;->startScan()V

    return-void
.end method

.method synthetic lambda$devicesPage$5$com-jo0sef-netscope-MainActivity(I)V
    .locals 0

    .line 205
    invoke-virtual {p0}, Lcom/jo0sef/netscope/MainActivity;->rebuildList()V

    return-void
.end method

.method synthetic lambda$devicesPage$6$com-jo0sef-netscope-MainActivity(Landroid/view/View;)V
    .locals 0

    .line 214
    invoke-virtual {p0}, Lcom/jo0sef/netscope/MainActivity;->shareDevices()V

    return-void
.end method

.method synthetic lambda$openDevice$11$com-jo0sef-netscope-MainActivity(Lcom/jo0sef/netscope/Net$Dev;Landroid/widget/TextView;)V
    .locals 4

    .line 345
    iget-wide v0, p1, Lcom/jo0sef/netscope/Net$Dev;->ip:J

    sget-object v2, Lcom/jo0sef/netscope/Net;->PORT_NAMES:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v2

    const/16 v3, 0x5dc

    invoke-static {v0, v1, v2, v3}, Lcom/jo0sef/netscope/Net;->portScan(JLjava/util/Collection;I)Ljava/util/List;

    move-result-object v0

    .line 346
    iget-object v1, p0, Lcom/jo0sef/netscope/MainActivity;->main:Landroid/os/Handler;

    new-instance v2, Lcom/jo0sef/netscope/MainActivity$$ExternalSyntheticLambda31;

    invoke-direct {v2, v0, p2, p1}, Lcom/jo0sef/netscope/MainActivity$$ExternalSyntheticLambda31;-><init>(Ljava/util/List;Landroid/widget/TextView;Lcom/jo0sef/netscope/Net$Dev;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method synthetic lambda$openDevice$12$com-jo0sef-netscope-MainActivity(Landroid/widget/TextView;Lcom/jo0sef/netscope/Net$Dev;Landroid/view/View;)V
    .locals 1

    .line 343
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Scanning common ports\u2026"

    invoke-static {v0}, Lcom/jo0sef/netscope/I18n;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\n"

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 344
    new-instance p3, Ljava/lang/Thread;

    new-instance v0, Lcom/jo0sef/netscope/MainActivity$$ExternalSyntheticLambda12;

    invoke-direct {v0, p0, p2, p1}, Lcom/jo0sef/netscope/MainActivity$$ExternalSyntheticLambda12;-><init>(Lcom/jo0sef/netscope/MainActivity;Lcom/jo0sef/netscope/Net$Dev;Landroid/widget/TextView;)V

    invoke-direct {p3, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 352
    invoke-virtual {p3}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method synthetic lambda$openDevice$13$com-jo0sef-netscope-MainActivity(Lcom/jo0sef/netscope/Net$Dev;Landroid/view/View;)V
    .locals 0

    .line 354
    invoke-virtual {p0, p1}, Lcom/jo0sef/netscope/MainActivity;->rename(Lcom/jo0sef/netscope/Net$Dev;)V

    return-void
.end method

.method synthetic lambda$openDevice$14$com-jo0sef-netscope-MainActivity(Lcom/jo0sef/netscope/Net$Dev;Landroid/view/View;)V
    .locals 0

    .line 355
    invoke-virtual {p1}, Lcom/jo0sef/netscope/Net$Dev;->ipStr()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/jo0sef/netscope/MainActivity;->copy(Ljava/lang/String;)V

    const-string p1, "IP copied."

    invoke-virtual {p0, p1}, Lcom/jo0sef/netscope/MainActivity;->toast(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$openDevice$8$com-jo0sef-netscope-MainActivity(Landroid/view/View;)V
    .locals 0

    .line 321
    invoke-virtual {p0}, Lcom/jo0sef/netscope/MainActivity;->popPage()V

    return-void
.end method

.method synthetic lambda$openDevice$9$com-jo0sef-netscope-MainActivity(Landroid/widget/TextView;Lcom/jo0sef/netscope/Net$Dev;Landroid/view/View;)V
    .locals 1

    .line 341
    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "PING "

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Lcom/jo0sef/netscope/Net$Dev;->ipStr()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\n"

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {p2}, Lcom/jo0sef/netscope/Net$Dev;->ipStr()Ljava/lang/String;

    move-result-object p2

    const/16 p3, 0x8

    invoke-virtual {p0, p2, p3, p1}, Lcom/jo0sef/netscope/MainActivity;->streamPing(Ljava/lang/String;ILandroid/widget/TextView;)V

    return-void
.end method

.method synthetic lambda$publicIp$27$com-jo0sef-netscope-MainActivity(Landroid/widget/TextView;)V
    .locals 5

    .line 589
    :try_start_0
    new-instance v0, Ljava/net/URL;

    const-string v1, "https://www.cloudflare.com/cdn-cgi/trace"

    invoke-direct {v0, v1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v0

    check-cast v0, Ljava/net/HttpURLConnection;

    const/16 v1, 0x1388

    .line 590
    invoke-virtual {v0, v1}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    invoke-virtual {v0, v1}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 591
    new-instance v1, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/InputStreamReader;

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    invoke-direct {v2, v0}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v1, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 592
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 593
    :cond_0
    :goto_0
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_3

    const-string v3, "ip="

    .line 594
    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string v4, "\n"

    if-eqz v3, :cond_1

    :try_start_1
    const-string v3, "Public IP : "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v3, 0x3

    invoke-virtual {v2, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_1
    const-string v3, "loc="

    .line 595
    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2

    const-string v3, "Country   : "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v3, 0x4

    invoke-virtual {v2, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_2
    const-string v3, "colo="

    .line 596
    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    const-string v3, "Edge      : "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v3, 0x5

    invoke-virtual {v2, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 598
    :cond_3
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 599
    iget-object v1, p0, Lcom/jo0sef/netscope/MainActivity;->main:Landroid/os/Handler;

    new-instance v2, Lcom/jo0sef/netscope/MainActivity$$ExternalSyntheticLambda29;

    invoke-direct {v2, p1, v0}, Lcom/jo0sef/netscope/MainActivity$$ExternalSyntheticLambda29;-><init>(Landroid/widget/TextView;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_1

    .line 600
    :catch_0
    iget-object v0, p0, Lcom/jo0sef/netscope/MainActivity;->main:Landroid/os/Handler;

    new-instance v1, Lcom/jo0sef/netscope/MainActivity$$ExternalSyntheticLambda30;

    invoke-direct {v1, p1}, Lcom/jo0sef/netscope/MainActivity$$ExternalSyntheticLambda30;-><init>(Landroid/widget/TextView;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :goto_1
    return-void
.end method

.method synthetic lambda$rename$15$com-jo0sef-netscope-MainActivity(Landroid/widget/EditText;Lcom/jo0sef/netscope/Net$Dev;Landroid/content/DialogInterface;I)V
    .locals 1

    .line 373
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 374
    iget-object p3, p0, Lcom/jo0sef/netscope/MainActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p3

    .line 375
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p4

    const-string v0, "nick_"

    if-lez p4, :cond_0

    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Lcom/jo0sef/netscope/Net$Dev;->ipStr()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p3, p2, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    goto :goto_0

    :cond_0
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Lcom/jo0sef/netscope/Net$Dev;->ipStr()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p3, p1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 376
    :goto_0
    invoke-interface {p3}, Landroid/content/SharedPreferences$Editor;->apply()V

    invoke-virtual {p0}, Lcom/jo0sef/netscope/MainActivity;->rebuildList()V

    return-void
.end method

.method synthetic lambda$requestLocationOnce$1$com-jo0sef-netscope-MainActivity(Landroid/content/DialogInterface;I)V
    .locals 2

    .line 0
    const-string p1, "package:"

    const/4 p2, 0x0

    .line 165
    iput-boolean p2, p0, Lcom/jo0sef/netscope/MainActivity;->permDialog:Z

    :try_start_0
    new-instance p2, Landroid/content/Intent;

    const-string v0, "android.settings.APPLICATION_DETAILS_SETTINGS"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/jo0sef/netscope/MainActivity;->getPackageName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-direct {p2, v0, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {p0, p2}, Lcom/jo0sef/netscope/MainActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method synthetic lambda$requestLocationOnce$2$com-jo0sef-netscope-MainActivity(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 0
    const/4 p1, 0x0

    .line 166
    iput-boolean p1, p0, Lcom/jo0sef/netscope/MainActivity;->permDialog:Z

    return-void
.end method

.method synthetic lambda$requestLocationOnce$3$com-jo0sef-netscope-MainActivity(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 0
    const/4 p1, 0x0

    .line 168
    iput-boolean p1, p0, Lcom/jo0sef/netscope/MainActivity;->permDialog:Z

    iget-object p1, p0, Lcom/jo0sef/netscope/MainActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p2, "askedLoc"

    const/4 v0, 0x1

    invoke-interface {p1, p2, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    const-string p1, "android.permission.ACCESS_FINE_LOCATION"

    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1, v0}, Lcom/jo0sef/netscope/MainActivity;->requestPermissions([Ljava/lang/String;I)V

    return-void
.end method

.method synthetic lambda$settingsPage$28$com-jo0sef-netscope-MainActivity(I)V
    .locals 2

    .line 618
    iget-object v0, p0, Lcom/jo0sef/netscope/MainActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "appearance"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    invoke-virtual {p0}, Lcom/jo0sef/netscope/MainActivity;->recreate()V

    return-void
.end method

.method synthetic lambda$settingsPage$29$com-jo0sef-netscope-MainActivity(ILandroid/view/View;)V
    .locals 1

    .line 629
    iget-object p2, p0, Lcom/jo0sef/netscope/MainActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    const-string v0, "accent"

    invoke-interface {p2, v0, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    invoke-virtual {p0}, Lcom/jo0sef/netscope/MainActivity;->recreate()V

    return-void
.end method

.method synthetic lambda$settingsPage$30$com-jo0sef-netscope-MainActivity(I)V
    .locals 2

    .line 635
    iget-object v0, p0, Lcom/jo0sef/netscope/MainActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const/4 v1, 0x1

    if-ne p1, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    const-string p1, "arabic"

    invoke-interface {v0, p1, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "tab"

    const/4 v1, 0x3

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    invoke-virtual {p0}, Lcom/jo0sef/netscope/MainActivity;->recreate()V

    return-void
.end method

.method synthetic lambda$settingsPage$31$com-jo0sef-netscope-MainActivity(Landroid/view/View;)V
    .locals 1

    .line 648
    iget-object p1, p0, Lcom/jo0sef/netscope/MainActivity;->prefs:Landroid/content/SharedPreferences;

    new-instance v0, Lcom/jo0sef/netscope/MainActivity$$ExternalSyntheticLambda13;

    invoke-direct {v0, p0}, Lcom/jo0sef/netscope/MainActivity$$ExternalSyntheticLambda13;-><init>(Lcom/jo0sef/netscope/MainActivity;)V

    invoke-static {p0, p1, v0}, Lcom/jo0sef/netscope/Updater;->manual(Landroid/app/Activity;Landroid/content/SharedPreferences;Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$settingsPage$32$com-jo0sef-netscope-MainActivity(ZLandroid/view/View;)V
    .locals 1

    .line 651
    iget-object p2, p0, Lcom/jo0sef/netscope/MainActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    xor-int/lit8 p1, p1, 0x1

    const-string v0, "autoupdate"

    invoke-interface {p2, v0, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p2, "tab"

    const/4 v0, 0x3

    invoke-interface {p1, p2, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    invoke-virtual {p0}, Lcom/jo0sef/netscope/MainActivity;->recreate()V

    return-void
.end method

.method synthetic lambda$settingsPage$33$com-jo0sef-netscope-MainActivity(ILandroid/view/View;)V
    .locals 2

    .line 0
    const/4 p2, 0x2

    if-ne p1, p2, :cond_0

    const-string p1, "jo0seff"

    .line 663
    invoke-virtual {p0, p1}, Lcom/jo0sef/netscope/MainActivity;->copy(Ljava/lang/String;)V

    new-instance p2, Landroid/app/AlertDialog$Builder;

    invoke-direct {p2, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v0, "Copied"

    invoke-static {v0}, Lcom/jo0sef/netscope/I18n;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "WhatsApp username: "

    invoke-static {v1}, Lcom/jo0sef/netscope/I18n;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string p2, "OK"

    invoke-static {p2}, Lcom/jo0sef/netscope/I18n;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void

    :cond_0
    if-nez p1, :cond_1

    const-string p1, "https://www.facebook.com/share/1BSuPxYGiZ/?mibextid=wwXIfr"

    goto :goto_0

    :cond_1
    const-string p1, "https://www.instagram.com/jo0seff?dmpr=enE5d2hzdndibGth&utm_source=qr"

    .line 665
    :goto_0
    :try_start_0
    new-instance p2, Landroid/content/Intent;

    const-string v0, "android.intent.action.VIEW"

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-direct {p2, v0, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {p0, p2}, Lcom/jo0sef/netscope/MainActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method synthetic lambda$settingsPage$34$com-jo0sef-netscope-MainActivity(Landroid/view/View;)V
    .locals 3

    .line 674
    iget-object p1, p0, Lcom/jo0sef/netscope/MainActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 675
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/jo0sef/netscope/MainActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    const-string v2, "nick_"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1

    const-string v2, "knownIPs"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    const-string v2, "speedHistory"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    :cond_1
    invoke-interface {p1, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    goto :goto_0

    .line 676
    :cond_2
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    invoke-virtual {p0}, Lcom/jo0sef/netscope/MainActivity;->showHistory()V

    const-string p1, "Cleared"

    invoke-virtual {p0, p1}, Lcom/jo0sef/netscope/MainActivity;->toast(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$speedPage$19$com-jo0sef-netscope-MainActivity(Landroid/view/View;)V
    .locals 0

    .line 402
    invoke-virtual {p0}, Lcom/jo0sef/netscope/MainActivity;->startSpeed()V

    return-void
.end method

.method synthetic lambda$speedPage$20$com-jo0sef-netscope-MainActivity(Landroid/view/View;)V
    .locals 0

    .line 416
    invoke-virtual {p0}, Lcom/jo0sef/netscope/MainActivity;->shareResult()V

    return-void
.end method

.method synthetic lambda$streamPing$18$com-jo0sef-netscope-MainActivity(ILjava/lang/String;Landroid/widget/TextView;)V
    .locals 4

    .line 384
    :try_start_0
    new-instance v0, Ljava/lang/ProcessBuilder;

    const/4 v1, 0x6

    new-array v1, v1, [Ljava/lang/String;

    const-string v2, "ping"

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const-string v2, "-c"

    const/4 v3, 0x1

    aput-object v2, v1, v3

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    const/4 v2, 0x2

    aput-object p1, v1, v2

    const-string p1, "-W"

    const/4 v2, 0x3

    aput-object p1, v1, v2

    const-string p1, "2"

    const/4 v2, 0x4

    aput-object p1, v1, v2

    const/4 p1, 0x5

    aput-object p2, v1, p1

    invoke-direct {v0, v1}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Ljava/lang/ProcessBuilder;->redirectErrorStream(Z)Ljava/lang/ProcessBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object p1

    .line 385
    new-instance p2, Ljava/io/BufferedReader;

    new-instance v0, Ljava/io/InputStreamReader;

    invoke-virtual {p1}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {p2, v0}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 387
    :goto_0
    invoke-virtual {p2}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/jo0sef/netscope/MainActivity;->main:Landroid/os/Handler;

    new-instance v2, Lcom/jo0sef/netscope/MainActivity$$ExternalSyntheticLambda34;

    invoke-direct {v2, p3, v0}, Lcom/jo0sef/netscope/MainActivity$$ExternalSyntheticLambda34;-><init>(Landroid/widget/TextView;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_0

    .line 388
    :cond_0
    invoke-virtual {p1}, Ljava/lang/Process;->waitFor()I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    .line 389
    iget-object p2, p0, Lcom/jo0sef/netscope/MainActivity;->main:Landroid/os/Handler;

    new-instance v0, Lcom/jo0sef/netscope/MainActivity$$ExternalSyntheticLambda35;

    invoke-direct {v0, p3, p1}, Lcom/jo0sef/netscope/MainActivity$$ExternalSyntheticLambda35;-><init>(Landroid/widget/TextView;Ljava/lang/Exception;)V

    invoke-virtual {p2, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :goto_1
    return-void
.end method

.method synthetic lambda$tool$23$com-jo0sef-netscope-MainActivity(ILjava/lang/String;Landroid/widget/TextView;)V
    .locals 20

    .line 0
    move-object/from16 v1, p0

    move/from16 v0, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    const-string v4, "PING "

    const/4 v5, 0x6

    const-string v6, ")\n"

    const-string v7, "Could not resolve host."

    const-string v8, " ("

    const-string v9, "\n"

    if-nez v0, :cond_0

    .line 537
    :try_start_0
    invoke-static/range {p2 .. p2}, Ljava/net/InetAddress;->getByName(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v0

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v10, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v3, v2}, Lcom/jo0sef/netscope/MainActivity;->post(Landroid/widget/TextView;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0, v5, v3}, Lcom/jo0sef/netscope/MainActivity;->streamPingSync(Ljava/lang/String;ILandroid/widget/TextView;)V

    return-void

    :catch_0
    move-exception v0

    goto/16 :goto_a

    :cond_0
    const/4 v4, 0x2

    const/4 v10, 0x0

    const/4 v11, 0x1

    if-ne v0, v11, :cond_3

    .line 539
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v5

    .line 540
    invoke-static/range {p2 .. p2}, Ljava/net/InetAddress;->getAllByName(Ljava/lang/String;)[Ljava/net/InetAddress;

    move-result-object v0

    .line 541
    sget-object v8, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v12, "DNS lookup %s  (%.0f ms)\n"

    new-array v4, v4, [Ljava/lang/Object;

    aput-object v2, v4, v10

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v13

    sub-long/2addr v13, v5

    long-to-double v5, v13

    const-wide v13, 0x412e848000000000L    # 1000000.0

    div-double/2addr v5, v13

    invoke-static {v5, v6}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    aput-object v2, v4, v11

    invoke-static {v8, v12, v4}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v3, v2}, Lcom/jo0sef/netscope/MainActivity;->post(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 542
    array-length v2, v0

    :goto_0
    if-ge v10, v2, :cond_2

    aget-object v4, v0, v10

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "  "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    instance-of v6, v4, Ljava/net/Inet4Address;

    if-eqz v6, :cond_1

    const-string v6, "A     "

    goto :goto_1

    :cond_1
    const-string v6, "AAAA  "

    :goto_1
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v3, v4}, Lcom/jo0sef/netscope/MainActivity;->post(Landroid/widget/TextView;Ljava/lang/String;)V

    add-int/lit8 v10, v10, 0x1

    goto :goto_0

    :cond_2
    return-void

    .line 546
    :cond_3
    invoke-static/range {p2 .. p2}, Ljava/net/InetAddress;->getAllByName(Ljava/lang/String;)[Ljava/net/InetAddress;

    move-result-object v12

    array-length v13, v12

    move v14, v10

    :goto_2
    if-ge v14, v13, :cond_5

    aget-object v15, v12, v14

    instance-of v5, v15, Ljava/net/Inet4Address;

    if-eqz v5, :cond_4

    goto :goto_3

    :cond_4
    add-int/lit8 v14, v14, 0x1

    const/4 v5, 0x6

    goto :goto_2

    :cond_5
    const/4 v15, 0x0

    :goto_3
    if-nez v15, :cond_6

    .line 547
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v7}, Lcom/jo0sef/netscope/I18n;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v3, v0}, Lcom/jo0sef/netscope/MainActivity;->post(Landroid/widget/TextView;Ljava/lang/String;)V

    return-void

    .line 548
    :cond_6
    invoke-virtual {v15}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/jo0sef/netscope/Net;->ipLong(Ljava/lang/String;)J

    move-result-wide v12

    if-ne v0, v4, :cond_8

    .line 550
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Scanning common ports\u2026"

    invoke-static {v5}, Lcom/jo0sef/netscope/I18n;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v3, v0}, Lcom/jo0sef/netscope/MainActivity;->post(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 551
    sget-object v0, Lcom/jo0sef/netscope/Net;->PORT_NAMES:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    const/16 v5, 0x7d0

    invoke-static {v12, v13, v0, v5}, Lcom/jo0sef/netscope/Net;->portScan(JLjava/util/Collection;I)Ljava/util/List;

    move-result-object v0

    .line 552
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v3, v2}, Lcom/jo0sef/netscope/MainActivity;->post(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 553
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_4
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_7

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    sget-object v6, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v8, "%-6d open   %s\n"

    new-array v12, v4, [Ljava/lang/Object;

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    aput-object v13, v12, v10

    sget-object v13, Lcom/jo0sef/netscope/Net;->PORT_NAMES:Ljava/util/Map;

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v13, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    aput-object v5, v12, v11

    invoke-static {v6, v8, v12}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v3, v5}, Lcom/jo0sef/netscope/MainActivity;->post(Landroid/widget/TextView;Ljava/lang/String;)V

    goto :goto_4

    .line 554
    :cond_7
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_11

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "No open ports found."

    invoke-static {v2}, Lcom/jo0sef/netscope/I18n;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v3, v0}, Lcom/jo0sef/netscope/MainActivity;->post(Landroid/widget/TextView;Ljava/lang/String;)V

    goto/16 :goto_b

    .line 556
    :cond_8
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Traceroute to "

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "), max 20 hops\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v3, v0}, Lcom/jo0sef/netscope/MainActivity;->post(Landroid/widget/TextView;Ljava/lang/String;)V

    move v0, v11

    :goto_5
    const/16 v2, 0x14

    if-gt v0, v2, :cond_10

    .line 558
    new-instance v2, Ljava/lang/ProcessBuilder;

    const/16 v5, 0x8

    new-array v5, v5, [Ljava/lang/String;

    const-string v6, "ping"

    aput-object v6, v5, v10

    const-string v6, "-c"

    aput-object v6, v5, v11

    const-string v6, "1"

    aput-object v6, v5, v4

    const-string v6, "-t"

    const/4 v8, 0x3

    aput-object v6, v5, v8

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    const/4 v12, 0x4

    aput-object v6, v5, v12

    const-string v6, "-W"

    const/4 v12, 0x5

    aput-object v6, v5, v12

    const-string v6, "2"

    const/4 v12, 0x6

    aput-object v6, v5, v12

    invoke-virtual {v15}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v6

    const/4 v13, 0x7

    aput-object v6, v5, v13

    invoke-direct {v2, v5}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    invoke-virtual {v2, v11}, Ljava/lang/ProcessBuilder;->redirectErrorStream(Z)Ljava/lang/ProcessBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object v2

    .line 559
    new-instance v5, Ljava/io/BufferedReader;

    new-instance v6, Ljava/io/InputStreamReader;

    invoke-virtual {v2}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v13

    invoke-direct {v6, v13}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v5, v6}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    const-wide/high16 v13, -0x4010000000000000L    # -1.0

    move/from16 v16, v10

    const/4 v6, 0x0

    .line 561
    :goto_6
    invoke-virtual {v5}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v12

    if-eqz v12, :cond_c

    const-string v17, "(?:[Ff]rom|bytes from)\\s+([0-9.]+)"

    .line 562
    invoke-static/range {v17 .. v17}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v4

    invoke-virtual {v4, v12}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v4

    .line 563
    invoke-virtual {v4}, Ljava/util/regex/Matcher;->find()Z

    move-result v17

    if-eqz v17, :cond_9

    invoke-virtual {v4, v11}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v6

    :cond_9
    const-string v4, "bytes from"

    .line 564
    invoke-virtual {v12, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_a

    move/from16 v16, v11

    :cond_a
    const-string v4, "time="

    .line 565
    invoke-virtual {v12, v4}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v4
    :try_end_0
    .catch Ljava/net/UnknownHostException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-ltz v4, :cond_b

    add-int/lit8 v4, v4, 0x5

    :try_start_1
    invoke-virtual {v12, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    const-string v12, " "

    invoke-virtual {v4, v12}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    aget-object v4, v4, v10

    invoke-static {v4}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v12
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/net/UnknownHostException; {:try_start_1 .. :try_end_1} :catch_2

    move-wide v13, v12

    :catch_1
    :cond_b
    const/4 v4, 0x2

    goto :goto_6

    .line 567
    :cond_c
    :try_start_2
    invoke-virtual {v2}, Ljava/lang/Process;->waitFor()I

    if-eqz v6, :cond_e

    .line 568
    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v4, "%2d  %-16s %s\n"

    new-array v5, v8, [Ljava/lang/Object;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    aput-object v8, v5, v10

    aput-object v6, v5, v11

    const-wide/16 v18, 0x0

    cmpl-double v6, v13, v18

    if-ltz v6, :cond_d

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v13, v14}, Ljava/lang/Math;->round(D)J

    move-result-wide v12

    invoke-virtual {v6, v12, v13}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v8, " ms"

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    goto :goto_7

    :cond_d
    const-string v6, ""

    :goto_7
    const/4 v8, 0x2

    aput-object v6, v5, v8

    invoke-static {v2, v4, v5}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    goto :goto_8

    :cond_e
    const/4 v8, 0x2

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v4, "%2d  *\n"

    new-array v5, v11, [Ljava/lang/Object;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v5, v10

    invoke-static {v2, v4, v5}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    :goto_8
    invoke-virtual {v1, v3, v2}, Lcom/jo0sef/netscope/MainActivity;->post(Landroid/widget/TextView;Ljava/lang/String;)V

    if-eqz v16, :cond_f

    goto :goto_9

    :cond_f
    add-int/lit8 v0, v0, 0x1

    move v4, v8

    goto/16 :goto_5

    :cond_10
    :goto_9
    const-string v0, "\nDone.\n"

    .line 571
    invoke-virtual {v1, v3, v0}, Lcom/jo0sef/netscope/MainActivity;->post(Landroid/widget/TextView;Ljava/lang/String;)V
    :try_end_2
    .catch Ljava/net/UnknownHostException; {:try_start_2 .. :try_end_2} :catch_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_b

    .line 574
    :goto_a
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v3, v0}, Lcom/jo0sef/netscope/MainActivity;->post(Landroid/widget/TextView;Ljava/lang/String;)V

    goto :goto_b

    .line 573
    :catch_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v7}, Lcom/jo0sef/netscope/I18n;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v3, v0}, Lcom/jo0sef/netscope/MainActivity;->post(Landroid/widget/TextView;Ljava/lang/String;)V

    :cond_11
    :goto_b
    return-void
.end method

.method synthetic lambda$toolsPage$21$com-jo0sef-netscope-MainActivity(ILandroid/widget/EditText;Landroid/widget/TextView;Landroid/view/View;)V
    .locals 0

    .line 519
    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p1, p2, p3}, Lcom/jo0sef/netscope/MainActivity;->tool(ILjava/lang/String;Landroid/widget/TextView;)V

    return-void
.end method

.method synthetic lambda$toolsPage$22$com-jo0sef-netscope-MainActivity(Landroid/widget/TextView;Landroid/view/View;)V
    .locals 0

    .line 525
    invoke-virtual {p0, p1}, Lcom/jo0sef/netscope/MainActivity;->publicIp(Landroid/widget/TextView;)V

    return-void
.end method

.method public onBackPressed()V
    .locals 1

    .line 131
    iget-object v0, p0, Lcom/jo0sef/netscope/MainActivity;->stack:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/jo0sef/netscope/MainActivity;->popPage()V

    goto :goto_0

    :cond_0
    invoke-super {p0}, Landroid/app/Activity;->onBackPressed()V

    :goto_0
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 5

    .line 46
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 47
    invoke-virtual {p0}, Lcom/jo0sef/netscope/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    sput-object p1, Lcom/jo0sef/netscope/Net;->appCtx:Landroid/content/Context;

    const-string p1, "p"

    const/4 v0, 0x0

    .line 48
    invoke-virtual {p0, p1, v0}, Lcom/jo0sef/netscope/MainActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    iput-object p1, p0, Lcom/jo0sef/netscope/MainActivity;->prefs:Landroid/content/SharedPreferences;

    .line 49
    invoke-virtual {p0}, Lcom/jo0sef/netscope/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    sput p1, Lcom/jo0sef/netscope/UI;->dens:F

    .line 50
    iget-object p1, p0, Lcom/jo0sef/netscope/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "arabic"

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    sput-boolean p1, Lcom/jo0sef/netscope/I18n;->ar:Z

    .line 51
    sget-object p1, Lcom/jo0sef/netscope/UI;->ACCENTS:[I

    sget-object v1, Lcom/jo0sef/netscope/UI;->ACCENTS:[I

    array-length v1, v1

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    iget-object v3, p0, Lcom/jo0sef/netscope/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v4, "accent"

    invoke-interface {v3, v4, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    invoke-static {v1, v3}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    aget p1, p1, v1

    sput p1, Lcom/jo0sef/netscope/UI;->accent:I

    .line 52
    iget-object p1, p0, Lcom/jo0sef/netscope/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "appearance"

    const/4 v3, 0x2

    invoke-interface {p1, v1, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p1

    if-eq p1, v3, :cond_1

    if-nez p1, :cond_0

    .line 53
    invoke-virtual {p0}, Lcom/jo0sef/netscope/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p1

    iget p1, p1, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 p1, p1, 0x30

    const/16 v1, 0x20

    if-ne p1, v1, :cond_0

    goto :goto_0

    :cond_0
    move v2, v0

    :cond_1
    :goto_0
    sput-boolean v2, Lcom/jo0sef/netscope/UI;->dark:Z

    .line 54
    iget-object p1, p0, Lcom/jo0sef/netscope/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "tab"

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/jo0sef/netscope/MainActivity;->build(I)V

    .line 55
    :try_start_0
    iget-object p1, p0, Lcom/jo0sef/netscope/MainActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-static {p0, p1}, Lcom/jo0sef/netscope/Updater;->auto(Landroid/app/Activity;Landroid/content/SharedPreferences;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    invoke-static {p0}, Lcom/jo0sef/netscope/OldNotice;->check(Landroid/app/Activity;)V

    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .locals 0

    .line 173
    invoke-virtual {p0}, Lcom/jo0sef/netscope/MainActivity;->updateNet()V

    invoke-virtual {p0}, Lcom/jo0sef/netscope/MainActivity;->hasLoc()Z

    move-result p1

    if-nez p1, :cond_0

    :try_start_0
    invoke-virtual {p0}, Lcom/jo0sef/netscope/MainActivity;->requestLocationOnce()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method

.method protected onResume()V
    .locals 1

    .line 172
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    :try_start_0
    invoke-virtual {p0}, Lcom/jo0sef/netscope/MainActivity;->updateNet()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :try_start_1
    invoke-virtual {p0}, Lcom/jo0sef/netscope/MainActivity;->hasLoc()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/jo0sef/netscope/MainActivity;->requestLocationOnce()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    :cond_0
    return-void
.end method

.method openDevice(Lcom/jo0sef/netscope/Net$Dev;)V
    .locals 22

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 318
    invoke-virtual/range {p0 .. p0}, Lcom/jo0sef/netscope/MainActivity;->col()Landroid/widget/LinearLayout;

    move-result-object v2

    .line 319
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "\u2039 "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v4, "Back"

    invoke-static {v4}, Lcom/jo0sef/netscope/I18n;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    sget v4, Lcom/jo0sef/netscope/UI;->accent:I

    const/high16 v5, 0x41880000    # 17.0f

    const/4 v6, 0x1

    invoke-static {v0, v3, v5, v6, v4}, Lcom/jo0sef/netscope/UI;->text(Landroid/content/Context;Ljava/lang/String;FZI)Landroid/widget/TextView;

    move-result-object v3

    const/high16 v4, 0x40800000    # 4.0f

    .line 320
    invoke-static {v4}, Lcom/jo0sef/netscope/UI;->dp(F)I

    move-result v4

    const/high16 v5, 0x41000000    # 8.0f

    invoke-static {v5}, Lcom/jo0sef/netscope/UI;->dp(F)I

    move-result v7

    invoke-static {v5}, Lcom/jo0sef/netscope/UI;->dp(F)I

    move-result v8

    invoke-static {v5}, Lcom/jo0sef/netscope/UI;->dp(F)I

    move-result v5

    invoke-virtual {v3, v4, v7, v8, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 321
    new-instance v4, Lcom/jo0sef/netscope/MainActivity$$ExternalSyntheticLambda15;

    invoke-direct {v4, v0}, Lcom/jo0sef/netscope/MainActivity$$ExternalSyntheticLambda15;-><init>(Lcom/jo0sef/netscope/MainActivity;)V

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 322
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 323
    invoke-virtual {v1, v0}, Lcom/jo0sef/netscope/Net$Dev;->title(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/jo0sef/netscope/MainActivity;->title(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 324
    invoke-static/range {p0 .. p0}, Lcom/jo0sef/netscope/UI;->card(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v3

    .line 325
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual/range {p1 .. p1}, Lcom/jo0sef/netscope/Net$Dev;->icon()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "  "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {p1 .. p1}, Lcom/jo0sef/netscope/Net$Dev;->kind()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/jo0sef/netscope/I18n;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const/high16 v5, 0x41a00000    # 20.0f

    invoke-static {}, Lcom/jo0sef/netscope/UI;->fg()I

    move-result v7

    invoke-static {v0, v4, v5, v6, v7}, Lcom/jo0sef/netscope/UI;->text(Landroid/content/Context;Ljava/lang/String;FZI)Landroid/widget/TextView;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 326
    invoke-virtual/range {p1 .. p1}, Lcom/jo0sef/netscope/Net$Dev;->ipStr()Ljava/lang/String;

    move-result-object v4

    invoke-static {}, Lcom/jo0sef/netscope/UI;->fg2()I

    move-result v5

    const/high16 v6, 0x41700000    # 15.0f

    const/4 v7, 0x0

    invoke-static {v0, v4, v6, v7, v5}, Lcom/jo0sef/netscope/UI;->text(Landroid/content/Context;Ljava/lang/String;FZI)Landroid/widget/TextView;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 327
    iget-object v4, v1, Lcom/jo0sef/netscope/Net$Dev;->mac:Ljava/lang/String;

    const/high16 v5, 0x41500000    # 13.0f

    if-eqz v4, :cond_1

    .line 328
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "MAC: "

    invoke-static {v6}, Lcom/jo0sef/netscope/I18n;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, v1, Lcom/jo0sef/netscope/Net$Dev;->mac:Ljava/lang/String;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {}, Lcom/jo0sef/netscope/UI;->fg()I

    move-result v6

    const/high16 v8, 0x41600000    # 14.0f

    invoke-static {v0, v4, v8, v7, v6}, Lcom/jo0sef/netscope/UI;->text(Landroid/content/Context;Ljava/lang/String;FZI)Landroid/widget/TextView;

    move-result-object v4

    const/4 v9, -0x2

    const/4 v10, -0x2

    const/4 v11, 0x0

    const/16 v12, 0x8

    const/4 v13, 0x0

    const/4 v14, 0x0

    invoke-static/range {v9 .. v14}, Lcom/jo0sef/netscope/UI;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    invoke-virtual {v3, v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 329
    invoke-virtual/range {p1 .. p1}, Lcom/jo0sef/netscope/Net$Dev;->randomMac()Z

    move-result v4

    if-eqz v4, :cond_0

    const-string v4, "Private (random) MAC"

    invoke-static {}, Lcom/jo0sef/netscope/UI;->fg2()I

    move-result v6

    invoke-static {v0, v4, v5, v7, v6}, Lcom/jo0sef/netscope/UI;->text(Landroid/content/Context;Ljava/lang/String;FZI)Landroid/widget/TextView;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_0

    .line 330
    :cond_0
    iget-object v4, v1, Lcom/jo0sef/netscope/Net$Dev;->vendor:Ljava/lang/String;

    if-eqz v4, :cond_2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Vendor: "

    invoke-static {v6}, Lcom/jo0sef/netscope/I18n;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, v1, Lcom/jo0sef/netscope/Net$Dev;->vendor:Ljava/lang/String;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {}, Lcom/jo0sef/netscope/UI;->fg()I

    move-result v6

    invoke-static {v0, v4, v8, v7, v6}, Lcom/jo0sef/netscope/UI;->text(Landroid/content/Context;Ljava/lang/String;FZI)Landroid/widget/TextView;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_0

    .line 331
    :cond_1
    iget-boolean v4, v1, Lcom/jo0sef/netscope/Net$Dev;->me:Z

    if-nez v4, :cond_2

    const-string v4, "MAC: unavailable. Android 10 and newer hides other devices\' MAC addresses from apps."

    const-string v6, "MAC: \u063a\u064a\u0631 \u0645\u062a\u0627\u062d. \u0623\u0646\u062f\u0631\u0648\u064a\u062f 10 \u0648\u0623\u062d\u062f\u062b \u0628\u064a\u0645\u0646\u0639 \u0627\u0644\u062a\u0637\u0628\u064a\u0642\u0627\u062a \u0645\u0646 \u0642\u0631\u0627\u0621\u0629 MAC \u0627\u0644\u0623\u062c\u0647\u0632\u0629 \u0627\u0644\u062a\u0627\u0646\u064a\u0629."

    invoke-static {v4, v6}, Lcom/jo0sef/netscope/Updater;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const/high16 v6, 0x41400000    # 12.0f

    invoke-static {}, Lcom/jo0sef/netscope/UI;->fg3()I

    move-result v8

    invoke-static {v0, v4, v6, v7, v8}, Lcom/jo0sef/netscope/UI;->text(Landroid/content/Context;Ljava/lang/String;FZI)Landroid/widget/TextView;

    move-result-object v4

    const/4 v8, -0x2

    const/4 v9, -0x2

    const/4 v10, 0x0

    const/16 v11, 0x8

    const/4 v12, 0x0

    const/4 v13, 0x0

    invoke-static/range {v8 .. v13}, Lcom/jo0sef/netscope/UI;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    invoke-virtual {v3, v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 332
    :cond_2
    :goto_0
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    .line 333
    iget-object v6, v1, Lcom/jo0sef/netscope/Net$Dev;->ports:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_1
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_5

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Integer;

    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v8

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->length()I

    move-result v9

    if-lez v9, :cond_3

    const-string v9, ", "

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_3
    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v9, " ("

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v9, Lcom/jo0sef/netscope/Net;->PORT_NAMES:Ljava/util/Map;

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-interface {v9, v10}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_4

    sget-object v9, Lcom/jo0sef/netscope/Net;->PORT_NAMES:Ljava/util/Map;

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-interface {v9, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    goto :goto_2

    :cond_4
    const-string v8, "?"

    :goto_2
    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, ")"

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 334
    :cond_5
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->length()I

    move-result v6

    if-lez v6, :cond_6

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Open ports: "

    invoke-static {v8}, Lcom/jo0sef/netscope/I18n;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    goto :goto_3

    :cond_6
    const-string v4, "No open ports found in quick scan"

    invoke-static {v4}, Lcom/jo0sef/netscope/I18n;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    :goto_3
    invoke-static {}, Lcom/jo0sef/netscope/UI;->fg2()I

    move-result v6

    invoke-static {v0, v4, v5, v7, v6}, Lcom/jo0sef/netscope/UI;->text(Landroid/content/Context;Ljava/lang/String;FZI)Landroid/widget/TextView;

    move-result-object v4

    const/4 v8, -0x2

    const/4 v9, -0x2

    const/4 v10, 0x0

    const/16 v11, 0x8

    const/4 v12, 0x0

    const/4 v13, 0x0

    invoke-static/range {v8 .. v13}, Lcom/jo0sef/netscope/UI;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    invoke-virtual {v3, v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 335
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v3, "Tap Ping or Port scan."

    .line 336
    invoke-static {v3}, Lcom/jo0sef/netscope/I18n;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {}, Lcom/jo0sef/netscope/UI;->fg()I

    move-result v4

    invoke-static {v0, v3, v5, v7, v4}, Lcom/jo0sef/netscope/UI;->text(Landroid/content/Context;Ljava/lang/String;FZI)Landroid/widget/TextView;

    move-result-object v3

    .line 337
    sget-object v4, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 338
    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setLayoutDirection(I)V

    const/4 v4, 0x5

    .line 339
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextAlignment(I)V

    .line 340
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 341
    new-instance v6, Lcom/jo0sef/netscope/MainActivity$$ExternalSyntheticLambda16;

    invoke-direct {v6, v0, v3, v1}, Lcom/jo0sef/netscope/MainActivity$$ExternalSyntheticLambda16;-><init>(Lcom/jo0sef/netscope/MainActivity;Landroid/widget/TextView;Lcom/jo0sef/netscope/Net$Dev;)V

    const-string v7, "Ping"

    invoke-static {v0, v7, v6}, Lcom/jo0sef/netscope/UI;->button(Landroid/content/Context;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v6

    .line 342
    new-instance v7, Lcom/jo0sef/netscope/MainActivity$$ExternalSyntheticLambda17;

    invoke-direct {v7, v0, v3, v1}, Lcom/jo0sef/netscope/MainActivity$$ExternalSyntheticLambda17;-><init>(Lcom/jo0sef/netscope/MainActivity;Landroid/widget/TextView;Lcom/jo0sef/netscope/Net$Dev;)V

    const-string v8, "Port scan"

    invoke-static {v0, v8, v7}, Lcom/jo0sef/netscope/UI;->button(Landroid/content/Context;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v7

    .line 354
    new-instance v8, Lcom/jo0sef/netscope/MainActivity$$ExternalSyntheticLambda18;

    invoke-direct {v8, v0, v1}, Lcom/jo0sef/netscope/MainActivity$$ExternalSyntheticLambda18;-><init>(Lcom/jo0sef/netscope/MainActivity;Lcom/jo0sef/netscope/Net$Dev;)V

    const-string v9, "Rename"

    invoke-static {v0, v9, v8}, Lcom/jo0sef/netscope/UI;->button(Landroid/content/Context;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v8

    .line 355
    new-instance v9, Lcom/jo0sef/netscope/MainActivity$$ExternalSyntheticLambda19;

    invoke-direct {v9, v0, v1}, Lcom/jo0sef/netscope/MainActivity$$ExternalSyntheticLambda19;-><init>(Lcom/jo0sef/netscope/MainActivity;Lcom/jo0sef/netscope/Net$Dev;)V

    const-string v1, "Copy IP"

    invoke-static {v0, v1, v9}, Lcom/jo0sef/netscope/UI;->button(Landroid/content/Context;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v1

    const/4 v9, 0x0

    const/high16 v15, 0x42380000    # 46.0f

    .line 356
    invoke-static {v15}, Lcom/jo0sef/netscope/UI;->dp(F)I

    move-result v10

    const/4 v11, 0x0

    const/4 v13, 0x5

    const/4 v14, 0x0

    invoke-static/range {v9 .. v14}, Lcom/jo0sef/netscope/UI;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v9

    invoke-virtual {v4, v6, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v6}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v6

    check-cast v6, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v9, 0x3f800000    # 1.0f

    iput v9, v6, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    const/16 v16, 0x0

    .line 357
    invoke-static {v15}, Lcom/jo0sef/netscope/UI;->dp(F)I

    move-result v17

    const/16 v18, 0x5

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    invoke-static/range {v16 .. v21}, Lcom/jo0sef/netscope/UI;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    invoke-virtual {v4, v7, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v7}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v6

    check-cast v6, Landroid/widget/LinearLayout$LayoutParams;

    iput v9, v6, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    .line 358
    invoke-static {v15}, Lcom/jo0sef/netscope/UI;->dp(F)I

    move-result v17

    const/16 v18, 0x0

    const/16 v20, 0x5

    invoke-static/range {v16 .. v21}, Lcom/jo0sef/netscope/UI;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    invoke-virtual {v5, v8, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v8}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v6

    check-cast v6, Landroid/widget/LinearLayout$LayoutParams;

    iput v9, v6, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    .line 359
    invoke-static {v15}, Lcom/jo0sef/netscope/UI;->dp(F)I

    move-result v17

    const/16 v18, 0x5

    const/16 v20, 0x0

    invoke-static/range {v16 .. v21}, Lcom/jo0sef/netscope/UI;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    invoke-virtual {v5, v1, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v1}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout$LayoutParams;

    iput v9, v1, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    const/4 v10, -0x1

    const/4 v11, -0x2

    const/16 v13, 0xc

    const/4 v15, 0x0

    .line 360
    invoke-static/range {v10 .. v15}, Lcom/jo0sef/netscope/UI;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v2, v4, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v6, -0x1

    const/4 v7, -0x2

    const/4 v8, 0x0

    const/16 v9, 0xa

    const/4 v10, 0x0

    const/4 v11, 0x0

    invoke-static/range {v6 .. v11}, Lcom/jo0sef/netscope/UI;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v2, v5, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 361
    invoke-static/range {p0 .. p0}, Lcom/jo0sef/netscope/UI;->card(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/4 v4, -0x1

    const/4 v5, -0x2

    const/4 v6, 0x0

    const/16 v7, 0xc

    const/4 v9, 0x0

    .line 362
    invoke-static/range {v4 .. v9}, Lcom/jo0sef/netscope/UI;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v2, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 363
    invoke-virtual {v0, v2}, Lcom/jo0sef/netscope/MainActivity;->scroll(Landroid/widget/LinearLayout;)Landroid/widget/ScrollView;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/jo0sef/netscope/MainActivity;->pushPage(Landroid/view/View;)V

    return-void
.end method

.method popPage()V
    .locals 2

    .line 127
    iget-object v0, p0, Lcom/jo0sef/netscope/MainActivity;->stack:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 128
    :cond_0
    iget-object v0, p0, Lcom/jo0sef/netscope/MainActivity;->stack:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    .line 129
    iget-object v1, p0, Lcom/jo0sef/netscope/MainActivity;->content:Landroid/widget/FrameLayout;

    invoke-virtual {v1, v0}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    return-void
.end method

.method post(Landroid/widget/TextView;Ljava/lang/String;)V
    .locals 2

    .line 577
    iget-object v0, p0, Lcom/jo0sef/netscope/MainActivity;->main:Landroid/os/Handler;

    new-instance v1, Lcom/jo0sef/netscope/MainActivity$$ExternalSyntheticLambda20;

    invoke-direct {v1, p1, p2}, Lcom/jo0sef/netscope/MainActivity$$ExternalSyntheticLambda20;-><init>(Landroid/widget/TextView;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method publicIp(Landroid/widget/TextView;)V
    .locals 2

    .line 586
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Checking\u2026"

    invoke-static {v1}, Lcom/jo0sef/netscope/I18n;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 587
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/jo0sef/netscope/MainActivity$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p1}, Lcom/jo0sef/netscope/MainActivity$$ExternalSyntheticLambda1;-><init>(Lcom/jo0sef/netscope/MainActivity;Landroid/widget/TextView;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 601
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method pushPage(Landroid/view/View;)V
    .locals 3

    .line 122
    iget-object v0, p0, Lcom/jo0sef/netscope/MainActivity;->stack:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 123
    iget-object v0, p0, Lcom/jo0sef/netscope/MainActivity;->content:Landroid/widget/FrameLayout;

    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v1, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p1, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 124
    invoke-static {}, Lcom/jo0sef/netscope/UI;->bg()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/view/View;->setBackgroundColor(I)V

    return-void
.end method

.method rebuildList()V
    .locals 9

    .line 279
    iget-object v0, p0, Lcom/jo0sef/netscope/MainActivity;->devList:Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    return-void

    .line 280
    :cond_0
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 281
    iget-object v0, p0, Lcom/jo0sef/netscope/MainActivity;->devices:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/jo0sef/netscope/Net$Dev;

    .line 282
    iget-object v2, p0, Lcom/jo0sef/netscope/MainActivity;->filter:Lcom/jo0sef/netscope/UI$Seg;

    iget v2, v2, Lcom/jo0sef/netscope/UI$Seg;->sel:I

    const/4 v3, 0x1

    if-ne v2, v3, :cond_1

    iget-boolean v2, v1, Lcom/jo0sef/netscope/Net$Dev;->isNew:Z

    if-nez v2, :cond_1

    goto :goto_0

    .line 283
    :cond_1
    iget-object v2, p0, Lcom/jo0sef/netscope/MainActivity;->filter:Lcom/jo0sef/netscope/UI$Seg;

    iget v2, v2, Lcom/jo0sef/netscope/UI$Seg;->sel:I

    const/4 v3, 0x2

    if-ne v2, v3, :cond_2

    iget-wide v2, v1, Lcom/jo0sef/netscope/Net$Dev;->ping:D

    const-wide/high16 v4, 0x4059000000000000L    # 100.0

    cmpl-double v2, v2, v4

    if-gtz v2, :cond_2

    goto :goto_0

    .line 284
    :cond_2
    iget-object v2, p0, Lcom/jo0sef/netscope/MainActivity;->devList:Landroid/widget/LinearLayout;

    invoke-virtual {p0, v1}, Lcom/jo0sef/netscope/MainActivity;->deviceRow(Lcom/jo0sef/netscope/Net$Dev;)Landroid/view/View;

    move-result-object v1

    const/4 v3, -0x1

    const/4 v4, -0x2

    const/4 v5, 0x0

    const/4 v6, 0x5

    const/4 v7, 0x0

    const/4 v8, 0x5

    invoke-static/range {v3 .. v8}, Lcom/jo0sef/netscope/UI;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v2, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_0

    :cond_3
    return-void
.end method

.method refreshUpdCard()V
    .locals 6

    .line 607
    iget-object v0, p0, Lcom/jo0sef/netscope/MainActivity;->updTitleV:Landroid/widget/TextView;

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/jo0sef/netscope/MainActivity;->updSubV:Landroid/widget/TextView;

    if-nez v0, :cond_0

    goto/16 :goto_3

    .line 608
    :cond_0
    iget-object v0, p0, Lcom/jo0sef/netscope/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "upd_new"

    const-string v2, ""

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_1

    invoke-static {p0}, Lcom/jo0sef/netscope/Updater;->myVersion(Landroid/app/Activity;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/jo0sef/netscope/Updater;->newer(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 v1, 0x1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    .line 609
    :goto_0
    iget-object v2, p0, Lcom/jo0sef/netscope/MainActivity;->updTitleV:Landroid/widget/TextView;

    if-eqz v1, :cond_2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Update available: "

    const-string v5, "\u062a\u062d\u062f\u064a\u062b \u0645\u062a\u0627\u062d: "

    invoke-static {v4, v5}, Lcom/jo0sef/netscope/Updater;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    :cond_2
    const-string v0, "App updates"

    const-string v3, "\u062a\u062d\u062f\u064a\u062b\u0627\u062a \u0627\u0644\u062a\u0637\u0628\u064a\u0642"

    invoke-static {v0, v3}, Lcom/jo0sef/netscope/Updater;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_1
    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 610
    iget-object v0, p0, Lcom/jo0sef/netscope/MainActivity;->updTitleV:Landroid/widget/TextView;

    if-eqz v1, :cond_3

    sget v1, Lcom/jo0sef/netscope/UI;->accent:I

    goto :goto_2

    :cond_3
    invoke-static {}, Lcom/jo0sef/netscope/UI;->fg()I

    move-result v1

    :goto_2
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 611
    iget-object v0, p0, Lcom/jo0sef/netscope/MainActivity;->updSubV:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Last check: "

    const-string v3, "\u0622\u062e\u0631 \u0641\u062d\u0635: "

    invoke-static {v2, v3}, Lcom/jo0sef/netscope/Updater;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/jo0sef/netscope/MainActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-static {v2}, Lcom/jo0sef/netscope/Updater;->lastResult(Landroid/content/SharedPreferences;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_4
    :goto_3
    return-void
.end method

.method rename(Lcom/jo0sef/netscope/Net$Dev;)V
    .locals 4

    .line 367
    new-instance v0, Landroid/widget/EditText;

    invoke-direct {v0, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 368
    iget-object v1, p0, Lcom/jo0sef/netscope/MainActivity;->prefs:Landroid/content/SharedPreferences;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "nick_"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/jo0sef/netscope/Net$Dev;->ipStr()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, ""

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 369
    invoke-virtual {p1, p0}, Lcom/jo0sef/netscope/Net$Dev;->title(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 370
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v2, "Rename device"

    invoke-static {v2}, Lcom/jo0sef/netscope/I18n;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v2, "Cancel"

    .line 371
    invoke-static {v2}, Lcom/jo0sef/netscope/I18n;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v2, "Save"

    .line 372
    invoke-static {v2}, Lcom/jo0sef/netscope/I18n;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lcom/jo0sef/netscope/MainActivity$$ExternalSyntheticLambda21;

    invoke-direct {v3, p0, v0, p1}, Lcom/jo0sef/netscope/MainActivity$$ExternalSyntheticLambda21;-><init>(Lcom/jo0sef/netscope/MainActivity;Landroid/widget/EditText;Lcom/jo0sef/netscope/Net$Dev;)V

    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 377
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method requestLocationOnce()V
    .locals 4

    .line 157
    invoke-virtual {p0}, Lcom/jo0sef/netscope/MainActivity;->hasLoc()Z

    move-result v0

    if-nez v0, :cond_3

    iget-boolean v0, p0, Lcom/jo0sef/netscope/MainActivity;->permDialog:Z

    if-nez v0, :cond_3

    invoke-virtual {p0}, Lcom/jo0sef/netscope/MainActivity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_2

    .line 158
    :cond_0
    iget-object v0, p0, Lcom/jo0sef/netscope/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "askedLoc"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    const-string v0, "android.permission.ACCESS_FINE_LOCATION"

    .line 159
    invoke-virtual {p0, v0}, Lcom/jo0sef/netscope/MainActivity;->shouldShowRequestPermissionRationale(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    move v0, v1

    goto :goto_0

    :cond_1
    move v0, v2

    .line 160
    :goto_0
    iput-boolean v1, p0, Lcom/jo0sef/netscope/MainActivity;->permDialog:Z

    .line 161
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v2, "Permission needed"

    const-string v3, "\u0645\u062d\u062a\u0627\u062c \u0625\u0630\u0646"

    .line 162
    invoke-static {v2, v3}, Lcom/jo0sef/netscope/Updater;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v2, "NetScope needs the Location permission to see which Wi-Fi network you are on and to find the devices on it. Android requires this for Wi-Fi details. Your location is not stored or sent anywhere."

    const-string v3, "NetScope \u0645\u062d\u062a\u0627\u062c \u0625\u0630\u0646 \u0627\u0644\u0645\u0648\u0642\u0639 \u0639\u0634\u0627\u0646 \u064a\u0639\u0631\u0641 \u0625\u0646\u062a \u0639\u0644\u0649 \u0623\u0646\u0647\u064a \u0634\u0628\u0643\u0629 \u0648\u0627\u064a \u0641\u0627\u064a \u0648\u064a\u062f\u0648\u0651\u0631 \u0639\u0644\u0649 \u0627\u0644\u0623\u062c\u0647\u0632\u0629 \u0627\u0644\u0644\u064a \u0639\u0644\u064a\u0647\u0627. \u0623\u0646\u062f\u0631\u0648\u064a\u062f \u0628\u064a\u0637\u0644\u0628 \u0627\u0644\u0625\u0630\u0646 \u062f\u0647 \u0644\u062a\u0641\u0627\u0635\u064a\u0644 \u0627\u0644\u0648\u0627\u064a \u0641\u0627\u064a. \u0645\u0648\u0642\u0639\u0643 \u0645\u0634 \u0628\u064a\u062a\u062e\u0632\u0646 \u0648\u0644\u0627 \u0628\u064a\u062a\u0628\u0639\u062a \u0644\u0623\u064a \u062d\u062f."

    .line 163
    invoke-static {v2, v3}, Lcom/jo0sef/netscope/Updater;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    if-eqz v0, :cond_2

    const-string v0, "Open settings"

    const-string v2, "\u0627\u0641\u062a\u062d \u0627\u0644\u0625\u0639\u062f\u0627\u062f\u0627\u062a"

    .line 165
    invoke-static {v0, v2}, Lcom/jo0sef/netscope/Updater;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Lcom/jo0sef/netscope/MainActivity$$ExternalSyntheticLambda5;

    invoke-direct {v2, p0}, Lcom/jo0sef/netscope/MainActivity$$ExternalSyntheticLambda5;-><init>(Lcom/jo0sef/netscope/MainActivity;)V

    invoke-virtual {v1, v0, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    const-string v0, "Later"

    const-string v2, "\u0628\u0639\u062f\u064a\u0646"

    .line 166
    invoke-static {v0, v2}, Lcom/jo0sef/netscope/Updater;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Lcom/jo0sef/netscope/MainActivity$$ExternalSyntheticLambda6;

    invoke-direct {v2, p0}, Lcom/jo0sef/netscope/MainActivity$$ExternalSyntheticLambda6;-><init>(Lcom/jo0sef/netscope/MainActivity;)V

    invoke-virtual {v1, v0, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    goto :goto_1

    :cond_2
    const-string v0, "Allow"

    const-string v2, "\u0627\u0633\u0645\u062d"

    .line 168
    invoke-static {v0, v2}, Lcom/jo0sef/netscope/Updater;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Lcom/jo0sef/netscope/MainActivity$$ExternalSyntheticLambda7;

    invoke-direct {v2, p0}, Lcom/jo0sef/netscope/MainActivity$$ExternalSyntheticLambda7;-><init>(Lcom/jo0sef/netscope/MainActivity;)V

    invoke-virtual {v1, v0, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 170
    :goto_1
    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    :cond_3
    :goto_2
    return-void
.end method

.method scroll(Landroid/widget/LinearLayout;)Landroid/widget/ScrollView;
    .locals 5

    .line 135
    new-instance v0, Landroid/widget/ScrollView;

    invoke-direct {v0, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 136
    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    const/high16 v1, 0x41800000    # 16.0f

    .line 137
    invoke-static {v1}, Lcom/jo0sef/netscope/UI;->dp(F)I

    move-result v2

    const/high16 v3, 0x41400000    # 12.0f

    invoke-static {v3}, Lcom/jo0sef/netscope/UI;->dp(F)I

    move-result v3

    invoke-static {v1}, Lcom/jo0sef/netscope/UI;->dp(F)I

    move-result v1

    const/high16 v4, 0x41c00000    # 24.0f

    invoke-static {v4}, Lcom/jo0sef/netscope/UI;->dp(F)I

    move-result v4

    invoke-virtual {p1, v2, v3, v1, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 138
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p1, v1}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method selectTab(I)V
    .locals 5

    .line 110
    iput p1, p0, Lcom/jo0sef/netscope/MainActivity;->curTab:I

    .line 111
    iget-object v0, p0, Lcom/jo0sef/netscope/MainActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "tab"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 112
    :goto_0
    iget-object v0, p0, Lcom/jo0sef/netscope/MainActivity;->stack:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/jo0sef/netscope/MainActivity;->popPage()V

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    move v1, v0

    :goto_1
    const/4 v2, 0x4

    if-ge v1, v2, :cond_4

    .line 114
    iget-object v2, p0, Lcom/jo0sef/netscope/MainActivity;->pages:[Landroid/view/View;

    aget-object v2, v2, v1

    if-ne v1, p1, :cond_1

    move v3, v0

    goto :goto_2

    :cond_1
    const/16 v3, 0x8

    :goto_2
    invoke-virtual {v2, v3}, Landroid/view/View;->setVisibility(I)V

    .line 115
    iget-object v2, p0, Lcom/jo0sef/netscope/MainActivity;->tabViews:[Landroid/widget/TextView;

    aget-object v2, v2, v1

    if-ne v1, p1, :cond_2

    sget v3, Lcom/jo0sef/netscope/UI;->accent:I

    goto :goto_3

    :cond_2
    invoke-static {}, Lcom/jo0sef/netscope/UI;->fg2()I

    move-result v3

    :goto_3
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 116
    iget-object v2, p0, Lcom/jo0sef/netscope/MainActivity;->tabIcons:[Landroid/widget/ImageView;

    aget-object v2, v2, v1

    if-ne v1, p1, :cond_3

    sget v3, Lcom/jo0sef/netscope/UI;->accent:I

    goto :goto_4

    :cond_3
    invoke-static {}, Lcom/jo0sef/netscope/UI;->fg2()I

    move-result v3

    :goto_4
    sget-object v4, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v2, v3, v4}, Landroid/widget/ImageView;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_4
    if-nez p1, :cond_5

    .line 118
    iget-object p1, p0, Lcom/jo0sef/netscope/MainActivity;->devices:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_5

    iget-boolean p1, p0, Lcom/jo0sef/netscope/MainActivity;->scanning:Z

    if-nez p1, :cond_5

    invoke-virtual {p0}, Lcom/jo0sef/netscope/MainActivity;->startScan()V

    :cond_5
    return-void
.end method

.method settingsPage()Landroid/view/View;
    .locals 21

    move-object/from16 v6, p0

    .line 614
    invoke-virtual/range {p0 .. p0}, Lcom/jo0sef/netscope/MainActivity;->col()Landroid/widget/LinearLayout;

    move-result-object v7

    const-string v0, "Settings"

    .line 615
    invoke-virtual {v6, v0}, Lcom/jo0sef/netscope/MainActivity;->title(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v7, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 616
    invoke-static/range {p0 .. p0}, Lcom/jo0sef/netscope/UI;->card(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v8

    .line 617
    invoke-static {}, Lcom/jo0sef/netscope/UI;->fg()I

    move-result v0

    const-string v1, "Appearance"

    const/high16 v9, 0x41800000    # 16.0f

    const/4 v10, 0x1

    invoke-static {v6, v1, v9, v10, v0}, Lcom/jo0sef/netscope/UI;->text(Landroid/content/Context;Ljava/lang/String;FZI)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 618
    new-instance v11, Lcom/jo0sef/netscope/UI$Seg;

    const-string v0, "Light"

    const-string v1, "Black"

    const-string v2, "Automatic"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v2

    iget-object v0, v6, Lcom/jo0sef/netscope/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "appearance"

    const/4 v12, 0x2

    invoke-interface {v0, v1, v12}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    const/4 v4, 0x1

    new-instance v5, Lcom/jo0sef/netscope/MainActivity$$ExternalSyntheticLambda22;

    invoke-direct {v5, v6}, Lcom/jo0sef/netscope/MainActivity$$ExternalSyntheticLambda22;-><init>(Lcom/jo0sef/netscope/MainActivity;)V

    move-object v0, v11

    move-object/from16 v1, p0

    invoke-direct/range {v0 .. v5}, Lcom/jo0sef/netscope/UI$Seg;-><init>(Landroid/content/Context;[Ljava/lang/String;IZLcom/jo0sef/netscope/UI$Seg$OnSel;)V

    const/4 v13, -0x1

    const/4 v14, -0x2

    const/4 v15, 0x0

    const/16 v16, 0xa

    const/16 v17, 0x0

    const/16 v18, 0x0

    invoke-static/range {v13 .. v18}, Lcom/jo0sef/netscope/UI;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v8, v11, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v0, "Color theme"

    .line 619
    invoke-static {}, Lcom/jo0sef/netscope/UI;->fg()I

    move-result v1

    invoke-static {v6, v0, v9, v10, v1}, Lcom/jo0sef/netscope/UI;->text(Landroid/content/Context;Ljava/lang/String;FZI)Landroid/widget/TextView;

    move-result-object v0

    const/4 v13, -0x2

    const/16 v16, 0x14

    invoke-static/range {v13 .. v18}, Lcom/jo0sef/netscope/UI;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v8, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 620
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v1, 0x10

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 621
    iget-object v1, v6, Lcom/jo0sef/netscope/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v2, "accent"

    const/4 v11, 0x0

    invoke-interface {v1, v2, v11}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    move v2, v11

    .line 622
    :goto_0
    sget-object v3, Lcom/jo0sef/netscope/UI;->ACCENTS:[I

    array-length v3, v3

    const/high16 v13, 0x3f800000    # 1.0f

    if-ge v2, v3, :cond_2

    .line 624
    new-instance v3, Landroid/view/View;

    invoke-direct {v3, v6}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 625
    sget-object v4, Lcom/jo0sef/netscope/UI;->ACCENTS:[I

    aget v4, v4, v2

    if-ne v2, v1, :cond_0

    invoke-static {}, Lcom/jo0sef/netscope/UI;->fg()I

    move-result v5

    goto :goto_1

    :cond_0
    move v5, v11

    :goto_1
    invoke-static {v4, v5, v9}, Lcom/jo0sef/netscope/UI;->round(IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    .line 626
    invoke-virtual {v4, v10}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    const/high16 v5, 0x40400000    # 3.0f

    if-ne v2, v1, :cond_1

    .line 627
    invoke-static {v5}, Lcom/jo0sef/netscope/UI;->dp(F)I

    move-result v14

    goto :goto_2

    :cond_1
    move v14, v11

    :goto_2
    invoke-static {}, Lcom/jo0sef/netscope/UI;->fg()I

    move-result v15

    invoke-virtual {v4, v14, v15}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 628
    invoke-virtual {v3, v4}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 629
    new-instance v4, Lcom/jo0sef/netscope/MainActivity$$ExternalSyntheticLambda23;

    invoke-direct {v4, v6, v2}, Lcom/jo0sef/netscope/MainActivity$$ExternalSyntheticLambda23;-><init>(Lcom/jo0sef/netscope/MainActivity;I)V

    invoke-virtual {v3, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/4 v14, 0x0

    const/high16 v4, 0x41f00000    # 30.0f

    .line 630
    invoke-static {v4}, Lcom/jo0sef/netscope/UI;->dp(F)I

    move-result v15

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    invoke-static/range {v14 .. v19}, Lcom/jo0sef/netscope/UI;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 631
    invoke-virtual {v3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    check-cast v3, Landroid/widget/LinearLayout$LayoutParams;

    iput v13, v3, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    invoke-static {v5}, Lcom/jo0sef/netscope/UI;->dp(F)I

    move-result v4

    invoke-static {v5}, Lcom/jo0sef/netscope/UI;->dp(F)I

    move-result v5

    invoke-virtual {v3, v4, v11, v5, v11}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    const/4 v14, -0x1

    const/high16 v1, 0x42080000    # 34.0f

    .line 633
    invoke-static {v1}, Lcom/jo0sef/netscope/UI;->dp(F)I

    move-result v15

    const/16 v16, 0x0

    const/16 v17, 0xa

    const/16 v18, 0x0

    const/16 v19, 0x0

    invoke-static/range {v14 .. v19}, Lcom/jo0sef/netscope/UI;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v8, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v0, "Language"

    .line 634
    invoke-static {}, Lcom/jo0sef/netscope/UI;->fg()I

    move-result v1

    invoke-static {v6, v0, v9, v10, v1}, Lcom/jo0sef/netscope/UI;->text(Landroid/content/Context;Ljava/lang/String;FZI)Landroid/widget/TextView;

    move-result-object v0

    const/4 v14, -0x2

    const/4 v15, -0x2

    const/16 v17, 0x14

    invoke-static/range {v14 .. v19}, Lcom/jo0sef/netscope/UI;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v8, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 635
    new-instance v14, Lcom/jo0sef/netscope/UI$Seg;

    const-string v0, "English"

    const-string v1, "\u0627\u0644\u0639\u0631\u0628\u064a\u0629"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v2

    sget-boolean v3, Lcom/jo0sef/netscope/I18n;->ar:Z

    const/4 v4, 0x0

    new-instance v5, Lcom/jo0sef/netscope/MainActivity$$ExternalSyntheticLambda24;

    invoke-direct {v5, v6}, Lcom/jo0sef/netscope/MainActivity$$ExternalSyntheticLambda24;-><init>(Lcom/jo0sef/netscope/MainActivity;)V

    move-object v0, v14

    move-object/from16 v1, p0

    invoke-direct/range {v0 .. v5}, Lcom/jo0sef/netscope/UI$Seg;-><init>(Landroid/content/Context;[Ljava/lang/String;IZLcom/jo0sef/netscope/UI$Seg$OnSel;)V

    const/4 v15, -0x1

    const/16 v16, -0x2

    const/16 v17, 0x0

    const/16 v18, 0xa

    const/16 v19, 0x0

    const/16 v20, 0x0

    invoke-static/range {v15 .. v20}, Lcom/jo0sef/netscope/UI;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v8, v14, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/16 v18, 0x0

    const/16 v20, 0xc

    .line 636
    invoke-static/range {v15 .. v20}, Lcom/jo0sef/netscope/UI;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v7, v8, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 637
    invoke-static/range {p0 .. p0}, Lcom/jo0sef/netscope/UI;->card(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 638
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "NetScope Android "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static/range {p0 .. p0}, Lcom/jo0sef/netscope/Updater;->myVersion(Landroid/app/Activity;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/high16 v2, 0x41700000    # 15.0f

    invoke-static {}, Lcom/jo0sef/netscope/UI;->fg()I

    move-result v3

    invoke-static {v6, v1, v2, v10, v3}, Lcom/jo0sef/netscope/UI;->text(Landroid/content/Context;Ljava/lang/String;FZI)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/high16 v1, 0x41500000    # 13.0f

    .line 639
    invoke-static {}, Lcom/jo0sef/netscope/UI;->fg2()I

    move-result v2

    const-string v3, "NetScope finds devices on your Wi-Fi using ping, TCP probes, ARP and Bonjour, and measures speed against public servers. Everything runs on your phone, nothing is uploaded."

    invoke-static {v6, v3, v1, v11, v2}, Lcom/jo0sef/netscope/UI;->text(Landroid/content/Context;Ljava/lang/String;FZI)Landroid/widget/TextView;

    move-result-object v1

    const/4 v14, -0x1

    const/4 v15, -0x2

    const/16 v16, 0x0

    const/16 v17, 0x6

    invoke-static/range {v14 .. v19}, Lcom/jo0sef/netscope/UI;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/16 v17, 0x0

    const/16 v19, 0xc

    .line 640
    invoke-static/range {v14 .. v19}, Lcom/jo0sef/netscope/UI;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v7, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 641
    invoke-static/range {p0 .. p0}, Lcom/jo0sef/netscope/UI;->card(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 642
    iget-object v1, v6, Lcom/jo0sef/netscope/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v2, "upd_new"

    const-string v3, ""

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 643
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_3

    invoke-static/range {p0 .. p0}, Lcom/jo0sef/netscope/Updater;->myVersion(Landroid/app/Activity;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/jo0sef/netscope/Updater;->newer(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_3

    move v2, v10

    goto :goto_3

    :cond_3
    move v2, v11

    :goto_3
    if-eqz v2, :cond_4

    .line 644
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Update available: "

    const-string v5, "\u062a\u062d\u062f\u064a\u062b \u0645\u062a\u0627\u062d: "

    invoke-static {v4, v5}, Lcom/jo0sef/netscope/Updater;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_4

    :cond_4
    const-string v1, "App updates"

    const-string v3, "\u062a\u062d\u062f\u064a\u062b\u0627\u062a \u0627\u0644\u062a\u0637\u0628\u064a\u0642"

    invoke-static {v1, v3}, Lcom/jo0sef/netscope/Updater;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :goto_4
    if-eqz v2, :cond_5

    sget v2, Lcom/jo0sef/netscope/UI;->accent:I

    goto :goto_5

    :cond_5
    invoke-static {}, Lcom/jo0sef/netscope/UI;->fg()I

    move-result v2

    :goto_5
    invoke-static {v6, v1, v9, v10, v2}, Lcom/jo0sef/netscope/UI;->text(Landroid/content/Context;Ljava/lang/String;FZI)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, v6, Lcom/jo0sef/netscope/MainActivity;->updTitleV:Landroid/widget/TextView;

    .line 645
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 646
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Last check: "

    const-string v3, "\u0622\u062e\u0631 \u0641\u062d\u0635: "

    invoke-static {v2, v3}, Lcom/jo0sef/netscope/Updater;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v6, Lcom/jo0sef/netscope/MainActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-static {v2}, Lcom/jo0sef/netscope/Updater;->lastResult(Landroid/content/SharedPreferences;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {}, Lcom/jo0sef/netscope/UI;->fg2()I

    move-result v2

    const/high16 v3, 0x41400000    # 12.0f

    invoke-static {v6, v1, v3, v11, v2}, Lcom/jo0sef/netscope/UI;->text(Landroid/content/Context;Ljava/lang/String;FZI)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, v6, Lcom/jo0sef/netscope/MainActivity;->updSubV:Landroid/widget/TextView;

    const/4 v14, -0x1

    const/4 v15, -0x2

    const/16 v16, 0x0

    const/16 v17, 0x4

    const/16 v18, 0x0

    const/16 v19, 0x0

    .line 647
    invoke-static/range {v14 .. v19}, Lcom/jo0sef/netscope/UI;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v1, "Check for app update"

    const-string v2, "\u062f\u0648\u0651\u0631 \u0639\u0644\u0649 \u062a\u062d\u062f\u064a\u062b \u0644\u0644\u062a\u0637\u0628\u064a\u0642"

    .line 648
    invoke-static {v1, v2}, Lcom/jo0sef/netscope/Updater;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/jo0sef/netscope/MainActivity$$ExternalSyntheticLambda25;

    invoke-direct {v2, v6}, Lcom/jo0sef/netscope/MainActivity$$ExternalSyntheticLambda25;-><init>(Lcom/jo0sef/netscope/MainActivity;)V

    invoke-static {v6, v1, v2}, Lcom/jo0sef/netscope/UI;->button(Landroid/content/Context;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v1

    const/high16 v2, 0x42380000    # 46.0f

    .line 649
    invoke-static {v2}, Lcom/jo0sef/netscope/UI;->dp(F)I

    move-result v15

    const/16 v17, 0xc

    invoke-static/range {v14 .. v19}, Lcom/jo0sef/netscope/UI;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v0, v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 650
    iget-object v1, v6, Lcom/jo0sef/netscope/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v4, "autoupdate"

    invoke-interface {v1, v4, v10}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    .line 651
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Notify me of new versions: "

    const-string v8, "\u0646\u0628\u0651\u0647\u0646\u064a \u0628\u0627\u0644\u0625\u0635\u062f\u0627\u0631\u0627\u062a \u0627\u0644\u062c\u062f\u064a\u062f\u0629: "

    invoke-static {v5, v8}, Lcom/jo0sef/netscope/Updater;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v1, :cond_6

    const-string v5, "On"

    const-string v8, "\u0634\u063a\u0627\u0644"

    goto :goto_6

    :cond_6
    const-string v5, "Off"

    const-string v8, "\u0645\u0642\u0641\u0648\u0644"

    :goto_6
    invoke-static {v5, v8}, Lcom/jo0sef/netscope/Updater;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Lcom/jo0sef/netscope/MainActivity$$ExternalSyntheticLambda26;

    invoke-direct {v5, v6, v1}, Lcom/jo0sef/netscope/MainActivity$$ExternalSyntheticLambda26;-><init>(Lcom/jo0sef/netscope/MainActivity;Z)V

    invoke-static {v6, v4, v5}, Lcom/jo0sef/netscope/UI;->button(Landroid/content/Context;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v1

    .line 652
    sget-boolean v4, Lcom/jo0sef/netscope/UI;->dark:Z

    if-eqz v4, :cond_7

    const v4, 0x33ffffff

    goto :goto_7

    :cond_7
    const/high16 v4, 0x22000000

    :goto_7
    invoke-static {v4, v11, v9}, Lcom/jo0sef/netscope/UI;->round(IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-static {}, Lcom/jo0sef/netscope/UI;->fg()I

    move-result v4

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 v14, -0x1

    .line 653
    invoke-static {v2}, Lcom/jo0sef/netscope/UI;->dp(F)I

    move-result v15

    const/16 v16, 0x0

    const/16 v17, 0x8

    const/16 v18, 0x0

    const/16 v19, 0x0

    invoke-static/range {v14 .. v19}, Lcom/jo0sef/netscope/UI;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v15, -0x2

    const/16 v17, 0x0

    const/16 v19, 0xc

    .line 654
    invoke-static/range {v14 .. v19}, Lcom/jo0sef/netscope/UI;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v7, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 655
    invoke-static/range {p0 .. p0}, Lcom/jo0sef/netscope/UI;->card(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    const-string v1, "Developer"

    .line 656
    invoke-static {}, Lcom/jo0sef/netscope/UI;->fg2()I

    move-result v2

    invoke-static {v6, v1, v3, v11, v2}, Lcom/jo0sef/netscope/UI;->text(Landroid/content/Context;Ljava/lang/String;FZI)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/high16 v1, 0x41a00000    # 20.0f

    .line 657
    invoke-static {}, Lcom/jo0sef/netscope/UI;->fg()I

    move-result v2

    const-string v3, "Youssef elbaheriy"

    invoke-static {v6, v3, v1, v10, v2}, Lcom/jo0sef/netscope/UI;->text(Landroid/content/Context;Ljava/lang/String;FZI)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 658
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const-string v2, "Instagram"

    const-string v3, "WhatsApp"

    const-string v4, "Facebook"

    .line 659
    filled-new-array {v4, v2, v3}, [Ljava/lang/String;

    move-result-object v2

    move v3, v11

    :goto_8
    const/4 v4, 0x3

    if-ge v3, v4, :cond_a

    .line 662
    aget-object v4, v2, v3

    new-instance v5, Lcom/jo0sef/netscope/MainActivity$$ExternalSyntheticLambda27;

    invoke-direct {v5, v6, v3}, Lcom/jo0sef/netscope/MainActivity$$ExternalSyntheticLambda27;-><init>(Lcom/jo0sef/netscope/MainActivity;I)V

    invoke-static {v6, v4, v5}, Lcom/jo0sef/netscope/UI;->button(Landroid/content/Context;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v4

    const/high16 v5, 0x41600000    # 14.0f

    .line 667
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 v14, 0x0

    const/high16 v5, 0x42300000    # 44.0f

    .line 668
    invoke-static {v5}, Lcom/jo0sef/netscope/UI;->dp(F)I

    move-result v15

    const/4 v5, 0x4

    if-nez v3, :cond_8

    move/from16 v16, v11

    goto :goto_9

    :cond_8
    move/from16 v16, v5

    :goto_9
    const/16 v17, 0x0

    if-ne v3, v12, :cond_9

    move/from16 v18, v11

    goto :goto_a

    :cond_9
    move/from16 v18, v5

    :goto_a
    const/16 v19, 0x0

    invoke-static/range {v14 .. v19}, Lcom/jo0sef/netscope/UI;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v1, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 669
    invoke-virtual {v4}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v4

    check-cast v4, Landroid/widget/LinearLayout$LayoutParams;

    iput v13, v4, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    add-int/lit8 v3, v3, 0x1

    goto :goto_8

    :cond_a
    const/4 v14, -0x1

    const/4 v15, -0x2

    const/16 v16, 0x0

    const/16 v17, 0xc

    const/16 v18, 0x0

    const/16 v19, 0x0

    .line 671
    invoke-static/range {v14 .. v19}, Lcom/jo0sef/netscope/UI;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v12, -0x1

    const/4 v13, -0x2

    const/4 v14, 0x0

    const/4 v15, 0x0

    .line 672
    invoke-static/range {v12 .. v17}, Lcom/jo0sef/netscope/UI;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v7, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 673
    new-instance v0, Lcom/jo0sef/netscope/MainActivity$$ExternalSyntheticLambda28;

    invoke-direct {v0, v6}, Lcom/jo0sef/netscope/MainActivity$$ExternalSyntheticLambda28;-><init>(Lcom/jo0sef/netscope/MainActivity;)V

    const-string v1, "Clear history and names"

    invoke-static {v6, v1, v0}, Lcom/jo0sef/netscope/UI;->button(Landroid/content/Context;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v0

    const v1, -0xbac6

    .line 678
    invoke-static {v1, v11, v9}, Lcom/jo0sef/netscope/UI;->round(IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/4 v8, -0x1

    const/high16 v1, 0x42400000    # 48.0f

    .line 679
    invoke-static {v1}, Lcom/jo0sef/netscope/UI;->dp(F)I

    move-result v9

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    invoke-static/range {v8 .. v13}, Lcom/jo0sef/netscope/UI;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v7, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 680
    invoke-virtual {v6, v7}, Lcom/jo0sef/netscope/MainActivity;->scroll(Landroid/widget/LinearLayout;)Landroid/widget/ScrollView;

    move-result-object v0

    return-object v0
.end method

.method share(Ljava/lang/String;)V
    .locals 2

    .line 149
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.SEND"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "text/plain"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "android.intent.extra.TEXT"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string p1, "Share"

    .line 150
    invoke-static {p1}, Lcom/jo0sef/netscope/I18n;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/jo0sef/netscope/MainActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method shareDevices()V
    .locals 10

    .line 231
    new-instance v0, Ljava/lang/StringBuilder;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "NetScope scan: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/jo0sef/netscope/MainActivity;->devices:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " devices\n\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 232
    iget-object v1, p0, Lcom/jo0sef/netscope/MainActivity;->devices:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/jo0sef/netscope/Net$Dev;

    invoke-virtual {v2}, Lcom/jo0sef/netscope/Net$Dev;->ipStr()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "  |  "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p0}, Lcom/jo0sef/netscope/Net$Dev;->title(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Lcom/jo0sef/netscope/Net$Dev;->kind()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/jo0sef/netscope/I18n;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v2, Lcom/jo0sef/netscope/Net$Dev;->mac:Ljava/lang/String;

    const-string v5, ""

    if-eqz v4, :cond_0

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v6, v2, Lcom/jo0sef/netscope/Net$Dev;->mac:Ljava/lang/String;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    goto :goto_1

    :cond_0
    move-object v4, v5

    :goto_1
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v6, v2, Lcom/jo0sef/netscope/Net$Dev;->ping:D

    const-wide/16 v8, 0x0

    cmpl-double v4, v6, v8

    if-ltz v4, :cond_1

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v2, v2, Lcom/jo0sef/netscope/Net$Dev;->ping:D

    invoke-static {v2, v3}, Ljava/lang/Math;->round(D)J

    move-result-wide v2

    invoke-virtual {v4, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, " ms"

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    :cond_1
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 233
    :cond_2
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/jo0sef/netscope/MainActivity;->share(Ljava/lang/String;)V

    return-void
.end method

.method shareResult()V
    .locals 7

    .line 491
    :try_start_0
    new-instance v0, Lorg/json/JSONArray;

    iget-object v1, p0, Lcom/jo0sef/netscope/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v2, "speedHistory"

    const-string v3, "[]"

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 492
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-nez v1, :cond_0

    return-void

    :cond_0
    const/4 v1, 0x0

    .line 493
    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v0

    .line 494
    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v3, "NetScope speed test\nDownload: %.1f Mbps\nUpload: %.1f Mbps\nPing: %.0f ms  Jitter: %.1f ms"

    const/4 v4, 0x4

    new-array v4, v4, [Ljava/lang/Object;

    const-string v5, "down"

    invoke-virtual {v0, v5}, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v5

    aput-object v5, v4, v1

    const-string v1, "up"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v1

    const/4 v5, 0x1

    aput-object v1, v4, v5

    const-string v1, "ping"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v1

    const/4 v5, 0x2

    aput-object v1, v4, v5

    const-string v1, "jitter"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    const/4 v1, 0x3

    aput-object v0, v4, v1

    invoke-static {v2, v3, v4}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/jo0sef/netscope/MainActivity;->share(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method showHistory()V
    .locals 13

    const-string v0, "No tests yet."

    .line 477
    :try_start_0
    new-instance v1, Lorg/json/JSONArray;

    iget-object v2, p0, Lcom/jo0sef/netscope/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v3, "speedHistory"

    const-string v4, "[]"

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 478
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-nez v2, :cond_0

    iget-object v1, p0, Lcom/jo0sef/netscope/MainActivity;->hist:Landroid/widget/TextView;

    invoke-static {v0}, Lcom/jo0sef/netscope/I18n;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    .line 479
    :cond_0
    new-instance v2, Ljava/text/SimpleDateFormat;

    const-string v3, "d MMM HH:mm"

    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v2, v3, v4}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 480
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v4, 0x0

    move v5, v4

    .line 481
    :goto_0
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v6

    if-ge v5, v6, :cond_1

    .line 482
    invoke-virtual {v1, v5}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    .line 483
    sget-object v7, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v8, "%s   \u2193 %.1f   \u2191 %.1f   %.0f ms\n"

    const/4 v9, 0x4

    new-array v9, v9, [Ljava/lang/Object;

    new-instance v10, Ljava/util/Date;

    const-string v11, "ts"

    invoke-virtual {v6, v11}, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J

    move-result-wide v11

    invoke-direct {v10, v11, v12}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v2, v10}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v10

    aput-object v10, v9, v4

    const-string v10, "down"

    invoke-virtual {v6, v10}, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D

    move-result-wide v10

    invoke-static {v10, v11}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v10

    const/4 v11, 0x1

    aput-object v10, v9, v11

    const-string v10, "up"

    invoke-virtual {v6, v10}, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D

    move-result-wide v10

    invoke-static {v10, v11}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v10

    const/4 v11, 0x2

    aput-object v10, v9, v11

    const-string v10, "ping"

    invoke-virtual {v6, v10}, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D

    move-result-wide v10

    invoke-static {v10, v11}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v6

    const/4 v10, 0x3

    aput-object v6, v9, v10

    invoke-static {v7, v8, v9}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 485
    :cond_1
    iget-object v1, p0, Lcom/jo0sef/netscope/MainActivity;->hist:Landroid/widget/TextView;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 486
    iget-object v1, p0, Lcom/jo0sef/netscope/MainActivity;->hist:Landroid/widget/TextView;

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setLayoutDirection(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    .line 487
    :catch_0
    iget-object v1, p0, Lcom/jo0sef/netscope/MainActivity;->hist:Landroid/widget/TextView;

    invoke-static {v0}, Lcom/jo0sef/netscope/I18n;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_1
    return-void
.end method

.method speedPage()Landroid/view/View;
    .locals 13

    .line 395
    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 396
    invoke-virtual {p0}, Lcom/jo0sef/netscope/MainActivity;->col()Landroid/widget/LinearLayout;

    move-result-object v1

    const-string v2, "Speed Test"

    .line 397
    invoke-virtual {p0, v2}, Lcom/jo0sef/netscope/MainActivity;->title(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 398
    invoke-static {p0}, Lcom/jo0sef/netscope/UI;->card(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v2

    .line 399
    new-instance v3, Lcom/jo0sef/netscope/UI$Gauge;

    invoke-direct {v3, p0}, Lcom/jo0sef/netscope/UI$Gauge;-><init>(Landroid/content/Context;)V

    iput-object v3, p0, Lcom/jo0sef/netscope/MainActivity;->gauge:Lcom/jo0sef/netscope/UI$Gauge;

    const-wide/16 v4, 0x0

    const-string v6, "Ready"

    invoke-virtual {v3, v4, v5, v6}, Lcom/jo0sef/netscope/UI$Gauge;->set(DLjava/lang/String;)V

    .line 400
    iget-object v3, p0, Lcom/jo0sef/netscope/MainActivity;->gauge:Lcom/jo0sef/netscope/UI$Gauge;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x437a0000    # 250.0f

    invoke-static {v5}, Lcom/jo0sef/netscope/UI;->dp(F)I

    move-result v5

    const/4 v6, -0x1

    invoke-direct {v4, v6, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 401
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 402
    new-instance v2, Lcom/jo0sef/netscope/MainActivity$$ExternalSyntheticLambda32;

    invoke-direct {v2, p0}, Lcom/jo0sef/netscope/MainActivity$$ExternalSyntheticLambda32;-><init>(Lcom/jo0sef/netscope/MainActivity;)V

    const-string v3, "Start test"

    invoke-static {p0, v3, v2}, Lcom/jo0sef/netscope/UI;->button(Landroid/content/Context;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, p0, Lcom/jo0sef/netscope/MainActivity;->speedBtn:Landroid/widget/TextView;

    const/4 v3, -0x1

    const/high16 v4, 0x42480000    # 50.0f

    .line 403
    invoke-static {v4}, Lcom/jo0sef/netscope/UI;->dp(F)I

    move-result v4

    const/4 v5, 0x0

    const/16 v6, 0xe

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-static/range {v3 .. v8}, Lcom/jo0sef/netscope/UI;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 404
    invoke-virtual {p0}, Lcom/jo0sef/netscope/MainActivity;->stat()Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, p0, Lcom/jo0sef/netscope/MainActivity;->sPing:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/jo0sef/netscope/MainActivity;->stat()Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, p0, Lcom/jo0sef/netscope/MainActivity;->sJit:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/jo0sef/netscope/MainActivity;->stat()Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, p0, Lcom/jo0sef/netscope/MainActivity;->sDl:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/jo0sef/netscope/MainActivity;->stat()Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, p0, Lcom/jo0sef/netscope/MainActivity;->sUl:Landroid/widget/TextView;

    .line 405
    iget-object v2, p0, Lcom/jo0sef/netscope/MainActivity;->sPing:Landroid/widget/TextView;

    const-string v3, "JITTER (ms)"

    iget-object v4, p0, Lcom/jo0sef/netscope/MainActivity;->sJit:Landroid/widget/TextView;

    const-string v5, "PING (ms)"

    invoke-virtual {p0, v5, v2, v3, v4}, Lcom/jo0sef/netscope/MainActivity;->statRow(Ljava/lang/String;Landroid/widget/TextView;Ljava/lang/String;Landroid/widget/TextView;)Landroid/view/View;

    move-result-object v2

    const/4 v3, -0x1

    const/4 v4, -0x2

    const/4 v5, 0x0

    invoke-static/range {v3 .. v8}, Lcom/jo0sef/netscope/UI;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 406
    iget-object v2, p0, Lcom/jo0sef/netscope/MainActivity;->sDl:Landroid/widget/TextView;

    const-string v3, "UPLOAD (Mbps)"

    iget-object v4, p0, Lcom/jo0sef/netscope/MainActivity;->sUl:Landroid/widget/TextView;

    const-string v5, "DOWNLOAD (Mbps)"

    invoke-virtual {p0, v5, v2, v3, v4}, Lcom/jo0sef/netscope/MainActivity;->statRow(Ljava/lang/String;Landroid/widget/TextView;Ljava/lang/String;Landroid/widget/TextView;)Landroid/view/View;

    move-result-object v2

    const/4 v3, -0x1

    const/4 v4, -0x2

    const/4 v5, 0x0

    const/16 v6, 0xc

    invoke-static/range {v3 .. v8}, Lcom/jo0sef/netscope/UI;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 407
    invoke-static {p0}, Lcom/jo0sef/netscope/UI;->card(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v2

    .line 408
    invoke-static {}, Lcom/jo0sef/netscope/UI;->fg()I

    move-result v3

    const-string v4, "History"

    const/high16 v5, 0x41800000    # 16.0f

    const/4 v6, 0x1

    invoke-static {p0, v4, v5, v6, v3}, Lcom/jo0sef/netscope/UI;->text(Landroid/content/Context;Ljava/lang/String;FZI)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/4 v3, 0x0

    .line 409
    invoke-static {}, Lcom/jo0sef/netscope/UI;->fg2()I

    move-result v4

    const-string v5, ""

    const/high16 v7, 0x41500000    # 13.0f

    invoke-static {p0, v5, v7, v3, v4}, Lcom/jo0sef/netscope/UI;->text(Landroid/content/Context;Ljava/lang/String;FZI)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, p0, Lcom/jo0sef/netscope/MainActivity;->hist:Landroid/widget/TextView;

    const/4 v7, -0x1

    const/4 v8, -0x2

    const/4 v9, 0x0

    const/16 v10, 0x8

    const/4 v11, 0x0

    const/4 v12, 0x0

    .line 410
    invoke-static/range {v7 .. v12}, Lcom/jo0sef/netscope/UI;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/16 v10, 0xc

    .line 411
    invoke-static/range {v7 .. v12}, Lcom/jo0sef/netscope/UI;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 412
    invoke-virtual {p0}, Lcom/jo0sef/netscope/MainActivity;->showHistory()V

    .line 413
    invoke-virtual {p0, v1}, Lcom/jo0sef/netscope/MainActivity;->scroll(Landroid/widget/LinearLayout;)Landroid/widget/ScrollView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    const/high16 v1, 0x41b00000    # 22.0f

    .line 414
    sget v2, Lcom/jo0sef/netscope/UI;->accent:I

    const-string v3, "\u21ea"

    invoke-static {p0, v3, v1, v6, v2}, Lcom/jo0sef/netscope/UI;->text(Landroid/content/Context;Ljava/lang/String;FZI)Landroid/widget/TextView;

    move-result-object v1

    const/high16 v2, 0x41600000    # 14.0f

    .line 415
    invoke-static {v2}, Lcom/jo0sef/netscope/UI;->dp(F)I

    move-result v3

    const/high16 v4, 0x41200000    # 10.0f

    invoke-static {v4}, Lcom/jo0sef/netscope/UI;->dp(F)I

    move-result v5

    invoke-static {v2}, Lcom/jo0sef/netscope/UI;->dp(F)I

    move-result v2

    invoke-static {v4}, Lcom/jo0sef/netscope/UI;->dp(F)I

    move-result v6

    invoke-virtual {v1, v3, v5, v2, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 416
    new-instance v2, Lcom/jo0sef/netscope/MainActivity$$ExternalSyntheticLambda33;

    invoke-direct {v2, p0}, Lcom/jo0sef/netscope/MainActivity$$ExternalSyntheticLambda33;-><init>(Lcom/jo0sef/netscope/MainActivity;)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 417
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v3, -0x2

    const v5, 0x800035

    invoke-direct {v2, v3, v3, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 418
    invoke-static {v4}, Lcom/jo0sef/netscope/UI;->dp(F)I

    move-result v3

    iput v3, v2, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    const/high16 v3, 0x41000000    # 8.0f

    invoke-static {v3}, Lcom/jo0sef/netscope/UI;->dp(F)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/widget/FrameLayout$LayoutParams;->setMarginEnd(I)V

    .line 419
    invoke-virtual {v0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method ssid()Ljava/lang/String;
    .locals 4

    const/4 v0, 0x0

    :try_start_0
    const-string v1, "android.permission.ACCESS_FINE_LOCATION"

    .line 177
    invoke-virtual {p0, v1}, Lcom/jo0sef/netscope/MainActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v1

    if-eqz v1, :cond_0

    return-object v0

    .line 178
    :cond_0
    invoke-virtual {p0}, Lcom/jo0sef/netscope/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "wifi"

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/WifiManager;

    .line 179
    invoke-virtual {v1}, Landroid/net/wifi/WifiManager;->getConnectionInfo()Landroid/net/wifi/WifiInfo;

    move-result-object v1

    if-nez v1, :cond_1

    move-object v1, v0

    goto :goto_0

    .line 180
    :cond_1
    invoke-virtual {v1}, Landroid/net/wifi/WifiInfo;->getSSID()Ljava/lang/String;

    move-result-object v1

    :goto_0
    if-eqz v1, :cond_3

    const-string v2, "<unknown ssid>"

    .line 181
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    goto :goto_1

    :cond_2
    const-string v2, "\""

    const-string v3, ""

    .line 182
    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_3
    :goto_1
    return-object v0
.end method

.method startScan()V
    .locals 4

    .line 237
    iget-boolean v0, p0, Lcom/jo0sef/netscope/MainActivity;->scanning:Z

    if-eqz v0, :cond_0

    return-void

    .line 238
    :cond_0
    invoke-virtual {p0}, Lcom/jo0sef/netscope/MainActivity;->updateNet()V

    const/4 v0, 0x1

    .line 239
    iput-boolean v0, p0, Lcom/jo0sef/netscope/MainActivity;->scanning:Z

    iget-object v0, p0, Lcom/jo0sef/netscope/MainActivity;->devices:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    invoke-virtual {p0}, Lcom/jo0sef/netscope/MainActivity;->rebuildList()V

    .line 240
    iget-object v0, p0, Lcom/jo0sef/netscope/MainActivity;->devCount:Landroid/widget/TextView;

    const-string v1, "0"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 241
    iget-object v0, p0, Lcom/jo0sef/netscope/MainActivity;->scanBtn:Landroid/widget/TextView;

    const-string v1, "Scanning\u2026"

    invoke-static {v1}, Lcom/jo0sef/netscope/I18n;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/jo0sef/netscope/MainActivity;->scanBtn:Landroid/widget/TextView;

    const v1, 0x3f19999a    # 0.6f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setAlpha(F)V

    .line 242
    iget-object v0, p0, Lcom/jo0sef/netscope/MainActivity;->prog:Landroid/widget/ProgressBar;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setProgress(I)V

    iget-object v0, p0, Lcom/jo0sef/netscope/MainActivity;->prog:Landroid/widget/ProgressBar;

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 243
    iget-object v0, p0, Lcom/jo0sef/netscope/MainActivity;->bonjour:Lcom/jo0sef/netscope/Net$Bonjour;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/jo0sef/netscope/Net$Bonjour;->stop()V

    .line 244
    :cond_1
    new-instance v0, Lcom/jo0sef/netscope/Net$Bonjour;

    invoke-direct {v0}, Lcom/jo0sef/netscope/Net$Bonjour;-><init>()V

    iput-object v0, p0, Lcom/jo0sef/netscope/MainActivity;->bonjour:Lcom/jo0sef/netscope/Net$Bonjour;

    invoke-virtual {v0, p0}, Lcom/jo0sef/netscope/Net$Bonjour;->start(Landroid/content/Context;)V

    .line 245
    new-instance v0, Ljava/util/HashSet;

    iget-object v1, p0, Lcom/jo0sef/netscope/MainActivity;->prefs:Landroid/content/SharedPreferences;

    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    const-string v3, "knownIPs"

    invoke-interface {v1, v3, v2}, Landroid/content/SharedPreferences;->getStringSet(Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 246
    iget-object v1, p0, Lcom/jo0sef/netscope/MainActivity;->bonjour:Lcom/jo0sef/netscope/Net$Bonjour;

    new-instance v2, Lcom/jo0sef/netscope/MainActivity$1;

    invoke-direct {v2, p0, v0}, Lcom/jo0sef/netscope/MainActivity$1;-><init>(Lcom/jo0sef/netscope/MainActivity;Ljava/util/Set;)V

    invoke-static {p0, v1, v2}, Lcom/jo0sef/netscope/Net;->scan(Landroid/content/Context;Lcom/jo0sef/netscope/Net$Bonjour;Lcom/jo0sef/netscope/Net$Listener;)V

    return-void
.end method

.method startSpeed()V
    .locals 4

    .line 436
    iget-object v0, p0, Lcom/jo0sef/netscope/MainActivity;->speed:Lcom/jo0sef/netscope/Speed;

    if-eqz v0, :cond_0

    iget-boolean v0, v0, Lcom/jo0sef/netscope/Speed;->running:Z

    if-eqz v0, :cond_0

    return-void

    .line 437
    :cond_0
    iget-object v0, p0, Lcom/jo0sef/netscope/MainActivity;->sPing:Landroid/widget/TextView;

    const-string v1, "\u2014"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/jo0sef/netscope/MainActivity;->sJit:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/jo0sef/netscope/MainActivity;->sDl:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/jo0sef/netscope/MainActivity;->sUl:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 438
    iget-object v0, p0, Lcom/jo0sef/netscope/MainActivity;->gauge:Lcom/jo0sef/netscope/UI$Gauge;

    const-wide/16 v1, 0x0

    const-string v3, "Ready"

    invoke-virtual {v0, v1, v2, v3}, Lcom/jo0sef/netscope/UI$Gauge;->set(DLjava/lang/String;)V

    .line 439
    iget-object v0, p0, Lcom/jo0sef/netscope/MainActivity;->speedBtn:Landroid/widget/TextView;

    const-string v1, "Testing\u2026"

    invoke-static {v1}, Lcom/jo0sef/netscope/I18n;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/jo0sef/netscope/MainActivity;->speedBtn:Landroid/widget/TextView;

    const/high16 v1, 0x3f000000    # 0.5f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setAlpha(F)V

    .line 440
    invoke-virtual {p0}, Lcom/jo0sef/netscope/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0x80

    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    const-string v0, "Ping"

    .line 441
    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    .line 442
    new-instance v1, Lcom/jo0sef/netscope/Speed;

    new-instance v2, Lcom/jo0sef/netscope/MainActivity$2;

    invoke-direct {v2, p0, v0}, Lcom/jo0sef/netscope/MainActivity$2;-><init>(Lcom/jo0sef/netscope/MainActivity;[Ljava/lang/String;)V

    invoke-direct {v1, v2}, Lcom/jo0sef/netscope/Speed;-><init>(Lcom/jo0sef/netscope/Speed$CB;)V

    iput-object v1, p0, Lcom/jo0sef/netscope/MainActivity;->speed:Lcom/jo0sef/netscope/Speed;

    .line 468
    invoke-virtual {v1}, Lcom/jo0sef/netscope/Speed;->start()V

    return-void
.end method

.method stat()Landroid/widget/TextView;
    .locals 4

    const/4 v0, 0x1

    .line 422
    invoke-static {}, Lcom/jo0sef/netscope/UI;->fg()I

    move-result v1

    const-string v2, "\u2014"

    const/high16 v3, 0x41b00000    # 22.0f

    invoke-static {p0, v2, v3, v0, v1}, Lcom/jo0sef/netscope/UI;->text(Landroid/content/Context;Ljava/lang/String;FZI)Landroid/widget/TextView;

    move-result-object v0

    return-object v0
.end method

.method statRow(Ljava/lang/String;Landroid/widget/TextView;Ljava/lang/String;Landroid/widget/TextView;)Landroid/view/View;
    .locals 11

    .line 424
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    const/4 v3, 0x2

    if-ge v2, v3, :cond_4

    .line 426
    invoke-static {p0}, Lcom/jo0sef/netscope/UI;->card(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v3

    if-nez v2, :cond_0

    move-object v4, p1

    goto :goto_1

    :cond_0
    move-object v4, p3

    :goto_1
    const/high16 v5, 0x41400000    # 12.0f

    .line 427
    invoke-static {}, Lcom/jo0sef/netscope/UI;->fg2()I

    move-result v6

    const/4 v7, 0x1

    invoke-static {p0, v4, v5, v7, v6}, Lcom/jo0sef/netscope/UI;->text(Landroid/content/Context;Ljava/lang/String;FZI)Landroid/widget/TextView;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    if-nez v2, :cond_1

    move-object v4, p2

    goto :goto_2

    :cond_1
    move-object v4, p4

    .line 428
    :goto_2
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/4 v5, 0x0

    const/4 v6, -0x2

    const/4 v4, 0x6

    if-nez v2, :cond_2

    move v7, v1

    goto :goto_3

    :cond_2
    move v7, v4

    :goto_3
    const/4 v8, 0x0

    if-nez v2, :cond_3

    move v9, v4

    goto :goto_4

    :cond_3
    move v9, v1

    :goto_4
    const/4 v10, 0x0

    .line 429
    invoke-static/range {v5 .. v10}, Lcom/jo0sef/netscope/UI;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 430
    invoke-virtual {v3}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    check-cast v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x3f800000    # 1.0f

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_4
    return-object v0
.end method

.method streamPing(Ljava/lang/String;ILandroid/widget/TextView;)V
    .locals 2

    .line 382
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/jo0sef/netscope/MainActivity$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p2, p1, p3}, Lcom/jo0sef/netscope/MainActivity$$ExternalSyntheticLambda0;-><init>(Lcom/jo0sef/netscope/MainActivity;ILjava/lang/String;Landroid/widget/TextView;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 390
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method streamPingSync(Ljava/lang/String;ILandroid/widget/TextView;)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 579
    new-instance v0, Ljava/lang/ProcessBuilder;

    const-string v1, "ping"

    const-string v2, "-c"

    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    const-string v4, "-W"

    const-string v5, "2"

    move-object v6, p1

    filled-new-array/range {v1 .. v6}, [Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    const/4 p1, 0x1

    invoke-virtual {v0, p1}, Ljava/lang/ProcessBuilder;->redirectErrorStream(Z)Ljava/lang/ProcessBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object p1

    .line 580
    new-instance p2, Ljava/io/BufferedReader;

    new-instance v0, Ljava/io/InputStreamReader;

    invoke-virtual {p1}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {p2, v0}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 582
    :goto_0
    invoke-virtual {p2}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\n"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p3, v0}, Lcom/jo0sef/netscope/MainActivity;->post(Landroid/widget/TextView;Ljava/lang/String;)V

    goto :goto_0

    .line 583
    :cond_0
    invoke-virtual {p1}, Ljava/lang/Process;->waitFor()I

    return-void
.end method

.method title(Ljava/lang/String;)Landroid/widget/TextView;
    .locals 4

    const/4 v0, 0x1

    .line 143
    invoke-static {}, Lcom/jo0sef/netscope/UI;->fg()I

    move-result v1

    const/high16 v2, 0x42000000    # 32.0f

    invoke-static {p0, p1, v2, v0, v1}, Lcom/jo0sef/netscope/UI;->text(Landroid/content/Context;Ljava/lang/String;FZI)Landroid/widget/TextView;

    move-result-object p1

    const/high16 v0, 0x40800000    # 4.0f

    .line 144
    invoke-static {v0}, Lcom/jo0sef/netscope/UI;->dp(F)I

    move-result v0

    const/high16 v1, 0x41200000    # 10.0f

    invoke-static {v1}, Lcom/jo0sef/netscope/UI;->dp(F)I

    move-result v2

    const/4 v3, 0x0

    invoke-static {v1}, Lcom/jo0sef/netscope/UI;->dp(F)I

    move-result v1

    invoke-virtual {p1, v0, v2, v3, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    return-object p1
.end method

.method toast(Ljava/lang/String;)V
    .locals 1

    .line 147
    invoke-static {p1}, Lcom/jo0sef/netscope/I18n;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method tool(ILjava/lang/String;Landroid/widget/TextView;)V
    .locals 2

    .line 533
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "Enter a host first."

    invoke-static {p1}, Lcom/jo0sef/netscope/I18n;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    :cond_0
    const-string v0, ""

    .line 534
    invoke-virtual {p3, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 535
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/jo0sef/netscope/MainActivity$$ExternalSyntheticLambda10;

    invoke-direct {v1, p0, p1, p2, p3}, Lcom/jo0sef/netscope/MainActivity$$ExternalSyntheticLambda10;-><init>(Lcom/jo0sef/netscope/MainActivity;ILjava/lang/String;Landroid/widget/TextView;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 575
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method toolsPage()Landroid/view/View;
    .locals 17

    move-object/from16 v0, p0

    .line 500
    invoke-virtual/range {p0 .. p0}, Lcom/jo0sef/netscope/MainActivity;->col()Landroid/widget/LinearLayout;

    move-result-object v1

    const-string v2, "Tools"

    .line 501
    invoke-virtual {v0, v2}, Lcom/jo0sef/netscope/MainActivity;->title(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 502
    invoke-static/range {p0 .. p0}, Lcom/jo0sef/netscope/UI;->card(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v2

    .line 503
    new-instance v3, Landroid/widget/EditText;

    invoke-direct {v3, v0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    const-string v4, "Host or IP  (e.g. google.com)"

    .line 504
    invoke-static {v4}, Lcom/jo0sef/netscope/I18n;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 505
    invoke-static {}, Lcom/jo0sef/netscope/UI;->fg3()I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/widget/EditText;->setHintTextColor(I)V

    invoke-static {}, Lcom/jo0sef/netscope/UI;->fg()I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/widget/EditText;->setTextColor(I)V

    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Landroid/widget/EditText;->setSingleLine(Z)V

    const/16 v4, 0x11

    .line 506
    invoke-virtual {v3, v4}, Landroid/widget/EditText;->setInputType(I)V

    const/4 v4, 0x0

    .line 507
    invoke-virtual {v3, v4}, Landroid/widget/EditText;->setLayoutDirection(I)V

    const/4 v5, 0x0

    .line 508
    invoke-virtual {v3, v5}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 509
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 510
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/high16 v2, 0x41500000    # 13.0f

    .line 511
    invoke-static {}, Lcom/jo0sef/netscope/UI;->fg()I

    move-result v5

    const-string v6, "Network tools. Enter a host, then pick a tool."

    invoke-static {v0, v6, v2, v4, v5}, Lcom/jo0sef/netscope/UI;->text(Landroid/content/Context;Ljava/lang/String;FZI)Landroid/widget/TextView;

    move-result-object v2

    .line 512
    sget-object v5, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 513
    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setLayoutDirection(I)V

    const/4 v5, 0x5

    .line 514
    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setTextAlignment(I)V

    .line 515
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const-string v6, "Ports"

    const-string v7, "Trace"

    const-string v8, "Ping"

    const-string v9, "DNS"

    .line 516
    filled-new-array {v8, v9, v6, v7}, [Ljava/lang/String;

    move-result-object v6

    move v7, v4

    :goto_0
    const/high16 v8, 0x42380000    # 46.0f

    const/4 v9, 0x4

    if-ge v7, v9, :cond_2

    .line 519
    aget-object v10, v6, v7

    new-instance v11, Lcom/jo0sef/netscope/MainActivity$$ExternalSyntheticLambda8;

    invoke-direct {v11, v0, v7, v3, v2}, Lcom/jo0sef/netscope/MainActivity$$ExternalSyntheticLambda8;-><init>(Lcom/jo0sef/netscope/MainActivity;ILandroid/widget/EditText;Landroid/widget/TextView;)V

    invoke-static {v0, v10, v11}, Lcom/jo0sef/netscope/UI;->button(Landroid/content/Context;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v10

    const/4 v11, 0x0

    .line 520
    invoke-static {v8}, Lcom/jo0sef/netscope/UI;->dp(F)I

    move-result v12

    if-nez v7, :cond_0

    move v13, v4

    goto :goto_1

    :cond_0
    move v13, v9

    :goto_1
    const/4 v14, 0x0

    const/4 v8, 0x3

    if-ne v7, v8, :cond_1

    move v15, v4

    goto :goto_2

    :cond_1
    move v15, v9

    :goto_2
    const/16 v16, 0x0

    invoke-static/range {v11 .. v16}, Lcom/jo0sef/netscope/UI;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v8

    invoke-virtual {v5, v10, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 521
    invoke-virtual {v10}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v8

    check-cast v8, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v9, 0x3f800000    # 1.0f

    iput v9, v8, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    const/high16 v8, 0x41600000    # 14.0f

    .line 522
    invoke-virtual {v10, v8}, Landroid/widget/TextView;->setTextSize(F)V

    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    :cond_2
    const/4 v9, -0x1

    const/4 v10, -0x2

    const/4 v11, 0x0

    const/16 v12, 0xc

    const/4 v13, 0x0

    const/4 v14, 0x0

    .line 524
    invoke-static/range {v9 .. v14}, Lcom/jo0sef/netscope/UI;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v1, v5, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 525
    new-instance v3, Lcom/jo0sef/netscope/MainActivity$$ExternalSyntheticLambda9;

    invoke-direct {v3, v0, v2}, Lcom/jo0sef/netscope/MainActivity$$ExternalSyntheticLambda9;-><init>(Lcom/jo0sef/netscope/MainActivity;Landroid/widget/TextView;)V

    const-string v4, "My public IP"

    invoke-static {v0, v4, v3}, Lcom/jo0sef/netscope/UI;->button(Landroid/content/Context;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v3

    .line 526
    invoke-static {v8}, Lcom/jo0sef/netscope/UI;->dp(F)I

    move-result v10

    const/16 v12, 0xa

    invoke-static/range {v9 .. v14}, Lcom/jo0sef/netscope/UI;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v1, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 527
    invoke-static/range {p0 .. p0}, Lcom/jo0sef/netscope/UI;->card(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/4 v4, -0x1

    const/4 v5, -0x2

    const/4 v6, 0x0

    const/16 v7, 0xc

    const/4 v8, 0x0

    const/4 v9, 0x0

    .line 528
    invoke-static/range {v4 .. v9}, Lcom/jo0sef/netscope/UI;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v1, v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 529
    invoke-virtual {v0, v1}, Lcom/jo0sef/netscope/MainActivity;->scroll(Landroid/widget/LinearLayout;)Landroid/widget/ScrollView;

    move-result-object v1

    return-object v1
.end method

.method tr(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .line 471
    sget-boolean v0, Lcom/jo0sef/netscope/I18n;->ar:Z

    if-nez v0, :cond_0

    return-object p1

    :cond_0
    const-string v0, "Upload failed: "

    const-string v1, "no server reachable"

    const-string v2, "Download failed: "

    .line 472
    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    :goto_0
    const/4 v2, 0x3

    if-ge v1, v2, :cond_1

    aget-object v2, v0, v1

    invoke-static {v2}, Lcom/jo0sef/netscope/I18n;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v2, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-object p1
.end method

.method updateNet()V
    .locals 6

    .line 223
    iget-object v0, p0, Lcom/jo0sef/netscope/MainActivity;->devNet:Landroid/widget/TextView;

    if-nez v0, :cond_0

    return-void

    .line 224
    :cond_0
    invoke-static {}, Lcom/jo0sef/netscope/Net;->localNet()[J

    move-result-object v0

    .line 225
    invoke-virtual {p0}, Lcom/jo0sef/netscope/MainActivity;->ssid()Ljava/lang/String;

    move-result-object v1

    if-nez v0, :cond_1

    .line 226
    iget-object v0, p0, Lcom/jo0sef/netscope/MainActivity;->devNet:Landroid/widget/TextView;

    const-string v1, "Not connected to Wi-Fi"

    invoke-static {v1}, Lcom/jo0sef/netscope/I18n;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    .line 227
    :cond_1
    iget-object v2, p0, Lcom/jo0sef/netscope/MainActivity;->devNet:Landroid/widget/TextView;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Wi-Fi"

    invoke-static {v4}, Lcom/jo0sef/netscope/I18n;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v1, :cond_2

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, " "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_2
    const-string v1, ""

    :goto_0
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "  \u00b7  "

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "My IP "

    invoke-static {v1}, Lcom/jo0sef/netscope/I18n;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v1, 0x0

    aget-wide v4, v0, v1

    invoke-static {v4, v5}, Lcom/jo0sef/netscope/Net;->ipString(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/"

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v1, 0x1

    aget-wide v4, v0, v1

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
