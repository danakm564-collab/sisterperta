.class public final Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;
.super Ljava/lang/Object;
.source "OtaUpdateDialog.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog$Listener;
    }
.end annotation


# instance fields
.field private final activity:Landroid/app/Activity;

.field private btnPrimary:Landroid/widget/TextView;

.field private btnSecondary:Landroid/widget/TextView;

.field private final dialog:Landroid/app/Dialog;

.field private final forceUpdate:Z

.field private isDownloading:Z

.field private isInstalling:Z

.field private final listener:Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog$Listener;

.field private progressContainer:Landroid/widget/LinearLayout;

.field private progressFill:Landroid/view/View;

.field private progressTrack:Landroid/view/View;

.field private tvPercent:Landroid/widget/TextView;

.field private tvStatus:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/app/Activity;JLcom/unej/sisterforstudent/config/util/OtaUpdateManager$ReleaseInfo;Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog$Listener;)V
    .locals 4

    .line 55
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 47
    iput-boolean v0, p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->isDownloading:Z

    .line 48
    iput-boolean v0, p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->isInstalling:Z

    .line 56
    iput-object p1, p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->activity:Landroid/app/Activity;

    .line 57
    iget-boolean v1, p4, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$ReleaseInfo;->forceUpdate:Z

    iput-boolean v1, p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->forceUpdate:Z

    .line 58
    iput-object p5, p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->listener:Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog$Listener;

    .line 60
    new-instance p5, Landroid/app/Dialog;

    invoke-direct {p5, p1}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    iput-object p5, p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->dialog:Landroid/app/Dialog;

    const/4 v2, 0x1

    .line 61
    invoke-virtual {p5, v2}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    xor-int/lit8 v3, v1, 0x1

    .line 62
    invoke-virtual {p5, v3}, Landroid/app/Dialog;->setCancelable(Z)V

    xor-int/2addr v1, v2

    .line 63
    invoke-virtual {p5, v1}, Landroid/app/Dialog;->setCanceledOnTouchOutside(Z)V

    .line 65
    invoke-direct {p0, p2, p3, p4}, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->buildContentView(JLcom/unej/sisterforstudent/config/util/OtaUpdateManager$ReleaseInfo;)Landroid/view/View;

    move-result-object p2

    .line 66
    invoke-virtual {p5, p2}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 68
    invoke-virtual {p5}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p2

    if-eqz p2, :cond_0

    .line 70
    new-instance p3, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {p3, v0}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {p2, p3}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 71
    invoke-virtual {p2}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object p3

    .line 72
    invoke-virtual {p1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->widthPixels:I

    const/high16 p4, 0x43be0000    # 380.0f

    .line 73
    invoke-direct {p0, p4}, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->dp(F)I

    move-result p4

    int-to-float p1, p1

    const p5, 0x3f666666    # 0.9f

    mul-float p1, p1, p5

    float-to-int p1, p1

    .line 74
    invoke-static {p1, p4}, Ljava/lang/Math;->min(II)I

    move-result p1

    iput p1, p3, Landroid/view/WindowManager$LayoutParams;->width:I

    const/4 p1, -0x2

    .line 75
    iput p1, p3, Landroid/view/WindowManager$LayoutParams;->height:I

    const/16 p1, 0x11

    .line 76
    iput p1, p3, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 77
    invoke-virtual {p2, p3}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    :cond_0
    return-void
.end method

.method static synthetic access$000(Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;)Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog$Listener;
    .locals 0

    .line 27
    iget-object p0, p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->listener:Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog$Listener;

    return-object p0
.end method

.method static synthetic access$100(Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;)Z
    .locals 0

    .line 27
    iget-boolean p0, p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->isDownloading:Z

    return p0
.end method

.method static synthetic access$200(Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;)Z
    .locals 0

    .line 27
    iget-boolean p0, p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->isInstalling:Z

    return p0
.end method

.method static synthetic access$300(Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;)Landroid/view/View;
    .locals 0

    .line 27
    iget-object p0, p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->progressTrack:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$400(Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;)Landroid/view/View;
    .locals 0

    .line 27
    iget-object p0, p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->progressFill:Landroid/view/View;

    return-object p0
.end method

.method private buildContentView(JLcom/unej/sisterforstudent/config/util/OtaUpdateManager$ReleaseInfo;)Landroid/view/View;
    .locals 18

    move-object/from16 v0, p0

    move-wide/from16 v1, p1

    move-object/from16 v3, p3

    .line 83
    new-instance v4, Landroid/widget/LinearLayout;

    iget-object v5, v0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->activity:Landroid/app/Activity;

    invoke-direct {v4, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v5, 0x1

    .line 84
    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v6, 0x41a00000    # 20.0f

    .line 85
    invoke-direct {v0, v6}, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->dp(F)I

    move-result v7

    invoke-direct {v0, v6}, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->dp(F)I

    move-result v8

    invoke-direct {v0, v6}, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->dp(F)I

    move-result v9

    const/high16 v10, 0x41900000    # 18.0f

    invoke-direct {v0, v10}, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->dp(F)I

    move-result v11

    invoke-virtual {v4, v7, v8, v9, v11}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const v7, 0x3f99999a    # 1.2f

    .line 86
    invoke-direct {v0, v7}, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->dp(F)I

    move-result v7

    invoke-direct {v0, v6}, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->dp(F)I

    move-result v6

    int-to-float v6, v6

    const v8, -0xe9d2d9

    const v9, -0xd1a7b5

    invoke-direct {v0, v8, v9, v7, v6}, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->makeRoundedRect(IIIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v6

    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 89
    new-instance v6, Landroid/widget/LinearLayout;

    iget-object v7, v0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->activity:Landroid/app/Activity;

    invoke-direct {v6, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v7, 0x0

    .line 90
    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v8, 0x10

    .line 91
    invoke-virtual {v6, v8}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 93
    iget-object v9, v0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->activity:Landroid/app/Activity;

    invoke-virtual {v9}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v9

    iget-object v11, v0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->activity:Landroid/app/Activity;

    invoke-virtual {v11}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v11

    const-string v12, "ic_header_login"

    const-string v13, "drawable"

    invoke-virtual {v9, v12, v13, v11}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v9

    if-nez v9, :cond_0

    .line 95
    iget-object v9, v0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->activity:Landroid/app/Activity;

    invoke-virtual {v9}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v9

    iget-object v11, v0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->activity:Landroid/app/Activity;

    invoke-virtual {v11}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v11

    const-string v12, "ic_launcher_round"

    const-string v13, "mipmap"

    invoke-virtual {v9, v12, v13, v11}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v9

    :cond_0
    const/high16 v11, 0x42300000    # 44.0f

    const/high16 v12, 0x41400000    # 12.0f

    if-eqz v9, :cond_1

    .line 98
    new-instance v13, Landroid/widget/ImageView;

    iget-object v14, v0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->activity:Landroid/app/Activity;

    invoke-direct {v13, v14}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 99
    new-instance v14, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v11}, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->dp(F)I

    move-result v15

    invoke-direct {v0, v11}, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->dp(F)I

    move-result v10

    invoke-direct {v14, v15, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 100
    invoke-direct {v0, v12}, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->dp(F)I

    move-result v10

    iput v10, v14, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 101
    invoke-virtual {v13, v14}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 102
    sget-object v10, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v13, v10}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 103
    invoke-virtual {v13, v9}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 104
    invoke-virtual {v6, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 107
    :cond_1
    new-instance v9, Landroid/widget/LinearLayout;

    iget-object v10, v0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->activity:Landroid/app/Activity;

    invoke-direct {v9, v10}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 108
    invoke-virtual {v9, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 109
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v13, -0x2

    const/high16 v14, 0x3f800000    # 1.0f

    invoke-direct {v10, v7, v13, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 111
    new-instance v10, Landroid/widget/TextView;

    iget-object v15, v0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->activity:Landroid/app/Activity;

    invoke-direct {v10, v15}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 112
    const-string v15, "Pembaruan Tersedia"

    invoke-virtual {v10, v15}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v15, -0xd0f18

    .line 113
    invoke-virtual {v10, v15}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v15, 0x41880000    # 17.0f

    const/4 v11, 0x2

    .line 114
    invoke-virtual {v10, v11, v15}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 115
    sget-object v15, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v10, v15}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 116
    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 118
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    .line 119
    iget-object v15, v3, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$ReleaseInfo;->versionName:Ljava/lang/String;

    const-string v8, " \u2192 v"

    if-eqz v15, :cond_2

    iget-object v15, v3, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$ReleaseInfo;->versionName:Ljava/lang/String;

    invoke-virtual {v15}, Ljava/lang/String;->length()I

    move-result v15

    if-lez v15, :cond_2

    .line 120
    iget-object v15, v3, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$ReleaseInfo;->versionName:Ljava/lang/String;

    invoke-virtual {v10, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v15, " (v"

    invoke-virtual {v10, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, v3, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$ReleaseInfo;->versionCode:J

    invoke-virtual {v10, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v10, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 122
    :cond_2
    const-string v15, "v"

    invoke-virtual {v10, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, v3, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$ReleaseInfo;->versionCode:J

    invoke-virtual {v10, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 124
    :goto_0
    iget-wide v1, v3, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$ReleaseInfo;->apkSize:J

    const-wide/16 v16, 0x0

    cmp-long v8, v1, v16

    if-lez v8, :cond_3

    .line 125
    const-string v1, "  \u2022  "

    invoke-virtual {v10, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, v3, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$ReleaseInfo;->apkSize:J

    invoke-static {v1, v2}, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager;->formatSize(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v10, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 127
    :cond_3
    new-instance v1, Landroid/widget/TextView;

    iget-object v2, v0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->activity:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 128
    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v2, -0x1f4372

    .line 129
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v8, 0x41480000    # 12.5f

    .line 130
    invoke-virtual {v1, v11, v8}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 131
    sget-object v10, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v1, v10}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 132
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v10, v13, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v15, 0x40000000    # 2.0f

    .line 134
    invoke-direct {v0, v15}, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->dp(F)I

    move-result v15

    iput v15, v10, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 135
    invoke-virtual {v1, v10}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 136
    invoke-virtual {v9, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 138
    invoke-virtual {v6, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 139
    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 142
    new-instance v1, Landroid/view/View;

    iget-object v6, v0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->activity:Landroid/app/Activity;

    invoke-direct {v1, v6}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 143
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v14}, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->dp(F)I

    move-result v9

    const/4 v10, -0x1

    invoke-direct {v6, v10, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v9, 0x41600000    # 14.0f

    .line 144
    invoke-direct {v0, v9}, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->dp(F)I

    move-result v15

    iput v15, v6, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 145
    invoke-direct {v0, v12}, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->dp(F)I

    move-result v15

    iput v15, v6, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 146
    invoke-virtual {v1, v6}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const v6, -0xdcbdc7

    .line 147
    invoke-virtual {v1, v6}, Landroid/view/View;->setBackgroundColor(I)V

    .line 148
    invoke-virtual {v4, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 151
    new-instance v1, Landroid/widget/TextView;

    iget-object v15, v0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->activity:Landroid/app/Activity;

    invoke-direct {v1, v15}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 152
    const-string v15, "Daftar Perubahan"

    invoke-virtual {v1, v15}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v15, -0x5c424d

    .line 153
    invoke-virtual {v1, v15}, Landroid/widget/TextView;->setTextColor(I)V

    .line 154
    invoke-virtual {v1, v11, v8}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 155
    sget-object v6, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 156
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v13, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v2, 0x40c00000    # 6.0f

    .line 158
    invoke-direct {v0, v2}, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->dp(F)I

    move-result v2

    iput v2, v6, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 159
    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 160
    invoke-virtual {v4, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 163
    new-instance v1, Landroid/widget/ScrollView;

    iget-object v2, v0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->activity:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 164
    invoke-direct {v0, v14}, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->dp(F)I

    move-result v2

    invoke-direct {v0, v12}, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->dp(F)I

    move-result v6

    int-to-float v6, v6

    const v8, -0xefdde3

    const v15, -0xdfc2cc

    invoke-direct {v0, v8, v15, v2, v6}, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->makeRoundedRect(IIIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/ScrollView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 165
    invoke-direct {v0, v12}, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->dp(F)I

    move-result v2

    const/high16 v6, 0x41200000    # 10.0f

    invoke-direct {v0, v6}, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->dp(F)I

    move-result v8

    invoke-direct {v0, v12}, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->dp(F)I

    move-result v12

    invoke-direct {v0, v6}, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->dp(F)I

    move-result v15

    invoke-virtual {v1, v2, v8, v12, v15}, Landroid/widget/ScrollView;->setPadding(IIII)V

    .line 166
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v10, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 168
    invoke-direct {v0, v9}, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->dp(F)I

    move-result v8

    iput v8, v2, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 169
    invoke-virtual {v1, v2}, Landroid/widget/ScrollView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 171
    new-instance v2, Landroid/widget/TextView;

    iget-object v8, v0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->activity:Landroid/app/Activity;

    invoke-direct {v2, v8}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 172
    invoke-virtual/range {p3 .. p3}, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$ReleaseInfo;->formatChangelog()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v3, -0x13151e

    .line 173
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v3, 0x41580000    # 13.5f

    .line 174
    invoke-virtual {v2, v11, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    const/high16 v3, 0x40400000    # 3.0f

    .line 175
    invoke-direct {v0, v3}, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->dp(F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v2, v3, v14}, Landroid/widget/TextView;->setLineSpacing(FF)V

    const/16 v3, 0xe

    .line 176
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 177
    invoke-virtual {v1, v2}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 178
    invoke-virtual {v4, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 181
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v2, v0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->activity:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v1, v0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->progressContainer:Landroid/widget/LinearLayout;

    .line 182
    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 183
    iget-object v1, v0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->progressContainer:Landroid/widget/LinearLayout;

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 184
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v10, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 186
    invoke-direct {v0, v9}, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->dp(F)I

    move-result v3

    iput v3, v1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 187
    iget-object v3, v0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->progressContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 189
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v3, v0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->activity:Landroid/app/Activity;

    invoke-direct {v1, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 190
    invoke-virtual {v1, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v3, 0x10

    .line 191
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 193
    new-instance v3, Landroid/widget/TextView;

    iget-object v5, v0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->activity:Landroid/app/Activity;

    invoke-direct {v3, v5}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v3, v0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->tvStatus:Landroid/widget/TextView;

    .line 194
    const-string v5, "Menyiapkan unduhan\u2026"

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 195
    iget-object v3, v0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->tvStatus:Landroid/widget/TextView;

    const v5, -0x5c424d

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 196
    iget-object v3, v0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->tvStatus:Landroid/widget/TextView;

    const/high16 v5, 0x41480000    # 12.5f

    invoke-virtual {v3, v11, v5}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 197
    iget-object v3, v0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->tvStatus:Landroid/widget/TextView;

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v7, v13, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 198
    iget-object v3, v0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->tvStatus:Landroid/widget/TextView;

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 200
    new-instance v3, Landroid/widget/TextView;

    iget-object v5, v0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->activity:Landroid/app/Activity;

    invoke-direct {v3, v5}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v3, v0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->tvPercent:Landroid/widget/TextView;

    .line 201
    const-string v5, "0%"

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 202
    iget-object v3, v0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->tvPercent:Landroid/widget/TextView;

    const v5, -0x1f4372

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 203
    iget-object v3, v0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->tvPercent:Landroid/widget/TextView;

    const/high16 v5, 0x41480000    # 12.5f

    invoke-virtual {v3, v11, v5}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 204
    iget-object v3, v0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->tvPercent:Landroid/widget/TextView;

    sget-object v5, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 205
    iget-object v3, v0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->tvPercent:Landroid/widget/TextView;

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 207
    iget-object v3, v0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->progressContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 210
    new-instance v1, Landroid/widget/FrameLayout;

    iget-object v3, v0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->activity:Landroid/app/Activity;

    invoke-direct {v1, v3}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 211
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x41000000    # 8.0f

    invoke-direct {v0, v5}, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->dp(F)I

    move-result v8

    invoke-direct {v3, v10, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 212
    invoke-direct {v0, v5}, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->dp(F)I

    move-result v5

    iput v5, v3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 213
    invoke-virtual {v1, v3}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 214
    invoke-direct {v0, v14}, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->dp(F)I

    move-result v3

    const/high16 v5, 0x40800000    # 4.0f

    invoke-direct {v0, v5}, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->dp(F)I

    move-result v8

    int-to-float v8, v8

    const v12, -0xf3e5ea

    const v15, -0xdcbdc7

    invoke-direct {v0, v12, v15, v3, v8}, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->makeRoundedRect(IIIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 215
    iput-object v1, v0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->progressTrack:Landroid/view/View;

    .line 217
    new-instance v3, Landroid/view/View;

    iget-object v8, v0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->activity:Landroid/app/Activity;

    invoke-direct {v3, v8}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    iput-object v3, v0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->progressFill:Landroid/view/View;

    .line 218
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v3, v7, v10}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 219
    iget-object v8, v0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->progressFill:Landroid/view/View;

    invoke-virtual {v8, v3}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 220
    new-instance v3, Landroid/graphics/drawable/GradientDrawable;

    sget-object v8, Landroid/graphics/drawable/GradientDrawable$Orientation;->LEFT_RIGHT:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const v10, -0xa52f6a

    const v12, -0x1f4372

    filled-new-array {v10, v12}, [I

    move-result-object v10

    invoke-direct {v3, v8, v10}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    .line 224
    invoke-direct {v0, v5}, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->dp(F)I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {v3, v5}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 225
    iget-object v5, v0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->progressFill:Landroid/view/View;

    invoke-virtual {v5, v3}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 226
    iget-object v3, v0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->progressFill:Landroid/view/View;

    invoke-virtual {v1, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 228
    iget-object v3, v0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->progressContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 229
    iget-object v1, v0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->progressContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 232
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v3, v0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->activity:Landroid/app/Activity;

    invoke-direct {v1, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 233
    invoke-virtual {v1, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const v3, 0x800015

    .line 234
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 236
    new-instance v3, Landroid/widget/TextView;

    iget-object v5, v0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->activity:Landroid/app/Activity;

    invoke-direct {v3, v5}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v3, v0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->btnSecondary:Landroid/widget/TextView;

    .line 237
    const-string v5, "Nanti"

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 238
    iget-object v3, v0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->btnSecondary:Landroid/widget/TextView;

    const v5, -0x5c424d

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 239
    iget-object v3, v0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->btnSecondary:Landroid/widget/TextView;

    invoke-virtual {v3, v11, v9}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 240
    iget-object v3, v0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->btnSecondary:Landroid/widget/TextView;

    sget-object v5, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 241
    iget-object v3, v0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->btnSecondary:Landroid/widget/TextView;

    const/16 v5, 0x11

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setGravity(I)V

    .line 242
    iget-object v3, v0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->btnSecondary:Landroid/widget/TextView;

    const/high16 v8, 0x41900000    # 18.0f

    invoke-direct {v0, v8}, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->dp(F)I

    move-result v9

    invoke-direct {v0, v6}, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->dp(F)I

    move-result v10

    invoke-direct {v0, v8}, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->dp(F)I

    move-result v8

    invoke-direct {v0, v6}, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->dp(F)I

    move-result v12

    invoke-virtual {v3, v9, v10, v8, v12}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 243
    iget-object v3, v0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->btnSecondary:Landroid/widget/TextView;

    invoke-direct {v0, v14}, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->dp(F)I

    move-result v8

    const/high16 v9, 0x41b00000    # 22.0f

    invoke-direct {v0, v9}, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->dp(F)I

    move-result v9

    int-to-float v9, v9

    const v10, -0xd4b1bd

    invoke-direct {v0, v7, v10, v8, v9}, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->makeRoundedRect(IIIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v7

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 244
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x42300000    # 44.0f

    .line 245
    invoke-direct {v0, v7}, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->dp(F)I

    move-result v8

    invoke-direct {v3, v13, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 246
    invoke-direct {v0, v6}, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->dp(F)I

    move-result v7

    iput v7, v3, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 247
    iget-object v7, v0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->btnSecondary:Landroid/widget/TextView;

    invoke-virtual {v7, v3}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 248
    iget-boolean v3, v0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->forceUpdate:Z

    if-eqz v3, :cond_4

    .line 249
    iget-object v3, v0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->btnSecondary:Landroid/widget/TextView;

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 251
    :cond_4
    iget-object v2, v0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->btnSecondary:Landroid/widget/TextView;

    new-instance v3, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog$1;

    invoke-direct {v3, v0}, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog$1;-><init>(Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;)V

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 259
    iget-object v2, v0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->btnSecondary:Landroid/widget/TextView;

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 261
    new-instance v2, Landroid/widget/TextView;

    iget-object v3, v0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->activity:Landroid/app/Activity;

    invoke-direct {v2, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v2, v0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->btnPrimary:Landroid/widget/TextView;

    .line 262
    const-string v3, "Perbarui"

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 263
    iget-object v2, v0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->btnPrimary:Landroid/widget/TextView;

    const v3, -0xf4e9ed

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 264
    iget-object v2, v0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->btnPrimary:Landroid/widget/TextView;

    const/high16 v3, 0x41680000    # 14.5f

    invoke-virtual {v2, v11, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 265
    iget-object v2, v0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->btnPrimary:Landroid/widget/TextView;

    sget-object v3, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 266
    iget-object v2, v0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->btnPrimary:Landroid/widget/TextView;

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setGravity(I)V

    .line 267
    iget-object v2, v0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->btnPrimary:Landroid/widget/TextView;

    const/high16 v3, 0x41d00000    # 26.0f

    invoke-direct {v0, v3}, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->dp(F)I

    move-result v3

    invoke-direct {v0, v6}, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->dp(F)I

    move-result v5

    const/high16 v7, 0x41d00000    # 26.0f

    invoke-direct {v0, v7}, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->dp(F)I

    move-result v7

    invoke-direct {v0, v6}, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->dp(F)I

    move-result v6

    invoke-virtual {v2, v3, v5, v7, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 268
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    sget-object v3, Landroid/graphics/drawable/GradientDrawable$Orientation;->LEFT_RIGHT:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const v5, -0x193967

    const v6, -0x355e91

    filled-new-array {v5, v6}, [I

    move-result-object v5

    invoke-direct {v2, v3, v5}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    const/high16 v3, 0x41b00000    # 22.0f

    .line 272
    invoke-direct {v0, v3}, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->dp(F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 273
    iget-object v3, v0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->btnPrimary:Landroid/widget/TextView;

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 274
    iget-object v2, v0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->btnPrimary:Landroid/widget/TextView;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x42300000    # 44.0f

    .line 275
    invoke-direct {v0, v5}, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->dp(F)I

    move-result v5

    invoke-direct {v3, v13, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 274
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 276
    iget-object v2, v0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->btnPrimary:Landroid/widget/TextView;

    new-instance v3, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog$2;

    invoke-direct {v3, v0}, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog$2;-><init>(Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;)V

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 285
    iget-object v2, v0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->btnPrimary:Landroid/widget/TextView;

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 287
    invoke-virtual {v4, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-object v4
.end method

.method private dp(F)I
    .locals 2

    .line 433
    iget-object v0, p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->activity:Landroid/app/Activity;

    .line 434
    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    const/4 v1, 0x1

    .line 433
    invoke-static {v1, p1, v0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p1

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method private isActivityAlive()Z
    .locals 3

    .line 416
    iget-object v0, p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->activity:Landroid/app/Activity;

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 417
    :cond_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x11

    if-lt v0, v2, :cond_1

    iget-object v0, p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_1

    return v1

    :cond_1
    const/4 v0, 0x1

    return v0

    :cond_2
    :goto_0
    return v1
.end method

.method private makeRoundedRect(IIIF)Landroid/graphics/drawable/GradientDrawable;
    .locals 2

    .line 422
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/4 v1, 0x0

    .line 423
    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 424
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    if-lez p3, :cond_0

    .line 426
    invoke-virtual {v0, p3, p2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 428
    :cond_0
    invoke-virtual {v0, p4}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    return-object v0
.end method


# virtual methods
.method public dismiss()V
    .locals 1

    .line 301
    :try_start_0
    iget-object v0, p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 302
    iget-object v0, p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method

.method public isShowing()Z
    .locals 1

    .line 310
    :try_start_0
    iget-object v0, p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v0

    :catchall_0
    const/4 v0, 0x0

    return v0
.end method

.method public setDownloadingState(JJ)V
    .locals 6

    .line 317
    invoke-direct {p0}, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->isActivityAlive()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 318
    iput-boolean v0, p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->isDownloading:Z

    const/4 v0, 0x0

    .line 319
    iput-boolean v0, p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->isInstalling:Z

    .line 320
    iget-object v1, p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->dialog:Landroid/app/Dialog;

    invoke-virtual {v1, v0}, Landroid/app/Dialog;->setCancelable(Z)V

    .line 321
    iget-object v1, p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->dialog:Landroid/app/Dialog;

    invoke-virtual {v1, v0}, Landroid/app/Dialog;->setCanceledOnTouchOutside(Z)V

    .line 323
    iget-object v1, p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->progressContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 324
    iget-object v1, p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->tvStatus:Landroid/widget/TextView;

    const v2, -0x5c424d

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    const-wide/16 v1, 0x0

    .line 327
    const-string v3, "Mengunduh "

    cmp-long v4, p3, v1

    if-lez v4, :cond_1

    const-wide/16 v1, 0x64

    mul-long v4, p1, v1

    .line 328
    div-long/2addr v4, p3

    invoke-static {v1, v2, v4, v5}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v1

    long-to-int v2, v1

    .line 329
    iget-object v1, p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->tvStatus:Landroid/widget/TextView;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1, p2}, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager;->formatSize(J)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " / "

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 330
    invoke-static {p3, p4}, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager;->formatSize(J)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 329
    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 331
    iget-object p1, p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->tvPercent:Landroid/widget/TextView;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p3, "%"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 333
    :cond_1
    iget-object p3, p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->tvStatus:Landroid/widget/TextView;

    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1, p2}, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager;->formatSize(J)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\u2026"

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p3, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 334
    iget-object p2, p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->tvPercent:Landroid/widget/TextView;

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v2, 0x0

    .line 338
    :goto_0
    iget-object p1, p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->progressTrack:Landroid/view/View;

    new-instance p2, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog$3;

    invoke-direct {p2, p0, v2}, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog$3;-><init>(Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;I)V

    invoke-virtual {p1, p2}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 350
    iget-object p1, p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->btnPrimary:Landroid/widget/TextView;

    const-string p2, "Mengunduh\u2026"

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 351
    iget-object p1, p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->btnPrimary:Landroid/widget/TextView;

    const p2, 0x3f0ccccd    # 0.55f

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setAlpha(F)V

    .line 352
    iget-object p1, p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->btnPrimary:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 354
    iget-boolean p1, p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->forceUpdate:Z

    if-nez p1, :cond_2

    .line 355
    iget-object p1, p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->btnSecondary:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 356
    iget-object p1, p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->btnSecondary:Landroid/widget/TextView;

    const-string p2, "Batal"

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_2
    return-void
.end method

.method public setErrorState(Ljava/lang/String;)V
    .locals 4

    .line 394
    invoke-direct {p0}, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->isActivityAlive()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 395
    iput-boolean v0, p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->isDownloading:Z

    .line 396
    iput-boolean v0, p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->isInstalling:Z

    .line 397
    iget-object v1, p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->dialog:Landroid/app/Dialog;

    iget-boolean v2, p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->forceUpdate:Z

    const/4 v3, 0x1

    xor-int/2addr v2, v3

    invoke-virtual {v1, v2}, Landroid/app/Dialog;->setCancelable(Z)V

    .line 398
    iget-object v1, p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->dialog:Landroid/app/Dialog;

    iget-boolean v2, p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->forceUpdate:Z

    xor-int/2addr v2, v3

    invoke-virtual {v1, v2}, Landroid/app/Dialog;->setCanceledOnTouchOutside(Z)V

    .line 400
    iget-object v1, p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->progressContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 401
    iget-object v1, p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->tvStatus:Landroid/widget/TextView;

    const v2, -0x19918e

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 402
    iget-object v1, p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->tvStatus:Landroid/widget/TextView;

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 403
    iget-object p1, p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->tvPercent:Landroid/widget/TextView;

    const-string v1, "!"

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 405
    iget-object p1, p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->btnPrimary:Landroid/widget/TextView;

    const-string v1, "Coba Lagi"

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 406
    iget-object p1, p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->btnPrimary:Landroid/widget/TextView;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setAlpha(F)V

    .line 407
    iget-object p1, p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->btnPrimary:Landroid/widget/TextView;

    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 409
    iget-boolean p1, p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->forceUpdate:Z

    if-nez p1, :cond_1

    .line 410
    iget-object p1, p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->btnSecondary:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 411
    iget-object p1, p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->btnSecondary:Landroid/widget/TextView;

    const-string v0, "Nanti"

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_1
    return-void
.end method

.method public setReadyToInstallState(Ljava/lang/String;)V
    .locals 3

    .line 375
    invoke-direct {p0}, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->isActivityAlive()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 376
    iput-boolean v0, p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->isDownloading:Z

    .line 377
    iput-boolean v0, p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->isInstalling:Z

    .line 378
    iget-object v1, p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->progressContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 379
    iget-object v1, p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->tvStatus:Landroid/widget/TextView;

    const v2, -0xa52f6a

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 380
    iget-object v1, p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->tvStatus:Landroid/widget/TextView;

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 381
    iget-object p1, p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->tvPercent:Landroid/widget/TextView;

    const-string v1, "100%"

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 382
    iget-object p1, p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->btnPrimary:Landroid/widget/TextView;

    const-string v1, "Pasang"

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 383
    iget-object p1, p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->btnPrimary:Landroid/widget/TextView;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setAlpha(F)V

    .line 384
    iget-object p1, p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->btnPrimary:Landroid/widget/TextView;

    const/4 v1, 0x1

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 385
    iget-boolean p1, p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->forceUpdate:Z

    if-nez p1, :cond_1

    .line 386
    iget-object p1, p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->btnSecondary:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 387
    iget-object p1, p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->btnSecondary:Landroid/widget/TextView;

    const-string v0, "Nanti"

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 388
    iget-object p1, p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->dialog:Landroid/app/Dialog;

    invoke-virtual {p1, v1}, Landroid/app/Dialog;->setCancelable(Z)V

    .line 389
    iget-object p1, p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->dialog:Landroid/app/Dialog;

    invoke-virtual {p1, v1}, Landroid/app/Dialog;->setCanceledOnTouchOutside(Z)V

    :cond_1
    return-void
.end method

.method public setValidatingState()V
    .locals 3

    .line 361
    invoke-direct {p0}, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->isActivityAlive()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 362
    iput-boolean v0, p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->isDownloading:Z

    const/4 v1, 0x1

    .line 363
    iput-boolean v1, p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->isInstalling:Z

    .line 364
    iget-object v1, p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->progressContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 365
    iget-object v1, p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->tvStatus:Landroid/widget/TextView;

    const v2, -0xa52f6a

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 366
    iget-object v1, p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->tvStatus:Landroid/widget/TextView;

    const-string v2, "Memvalidasi paket APK\u2026"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 367
    iget-object v1, p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->tvPercent:Landroid/widget/TextView;

    const-string v2, "100%"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 368
    iget-object v1, p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->btnPrimary:Landroid/widget/TextView;

    const-string v2, "Memasang\u2026"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 369
    iget-object v1, p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->btnPrimary:Landroid/widget/TextView;

    const v2, 0x3f0ccccd    # 0.55f

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setAlpha(F)V

    .line 370
    iget-object v1, p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->btnPrimary:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 371
    iget-object v0, p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->btnSecondary:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    return-void
.end method

.method public show()V
    .locals 1

    .line 292
    invoke-direct {p0}, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->isActivityAlive()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 294
    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method
