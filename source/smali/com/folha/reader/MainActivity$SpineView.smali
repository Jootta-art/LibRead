.class Lcom/folha/reader/MainActivity$SpineView;
.super Landroid/view/View;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/folha/reader/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "SpineView"
.end annotation


# instance fields
.field private final author:Ljava/lang/String;

.field private final authorPaint:Landroid/graphics/Paint;

.field private final bandPaint:Landroid/graphics/Paint;

.field private final baseColor:I

.field private final bgPaint:Landroid/graphics/Paint;

.field private final cover:Landroid/graphics/Bitmap;

.field private final coverPaint:Landroid/graphics/Paint;

.field private final d:F

.field private final edgePaint:Landroid/graphics/Paint;

.field private final textColor:I

.field private final title:Ljava/lang/String;

.field private final titlePaint:Landroid/graphics/Paint;


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;ILandroid/graphics/Bitmap;)V
    .registers 9

    .line 815
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 807
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/folha/reader/MainActivity$SpineView;->bgPaint:Landroid/graphics/Paint;

    .line 808
    new-instance v0, Landroid/graphics/Paint;

    const/4 v2, 0x2

    invoke-direct {v0, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/folha/reader/MainActivity$SpineView;->coverPaint:Landroid/graphics/Paint;

    .line 809
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/folha/reader/MainActivity$SpineView;->titlePaint:Landroid/graphics/Paint;

    .line 810
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/folha/reader/MainActivity$SpineView;->authorPaint:Landroid/graphics/Paint;

    .line 811
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/folha/reader/MainActivity$SpineView;->edgePaint:Landroid/graphics/Paint;

    .line 812
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/folha/reader/MainActivity$SpineView;->bandPaint:Landroid/graphics/Paint;

    .line 816
    const-string v0, ""

    if-nez p2, :cond_34

    move-object p2, v0

    :cond_34
    iput-object p2, p0, Lcom/folha/reader/MainActivity$SpineView;->title:Ljava/lang/String;

    .line 817
    if-nez p3, :cond_39

    move-object p3, v0

    :cond_39
    iput-object p3, p0, Lcom/folha/reader/MainActivity$SpineView;->author:Ljava/lang/String;

    .line 818
    iput p4, p0, Lcom/folha/reader/MainActivity$SpineView;->baseColor:I

    .line 819
    iput-object p5, p0, Lcom/folha/reader/MainActivity$SpineView;->cover:Landroid/graphics/Bitmap;

    .line 820
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    iput p1, p0, Lcom/folha/reader/MainActivity$SpineView;->d:F

    .line 821
    invoke-static {p4}, Lcom/folha/reader/MainActivity$SpineView;->textColorFor(I)I

    move-result p1

    iput p1, p0, Lcom/folha/reader/MainActivity$SpineView;->textColor:I

    .line 822
    iget-object p1, p0, Lcom/folha/reader/MainActivity$SpineView;->titlePaint:Landroid/graphics/Paint;

    iget p2, p0, Lcom/folha/reader/MainActivity$SpineView;->textColor:I

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColor(I)V

    .line 823
    iget-object p1, p0, Lcom/folha/reader/MainActivity$SpineView;->titlePaint:Landroid/graphics/Paint;

    const/high16 p2, 0x41480000    # 12.5f

    iget p3, p0, Lcom/folha/reader/MainActivity$SpineView;->d:F

    mul-float/2addr p3, p2

    invoke-virtual {p1, p3}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 824
    iget-object p1, p0, Lcom/folha/reader/MainActivity$SpineView;->titlePaint:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 825
    iget-object p1, p0, Lcom/folha/reader/MainActivity$SpineView;->authorPaint:Landroid/graphics/Paint;

    iget p2, p0, Lcom/folha/reader/MainActivity$SpineView;->textColor:I

    const p3, 0xffffff

    and-int/2addr p2, p3

    const/high16 p3, -0x56000000

    or-int/2addr p2, p3

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColor(I)V

    .line 826
    iget-object p1, p0, Lcom/folha/reader/MainActivity$SpineView;->authorPaint:Landroid/graphics/Paint;

    const/high16 p2, 0x41180000    # 9.5f

    iget p3, p0, Lcom/folha/reader/MainActivity$SpineView;->d:F

    mul-float/2addr p3, p2

    invoke-virtual {p1, p3}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 827
    iget-object p1, p0, Lcom/folha/reader/MainActivity$SpineView;->authorPaint:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 828
    iget-object p1, p0, Lcom/folha/reader/MainActivity$SpineView;->bandPaint:Landroid/graphics/Paint;

    const p2, 0x55f3e0b8

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColor(I)V

    .line 829
    return-void
.end method

.method private static ellipsize(Ljava/lang/String;Landroid/graphics/Paint;F)Ljava/lang/String;
    .registers 10

    .line 878
    if-nez p0, :cond_5

    const-string p0, ""

    return-object p0

    .line 879
    :cond_5
    invoke-virtual {p1, p0}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v0

    cmpg-float v0, v0, p2

    if-gtz v0, :cond_e

    return-object p0

    .line 880
    :cond_e
    nop

    .line 881
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    .line 882
    :goto_15
    const-string v3, "\u2026"

    if-ge v2, v0, :cond_42

    .line 883
    add-int v4, v2, v0

    add-int/lit8 v4, v4, 0x1

    div-int/lit8 v4, v4, 0x2

    .line 884
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v1, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v3

    cmpg-float v3, v3, p2

    if-gtz v3, :cond_3e

    move v2, v4

    goto :goto_41

    .line 885
    :cond_3e
    add-int/lit8 v4, v4, -0x1

    move v0, v4

    .line 886
    :goto_41
    goto :goto_15

    .line 887
    :cond_42
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static shade(IF)I
    .registers 6

    .line 896
    invoke-static {p0}, Landroid/graphics/Color;->red(I)I

    move-result v0

    invoke-static {p0}, Landroid/graphics/Color;->green(I)I

    move-result v1

    invoke-static {p0}, Landroid/graphics/Color;->blue(I)I

    move-result p0

    .line 897
    const/4 v2, 0x0

    cmpl-float v2, p1, v2

    const/16 v3, 0xff

    if-ltz v2, :cond_29

    .line 898
    int-to-float v2, v0

    rsub-int v0, v0, 0xff

    int-to-float v0, v0

    mul-float/2addr v0, p1

    add-float/2addr v2, v0

    float-to-int v0, v2

    .line 899
    int-to-float v2, v1

    rsub-int v1, v1, 0xff

    int-to-float v1, v1

    mul-float/2addr v1, p1

    add-float/2addr v2, v1

    float-to-int v1, v2

    .line 900
    int-to-float v2, p0

    rsub-int p0, p0, 0xff

    int-to-float p0, p0

    mul-float/2addr p0, p1

    add-float/2addr v2, p0

    float-to-int p0, v2

    goto :goto_35

    .line 902
    :cond_29
    int-to-float v0, v0

    const/high16 v2, 0x3f800000    # 1.0f

    add-float/2addr p1, v2

    mul-float/2addr v0, p1

    float-to-int v0, v0

    .line 903
    int-to-float v1, v1

    mul-float/2addr v1, p1

    float-to-int v1, v1

    .line 904
    int-to-float p0, p0

    mul-float/2addr p0, p1

    float-to-int p0, p0

    .line 906
    :goto_35
    invoke-static {v3, v0}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/4 v0, 0x0

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-static {v3, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-static {v3, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    invoke-static {v0, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    invoke-static {p1, v1, p0}, Landroid/graphics/Color;->rgb(III)I

    move-result p0

    return p0
.end method

.method private static textColorFor(I)I
    .registers 7

    .line 891
    invoke-static {p0}, Landroid/graphics/Color;->red(I)I

    move-result v0

    int-to-double v0, v0

    const-wide v2, 0x3fd322d0e5604189L    # 0.299

    mul-double/2addr v0, v2

    invoke-static {p0}, Landroid/graphics/Color;->green(I)I

    move-result v2

    int-to-double v2, v2

    const-wide v4, 0x3fe2c8b439581062L    # 0.587

    mul-double/2addr v2, v4

    add-double/2addr v0, v2

    invoke-static {p0}, Landroid/graphics/Color;->blue(I)I

    move-result p0

    int-to-double v2, p0

    const-wide v4, 0x3fbd2f1a9fbe76c9L    # 0.114

    mul-double/2addr v2, v4

    add-double/2addr v0, v2

    .line 892
    const-wide v2, 0x4062c00000000000L    # 150.0

    cmpl-double p0, v0, v2

    if-lez p0, :cond_30

    const p0, -0xd5e3f0

    goto :goto_33

    :cond_30
    const p0, -0x91528

    :goto_33
    return p0
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 15

    .line 833
    invoke-virtual {p0}, Lcom/folha/reader/MainActivity$SpineView;->getWidth()I

    move-result v0

    int-to-float v4, v0

    invoke-virtual {p0}, Lcom/folha/reader/MainActivity$SpineView;->getHeight()I

    move-result v0

    int-to-float v9, v0

    .line 834
    new-instance v0, Landroid/graphics/RectF;

    const/4 v11, 0x0

    invoke-direct {v0, v11, v11, v4, v9}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 835
    iget-object v10, p0, Lcom/folha/reader/MainActivity$SpineView;->bgPaint:Landroid/graphics/Paint;

    new-instance v1, Landroid/graphics/LinearGradient;

    iget v2, p0, Lcom/folha/reader/MainActivity$SpineView;->baseColor:I

    .line 836
    const v3, 0x3e6147ae    # 0.22f

    invoke-static {v2, v3}, Lcom/folha/reader/MainActivity$SpineView;->shade(IF)I

    move-result v6

    iget v2, p0, Lcom/folha/reader/MainActivity$SpineView;->baseColor:I

    const v3, -0x415c28f6    # -0.32f

    invoke-static {v2, v3}, Lcom/folha/reader/MainActivity$SpineView;->shade(IF)I

    move-result v7

    sget-object v8, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v5, 0x0

    invoke-direct/range {v1 .. v8}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    .line 835
    invoke-virtual {v10, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 837
    iget v1, p0, Lcom/folha/reader/MainActivity$SpineView;->d:F

    const/high16 v2, 0x40a00000    # 5.0f

    mul-float/2addr v1, v2

    iget v3, p0, Lcom/folha/reader/MainActivity$SpineView;->d:F

    mul-float/2addr v3, v2

    iget-object v5, p0, Lcom/folha/reader/MainActivity$SpineView;->bgPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v3, v5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 838
    iget-object v1, p0, Lcom/folha/reader/MainActivity$SpineView;->bgPaint:Landroid/graphics/Paint;

    const/4 v10, 0x0

    invoke-virtual {v1, v10}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 840
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 841
    new-instance v1, Landroid/graphics/Path;

    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    .line 842
    iget v3, p0, Lcom/folha/reader/MainActivity$SpineView;->d:F

    mul-float/2addr v3, v2

    iget v5, p0, Lcom/folha/reader/MainActivity$SpineView;->d:F

    mul-float/2addr v5, v2

    sget-object v2, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v1, v0, v3, v5, v2}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    .line 843
    invoke-virtual {p1, v1}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 844
    iget-object v1, p0, Lcom/folha/reader/MainActivity$SpineView;->cover:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_8b

    .line 845
    new-instance v1, Landroid/graphics/Rect;

    iget-object v2, p0, Lcom/folha/reader/MainActivity$SpineView;->cover:Landroid/graphics/Bitmap;

    .line 846
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    int-to-float v2, v2

    const v3, 0x3e99999a    # 0.3f

    mul-float/2addr v2, v3

    float-to-int v2, v2

    iget-object v3, p0, Lcom/folha/reader/MainActivity$SpineView;->cover:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    const/4 v5, 0x0

    invoke-direct {v1, v5, v5, v2, v3}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 847
    new-instance v2, Landroid/graphics/Rect;

    float-to-int v3, v4

    float-to-int v6, v9

    invoke-direct {v2, v5, v5, v3, v6}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 848
    iget-object v3, p0, Lcom/folha/reader/MainActivity$SpineView;->coverPaint:Landroid/graphics/Paint;

    const/16 v5, 0xaa

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 849
    iget-object v3, p0, Lcom/folha/reader/MainActivity$SpineView;->cover:Landroid/graphics/Bitmap;

    iget-object v5, p0, Lcom/folha/reader/MainActivity$SpineView;->coverPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v1, v2, v5}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 851
    :cond_8b
    iget-object v12, p0, Lcom/folha/reader/MainActivity$SpineView;->bgPaint:Landroid/graphics/Paint;

    new-instance v1, Landroid/graphics/LinearGradient;

    const v2, 0x1fffffff

    const v3, 0x12ffffff

    const/high16 v5, -0x74000000

    filled-new-array {v5, v2, v3, v5}, [I

    move-result-object v6

    const/4 v2, 0x4

    new-array v7, v2, [F

    fill-array-data v7, :array_14c

    sget-object v8, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v5, 0x0

    invoke-direct/range {v1 .. v8}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v12, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 854
    iget-object v1, p0, Lcom/folha/reader/MainActivity$SpineView;->bgPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 855
    iget-object v0, p0, Lcom/folha/reader/MainActivity$SpineView;->bgPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v10}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 856
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 858
    iget v0, p0, Lcom/folha/reader/MainActivity$SpineView;->d:F

    const/high16 v7, 0x41400000    # 12.0f

    mul-float v3, v0, v7

    iget v0, p0, Lcom/folha/reader/MainActivity$SpineView;->d:F

    const/high16 v8, 0x41580000    # 13.5f

    mul-float v5, v0, v8

    iget-object v6, p0, Lcom/folha/reader/MainActivity$SpineView;->bandPaint:Landroid/graphics/Paint;

    move-object v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 859
    iget p1, p0, Lcom/folha/reader/MainActivity$SpineView;->d:F

    mul-float/2addr p1, v8

    sub-float v3, v9, p1

    iget p1, p0, Lcom/folha/reader/MainActivity$SpineView;->d:F

    mul-float/2addr p1, v7

    sub-float v5, v9, p1

    iget-object v6, p0, Lcom/folha/reader/MainActivity$SpineView;->bandPaint:Landroid/graphics/Paint;

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 861
    iget-object p1, p0, Lcom/folha/reader/MainActivity$SpineView;->edgePaint:Landroid/graphics/Paint;

    const v0, 0x40ffffff    # 7.9999995f

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 862
    iget p1, p0, Lcom/folha/reader/MainActivity$SpineView;->d:F

    const v0, 0x3fb33333    # 1.4f

    mul-float v8, p1, v0

    iget-object v10, p0, Lcom/folha/reader/MainActivity$SpineView;->edgePaint:Landroid/graphics/Paint;

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v5, v1

    invoke-virtual/range {v5 .. v10}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 863
    move v5, v9

    iget-object p1, p0, Lcom/folha/reader/MainActivity$SpineView;->edgePaint:Landroid/graphics/Paint;

    const/high16 v2, 0x33000000

    invoke-virtual {p1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 864
    iget p1, p0, Lcom/folha/reader/MainActivity$SpineView;->d:F

    mul-float/2addr p1, v0

    sub-float v2, v4, p1

    const/4 v3, 0x0

    iget-object v6, p0, Lcom/folha/reader/MainActivity$SpineView;->edgePaint:Landroid/graphics/Paint;

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 866
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    .line 867
    const/high16 p1, 0x40000000    # 2.0f

    div-float/2addr v4, p1

    div-float v9, v5, p1

    invoke-virtual {v1, v4, v9}, Landroid/graphics/Canvas;->translate(FF)V

    .line 868
    const/high16 p1, -0x3d4c0000    # -90.0f

    invoke-virtual {v1, p1}, Landroid/graphics/Canvas;->rotate(F)V

    .line 869
    const/high16 p1, 0x42200000    # 40.0f

    iget v0, p0, Lcom/folha/reader/MainActivity$SpineView;->d:F

    mul-float/2addr v0, p1

    sub-float v9, v5, v0

    .line 870
    iget-object p1, p0, Lcom/folha/reader/MainActivity$SpineView;->title:Ljava/lang/String;

    iget-object v0, p0, Lcom/folha/reader/MainActivity$SpineView;->titlePaint:Landroid/graphics/Paint;

    invoke-static {p1, v0, v9}, Lcom/folha/reader/MainActivity$SpineView;->ellipsize(Ljava/lang/String;Landroid/graphics/Paint;F)Ljava/lang/String;

    move-result-object p1

    const/high16 v0, -0x40000000    # -2.0f

    iget v2, p0, Lcom/folha/reader/MainActivity$SpineView;->d:F

    mul-float/2addr v2, v0

    iget-object v0, p0, Lcom/folha/reader/MainActivity$SpineView;->titlePaint:Landroid/graphics/Paint;

    invoke-virtual {v1, p1, v11, v2, v0}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 871
    iget-object p1, p0, Lcom/folha/reader/MainActivity$SpineView;->author:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_147

    .line 872
    iget-object p1, p0, Lcom/folha/reader/MainActivity$SpineView;->author:Ljava/lang/String;

    iget-object v0, p0, Lcom/folha/reader/MainActivity$SpineView;->authorPaint:Landroid/graphics/Paint;

    invoke-static {p1, v0, v9}, Lcom/folha/reader/MainActivity$SpineView;->ellipsize(Ljava/lang/String;Landroid/graphics/Paint;F)Ljava/lang/String;

    move-result-object p1

    const/high16 v0, 0x41280000    # 10.5f

    iget v2, p0, Lcom/folha/reader/MainActivity$SpineView;->d:F

    mul-float/2addr v2, v0

    iget-object v0, p0, Lcom/folha/reader/MainActivity$SpineView;->authorPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, p1, v11, v2, v0}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 874
    :cond_147
    invoke-virtual {v1}, Landroid/graphics/Canvas;->restore()V

    .line 875
    return-void

    nop

    :array_14c
    .array-data 4
        0x0
        0x3e851eb8    # 0.26f
        0x3f1eb852    # 0.62f
        0x3f800000    # 1.0f
    .end array-data
.end method
