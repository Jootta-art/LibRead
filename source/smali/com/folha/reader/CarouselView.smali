.class public Lcom/folha/reader/CarouselView;
.super Landroid/view/View;
.source "CarouselView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/folha/reader/CarouselView$Listener;
    }
.end annotation


# instance fields
.field private anim:Landroid/animation/ValueAnimator;

.field private final authorPaint:Landroid/graphics/Paint;

.field private final books:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/folha/reader/Book;",
            ">;"
        }
    .end annotation
.end field

.field private final colors:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final countPaint:Landroid/graphics/Paint;

.field private final covers:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field private density:F

.field private downX:F

.field private downY:F

.field private homeDark:Z

.field private lift:F

.field private listener:Lcom/folha/reader/CarouselView$Listener;

.field private final paint:Landroid/graphics/Paint;

.field private selected:I

.field private shelfStyle:I

.field private final spineTextPaint:Landroid/graphics/Paint;

.field private final synPaint:Landroid/graphics/Paint;

.field private final titlePaint:Landroid/graphics/Paint;

.field private wallCache:Landroid/graphics/Bitmap;

.field private wallDark:Z

.field private wallH:I

.field private wallW:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    .line 60
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/folha/reader/CarouselView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 61
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 12

    .line 64
    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 36
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/folha/reader/CarouselView;->books:Ljava/util/List;

    .line 37
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/folha/reader/CarouselView;->covers:Ljava/util/HashMap;

    .line 38
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/folha/reader/CarouselView;->colors:Ljava/util/HashMap;

    .line 42
    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/folha/reader/CarouselView;->homeDark:Z

    .line 45
    iput-boolean p1, p0, Lcom/folha/reader/CarouselView;->wallDark:Z

    .line 46
    const/high16 p2, 0x3f800000    # 1.0f

    iput p2, p0, Lcom/folha/reader/CarouselView;->lift:F

    .line 52
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, p1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    .line 53
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, p1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/folha/reader/CarouselView;->titlePaint:Landroid/graphics/Paint;

    .line 54
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, p1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/folha/reader/CarouselView;->authorPaint:Landroid/graphics/Paint;

    .line 55
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, p1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/folha/reader/CarouselView;->countPaint:Landroid/graphics/Paint;

    .line 56
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, p1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/folha/reader/CarouselView;->synPaint:Landroid/graphics/Paint;

    .line 57
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, p1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/folha/reader/CarouselView;->spineTextPaint:Landroid/graphics/Paint;

    .line 65
    invoke-virtual {p0}, Lcom/folha/reader/CarouselView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    iput v0, p0, Lcom/folha/reader/CarouselView;->density:F

    .line 66
    invoke-virtual {p0, p1}, Lcom/folha/reader/CarouselView;->setFocusable(Z)V

    .line 67
    invoke-virtual {p0, p1}, Lcom/folha/reader/CarouselView;->setFocusableInTouchMode(Z)V

    .line 68
    iget-object v0, p0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 69
    iget-object v0, p0, Lcom/folha/reader/CarouselView;->titlePaint:Landroid/graphics/Paint;

    const v1, -0xc1423

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 70
    iget-object v0, p0, Lcom/folha/reader/CarouselView;->titlePaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 71
    iget-object v0, p0, Lcom/folha/reader/CarouselView;->titlePaint:Landroid/graphics/Paint;

    const-string v1, "serif"

    invoke-static {v1, p1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 72
    iget-object v0, p0, Lcom/folha/reader/CarouselView;->titlePaint:Landroid/graphics/Paint;

    const/high16 v2, 0x40e00000    # 7.0f

    invoke-direct {p0, v2}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v2

    int-to-float v2, v2

    invoke-direct {p0, p2}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v3

    int-to-float v3, v3

    const/high16 v4, -0x1a000000

    const/4 v5, 0x0

    invoke-virtual {v0, v2, v5, v3, v4}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    .line 73
    iget-object v0, p0, Lcom/folha/reader/CarouselView;->authorPaint:Landroid/graphics/Paint;

    const v2, -0x4f5c6b

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 74
    iget-object v0, p0, Lcom/folha/reader/CarouselView;->authorPaint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 75
    iget-object v0, p0, Lcom/folha/reader/CarouselView;->authorPaint:Landroid/graphics/Paint;

    const-string v2, "sans-serif"

    const/4 v3, 0x0

    invoke-static {v2, v3}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 76
    iget-object v0, p0, Lcom/folha/reader/CarouselView;->authorPaint:Landroid/graphics/Paint;

    const/high16 v4, 0x40c00000    # 6.0f

    invoke-direct {p0, v4}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v6

    int-to-float v6, v6

    invoke-direct {p0, p2}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v7

    int-to-float v7, v7

    const/high16 v8, -0x27000000

    invoke-virtual {v0, v6, v5, v7, v8}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    .line 77
    iget-object v0, p0, Lcom/folha/reader/CarouselView;->synPaint:Landroid/graphics/Paint;

    invoke-direct {p0, v4}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v4

    int-to-float v4, v4

    invoke-direct {p0, p2}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v6

    int-to-float v6, v6

    invoke-virtual {v0, v4, v5, v6, v8}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    .line 78
    iget-object v0, p0, Lcom/folha/reader/CarouselView;->countPaint:Landroid/graphics/Paint;

    const/high16 v4, 0x40a00000    # 5.0f

    invoke-direct {p0, v4}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v4

    int-to-float v4, v4

    invoke-direct {p0, p2}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result p2

    int-to-float p2, p2

    invoke-virtual {v0, v4, v5, p2, v8}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    .line 79
    iget-object p2, p0, Lcom/folha/reader/CarouselView;->countPaint:Landroid/graphics/Paint;

    const v0, -0x758290

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 80
    iget-object p2, p0, Lcom/folha/reader/CarouselView;->countPaint:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 81
    iget-object p2, p0, Lcom/folha/reader/CarouselView;->countPaint:Landroid/graphics/Paint;

    invoke-static {v2, v3}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 82
    iget-object p2, p0, Lcom/folha/reader/CarouselView;->spineTextPaint:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 83
    iget-object p2, p0, Lcom/folha/reader/CarouselView;->spineTextPaint:Landroid/graphics/Paint;

    invoke-static {v1, p1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 84
    return-void
.end method

.method private blend(IIF)I
    .registers 8

    .line 978
    nop

    .line 979
    invoke-static {p1}, Landroid/graphics/Color;->red(I)I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x3f800000    # 1.0f

    sub-float/2addr v1, p3

    mul-float/2addr v0, v1

    invoke-static {p2}, Landroid/graphics/Color;->red(I)I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, p3

    add-float/2addr v0, v2

    float-to-int v0, v0

    .line 980
    invoke-static {p1}, Landroid/graphics/Color;->green(I)I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, v1

    invoke-static {p2}, Landroid/graphics/Color;->green(I)I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v3, p3

    add-float/2addr v2, v3

    float-to-int v2, v2

    .line 981
    invoke-static {p1}, Landroid/graphics/Color;->blue(I)I

    move-result p1

    int-to-float p1, p1

    mul-float/2addr p1, v1

    invoke-static {p2}, Landroid/graphics/Color;->blue(I)I

    move-result p2

    int-to-float p2, p2

    mul-float/2addr p2, p3

    add-float/2addr p1, p2

    float-to-int p1, p1

    .line 978
    invoke-static {v0, v2, p1}, Landroid/graphics/Color;->rgb(III)I

    move-result p1

    return p1
.end method

.method private cleanText(Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .line 861
    const-string v0, "<[^>]*>"

    const-string v1, " "

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 862
    const-string v0, "&nbsp;"

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "&amp;"

    const-string v2, "&"

    invoke-virtual {p1, v0, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "&lt;"

    const-string v2, "<"

    invoke-virtual {p1, v0, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    .line 863
    const-string v0, "&gt;"

    const-string v2, ">"

    invoke-virtual {p1, v0, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "&quot;"

    const-string v2, "\""

    invoke-virtual {p1, v0, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "&#39;"

    const-string v2, "\'"

    invoke-virtual {p1, v0, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "&apos;"

    invoke-virtual {p1, v0, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    .line 864
    const-string v0, "\\s+"

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private cover(Lcom/folha/reader/Book;)Landroid/graphics/Bitmap;
    .registers 9

    .line 924
    iget-object v0, p0, Lcom/folha/reader/CarouselView;->covers:Ljava/util/HashMap;

    iget-object v1, p1, Lcom/folha/reader/Book;->id:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_15

    iget-object v0, p0, Lcom/folha/reader/CarouselView;->covers:Ljava/util/HashMap;

    iget-object p1, p1, Lcom/folha/reader/Book;->id:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/graphics/Bitmap;

    return-object p1

    .line 925
    :cond_15
    nop

    .line 927
    const/4 v0, 0x0

    :try_start_17
    invoke-virtual {p1}, Lcom/folha/reader/Book;->coverFile()Ljava/io/File;

    move-result-object v1

    .line 928
    if-eqz v1, :cond_4d

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_4d

    .line 929
    new-instance v2, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v2}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 930
    const/4 v3, 0x1

    iput-boolean v3, v2, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 931
    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v2}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    .line 932
    nop

    .line 933
    :goto_33
    iget v4, v2, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    mul-int/lit8 v5, v3, 0x2

    div-int/2addr v4, v5

    const/16 v6, 0x280

    if-lt v4, v6, :cond_3e

    move v3, v5

    goto :goto_33

    .line 934
    :cond_3e
    new-instance v2, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v2}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 935
    iput v3, v2, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 936
    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v2}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v0
    :try_end_4d
    .catch Ljava/lang/Exception; {:try_start_17 .. :try_end_4d} :catch_4e

    .line 939
    :cond_4d
    goto :goto_4f

    .line 938
    :catch_4e
    move-exception v1

    .line 940
    :goto_4f
    iget-object v1, p0, Lcom/folha/reader/CarouselView;->covers:Ljava/util/HashMap;

    iget-object p1, p1, Lcom/folha/reader/Book;->id:Ljava/lang/String;

    invoke-virtual {v1, p1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 941
    return-object v0
.end method

.method private coverRect(Landroid/graphics/Bitmap;FFFF)Landroid/graphics/RectF;
    .registers 7

    .line 915
    if-nez p1, :cond_7

    const v0, 0x3f28f5c3    # 0.66f

    mul-float/2addr v0, p4

    goto :goto_c

    :cond_7
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    int-to-float v0, v0

    .line 916
    :goto_c
    if-nez p1, :cond_13

    const p1, 0x3f666666    # 0.9f

    mul-float/2addr p1, p5

    goto :goto_18

    :cond_13
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p1

    int-to-float p1, p1

    .line 917
    :goto_18
    div-float/2addr p4, v0

    div-float/2addr p5, p1

    invoke-static {p4, p5}, Ljava/lang/Math;->min(FF)F

    move-result p4

    .line 918
    mul-float/2addr v0, p4

    .line 919
    mul-float/2addr p1, p4

    .line 920
    new-instance p4, Landroid/graphics/RectF;

    const/high16 p5, 0x40000000    # 2.0f

    div-float/2addr v0, p5

    sub-float p5, p2, v0

    sub-float p1, p3, p1

    add-float/2addr p2, v0

    invoke-direct {p4, p5, p1, p2, p3}, Landroid/graphics/RectF;-><init>(FFFF)V

    return-object p4
.end method

.method private dp(F)I
    .registers 3

    .line 120
    iget v0, p0, Lcom/folha/reader/CarouselView;->density:F

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method private drawBackdrop(Landroid/graphics/Canvas;II)V
    .registers 33

    .line 269
    move-object/from16 v0, p0

    move/from16 v2, p2

    move/from16 v3, p3

    iget v1, v0, Lcom/folha/reader/CarouselView;->shelfStyle:I

    const/4 v4, 0x4

    const/4 v5, 0x2

    const/4 v8, 0x0

    const/4 v6, 0x1

    if-eqz v1, :cond_19

    iget v1, v0, Lcom/folha/reader/CarouselView;->shelfStyle:I

    if-eq v1, v5, :cond_19

    iget v1, v0, Lcom/folha/reader/CarouselView;->shelfStyle:I

    if-ne v1, v4, :cond_17

    goto :goto_19

    :cond_17
    move v1, v8

    goto :goto_1a

    :cond_19
    :goto_19
    move v1, v6

    .line 271
    :goto_1a
    iget v7, v0, Lcom/folha/reader/CarouselView;->shelfStyle:I

    packed-switch v7, :pswitch_data_1cc

    .line 276
    const v7, -0xc4d5e8

    const v9, -0xebf2fa

    move v15, v7

    move/from16 v16, v9

    goto :goto_50

    .line 275
    :pswitch_29
    const v7, -0xc5b5dc

    const v9, -0xede5f6

    move v15, v7

    move/from16 v16, v9

    goto :goto_50

    .line 274
    :pswitch_33
    const v7, -0xe6e5e4

    const v9, -0xf6f5f5

    move v15, v7

    move/from16 v16, v9

    goto :goto_50

    .line 273
    :pswitch_3d
    const v7, -0x94badb

    const v9, -0xd5e9f8

    move v15, v7

    move/from16 v16, v9

    goto :goto_50

    .line 272
    :pswitch_47
    const v7, -0xe8ecf2

    const v9, -0xf5f7fa

    move v15, v7

    move/from16 v16, v9

    .line 278
    :goto_50
    iget-object v7, v0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    new-instance v10, Landroid/graphics/LinearGradient;

    int-to-float v14, v3

    sget-object v17, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    invoke-direct/range {v10 .. v17}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    move/from16 v21, v14

    invoke-virtual {v7, v10}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 279
    int-to-float v14, v2

    iget-object v7, v0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    const/16 v18, 0x0

    const/16 v19, 0x0

    move-object/from16 v17, p1

    move-object/from16 v22, v7

    move/from16 v20, v14

    invoke-virtual/range {v17 .. v22}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 280
    iget-object v7, v0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    const/4 v9, 0x0

    invoke-virtual {v7, v9}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 282
    if-eqz v1, :cond_1c8

    .line 283
    nop

    .line 284
    move v1, v8

    :goto_7c
    const/4 v10, 0x3

    if-ge v1, v10, :cond_e9

    .line 285
    mul-int v7, v3, v1

    div-int/2addr v7, v10

    int-to-float v13, v7

    .line 286
    add-int/lit8 v7, v1, 0x1

    mul-int v11, v3, v7

    div-int/2addr v11, v10

    int-to-float v15, v11

    .line 287
    iget-object v10, v0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    rem-int/lit8 v1, v1, 0x2

    if-nez v1, :cond_93

    const v1, 0x12ffffff

    goto :goto_95

    :cond_93
    const/high16 v1, 0x18000000

    :goto_95
    invoke-virtual {v10, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 288
    const/4 v12, 0x0

    iget-object v1, v0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    move-object/from16 v11, p1

    move-object/from16 v16, v1

    invoke-virtual/range {v11 .. v16}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 289
    move v1, v15

    iget-object v10, v0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    const/high16 v11, 0x38000000

    invoke-virtual {v10, v11}, Landroid/graphics/Paint;->setColor(I)V

    .line 290
    const/high16 v10, 0x3fc00000    # 1.5f

    invoke-direct {v0, v10}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v10

    int-to-float v10, v10

    sub-float v13, v1, v10

    const/high16 v10, 0x3f800000    # 1.0f

    invoke-direct {v0, v10}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v11

    int-to-float v11, v11

    add-float v15, v1, v11

    iget-object v11, v0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    move-object/from16 v16, v11

    move-object/from16 v11, p1

    invoke-virtual/range {v11 .. v16}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 291
    iget-object v11, v0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    const v12, 0x14ffffff

    invoke-virtual {v11, v12}, Landroid/graphics/Paint;->setColor(I)V

    .line 292
    invoke-direct {v0, v10}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v10

    int-to-float v10, v10

    add-float v13, v1, v10

    const/high16 v10, 0x40000000    # 2.0f

    invoke-direct {v0, v10}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v10

    int-to-float v10, v10

    add-float v15, v1, v10

    iget-object v1, v0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    const/4 v12, 0x0

    move-object/from16 v11, p1

    move-object/from16 v16, v1

    invoke-virtual/range {v11 .. v16}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 284
    move v1, v7

    goto :goto_7c

    .line 294
    :cond_e9
    move v1, v8

    :goto_ea
    const/16 v7, 0xe

    if-ge v1, v7, :cond_129

    .line 295
    int-to-float v7, v1

    const v11, 0x3d8b4396    # 0.068f

    mul-float/2addr v7, v11

    const v11, 0x3cf5c28f    # 0.03f

    add-float/2addr v7, v11

    mul-float v13, v21, v7

    .line 296
    iget-object v7, v0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    rem-int/lit8 v11, v1, 0x3

    if-nez v11, :cond_103

    const v11, 0x10ffffff

    goto :goto_10b

    :cond_103
    if-ne v11, v6, :cond_108

    const/high16 v11, 0x14000000

    goto :goto_10b

    :cond_108
    const v11, 0xaffffff

    :goto_10b
    invoke-virtual {v7, v11}, Landroid/graphics/Paint;->setColor(I)V

    .line 297
    const v7, 0x3f4ccccd    # 0.8f

    invoke-direct {v0, v7}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v7

    invoke-static {v6, v7}, Ljava/lang/Math;->max(II)I

    move-result v7

    int-to-float v7, v7

    add-float v15, v13, v7

    iget-object v7, v0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    const/4 v12, 0x0

    move-object/from16 v11, p1

    move-object/from16 v16, v7

    invoke-virtual/range {v11 .. v16}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 294
    add-int/lit8 v1, v1, 0x1

    goto :goto_ea

    .line 299
    :cond_129
    iget v1, v0, Lcom/folha/reader/CarouselView;->shelfStyle:I

    if-ne v1, v4, :cond_1a1

    .line 300
    const v6, 0x46081005

    const v7, 0x18608040

    const-wide/16 v4, 0x29

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v7}, Lcom/folha/reader/CarouselView;->drawCracks(Landroid/graphics/Canvas;IIJII)V

    .line 301
    const/4 v1, 0x7

    new-array v2, v1, [I

    fill-array-data v2, :array_1d8

    .line 302
    new-array v3, v1, [I

    fill-array-data v3, :array_1ea

    .line 303
    move v4, v8

    :goto_146
    if-ge v4, v1, :cond_1a0

    .line 304
    iget-object v5, v0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    new-instance v22, Landroid/graphics/RadialGradient;

    aget v6, v2, v4

    mul-int v6, v6, p2

    int-to-float v6, v6

    const/high16 v7, 0x42c80000    # 100.0f

    div-float v23, v6, v7

    aget v6, v3, v4

    mul-int v6, v6, p3

    int-to-float v6, v6

    div-float v24, v6, v7

    .line 305
    invoke-static/range {p2 .. p3}, Ljava/lang/Math;->min(II)I

    move-result v6

    int-to-float v6, v6

    rem-int/lit8 v7, v4, 0x3

    int-to-float v7, v7

    const v11, 0x3d4ccccd    # 0.05f

    mul-float/2addr v7, v11

    const v11, 0x3dcccccd    # 0.1f

    add-float/2addr v7, v11

    mul-float v25, v6, v7

    const v6, 0x4a5a7a32    # 3579532.5f

    const v7, 0x243e5420

    filled-new-array {v6, v7, v8}, [I

    move-result-object v26

    new-array v6, v10, [F

    fill-array-data v6, :array_1fc

    sget-object v28, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object/from16 v27, v6

    invoke-direct/range {v22 .. v28}, Landroid/graphics/RadialGradient;-><init>(FFF[I[FLandroid/graphics/Shader$TileMode;)V

    .line 304
    move-object/from16 v6, v22

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 308
    const/16 v19, 0x0

    iget-object v5, v0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    const/16 v18, 0x0

    move-object/from16 v17, p1

    move-object/from16 v22, v5

    move/from16 v20, v14

    invoke-virtual/range {v17 .. v22}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 309
    iget-object v5, v0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v5, v9}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 303
    add-int/lit8 v4, v4, 0x1

    goto :goto_146

    .line 311
    :cond_1a0
    goto :goto_1c8

    :cond_1a1
    iget v1, v0, Lcom/folha/reader/CarouselView;->shelfStyle:I

    if-ne v1, v5, :cond_1b6

    .line 312
    const/high16 v6, 0x42000000    # 32.0f

    const v7, 0x1cffe0b0

    const-wide/16 v4, 0x17

    move-object/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, p3

    invoke-direct/range {v0 .. v7}, Lcom/folha/reader/CarouselView;->drawCracks(Landroid/graphics/Canvas;IIJII)V

    goto :goto_1c8

    .line 314
    :cond_1b6
    const/high16 v6, 0x3c000000    # 0.0078125f

    const v7, 0x14ffe6c2

    const-wide/16 v4, 0x7

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, p3

    invoke-direct/range {v0 .. v7}, Lcom/folha/reader/CarouselView;->drawCracks(Landroid/graphics/Canvas;IIJII)V

    .line 317
    :cond_1c8
    :goto_1c8
    invoke-direct/range {p0 .. p3}, Lcom/folha/reader/CarouselView;->drawBookWall(Landroid/graphics/Canvas;II)V

    .line 318
    return-void

    :pswitch_data_1cc
    .packed-switch 0x1
        :pswitch_47
        :pswitch_3d
        :pswitch_33
        :pswitch_29
    .end packed-switch

    :array_1d8
    .array-data 4
        0xc
        0x44
        0x21
        0x55
        0x32
        0x14
        0x4e
    .end array-data

    :array_1ea
    .array-data 4
        0x12
        0x2a
        0x41
        0x4c
        0x58
        0x34
        0x1c
    .end array-data

    :array_1fc
    .array-data 4
        0x0
        0x3f000000    # 0.5f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private drawBookWall(Landroid/graphics/Canvas;II)V
    .registers 43

    .line 629
    move-object/from16 v0, p0

    move/from16 v2, p2

    move/from16 v3, p3

    iget-object v1, v0, Lcom/folha/reader/CarouselView;->wallCache:Landroid/graphics/Bitmap;

    const/4 v6, 0x3

    const/4 v14, 0x4

    if-eqz v1, :cond_32

    iget v1, v0, Lcom/folha/reader/CarouselView;->wallW:I

    if-ne v1, v2, :cond_32

    iget v1, v0, Lcom/folha/reader/CarouselView;->wallH:I

    if-ne v1, v3, :cond_32

    iget-boolean v1, v0, Lcom/folha/reader/CarouselView;->wallDark:Z

    iget-boolean v15, v0, Lcom/folha/reader/CarouselView;->homeDark:Z

    if-eq v1, v15, :cond_1b

    goto :goto_32

    :cond_1b
    const v16, 0x3e4ccccd    # 0.2f

    const v23, 0x3e851eb8    # 0.26f

    const/16 v24, 0x2

    const v25, 0x3ecccccd    # 0.4f

    const v26, 0x3f19999a    # 0.6f

    const v27, 0x3f0ccccd    # 0.55f

    const/16 v28, 0x1

    const/16 v29, 0x0

    goto/16 :goto_1dd

    .line 630
    :cond_32
    :goto_32
    div-int/lit8 v1, v2, 0x4

    const/16 v15, 0x3c

    invoke-static {v15, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    const v16, 0x3e4ccccd    # 0.2f

    div-int/lit8 v4, v3, 0x4

    invoke-static {v15, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    .line 631
    sget-object v15, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v1, v4, v15}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v15

    .line 632
    const v23, 0x3e851eb8    # 0.26f

    new-instance v5, Landroid/graphics/Canvas;

    invoke-direct {v5, v15}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 633
    const/16 v24, 0x2

    new-instance v7, Landroid/graphics/Paint;

    invoke-direct {v7}, Landroid/graphics/Paint;-><init>()V

    .line 634
    const v25, 0x3ecccccd    # 0.4f

    iget-boolean v8, v0, Lcom/folha/reader/CarouselView;->homeDark:Z

    .line 635
    if-eqz v8, :cond_63

    const v17, -0xf3f7fc

    goto :goto_66

    :cond_63
    const v17, -0xf192c

    :goto_66
    move/from16 v10, v17

    const v26, 0x3f19999a    # 0.6f

    invoke-virtual {v5, v10}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 636
    new-instance v10, Ljava/util/Random;

    const v27, 0x3f0ccccd    # 0.55f

    const/16 v28, 0x1

    const-wide/16 v11, 0x7

    invoke-direct {v10, v11, v12}, Ljava/util/Random;-><init>(J)V

    .line 637
    nop

    .line 638
    int-to-float v4, v4

    const/4 v11, 0x5

    int-to-float v12, v11

    div-float/2addr v4, v12

    .line 639
    const/4 v12, 0x0

    :goto_80
    if-ge v12, v11, :cond_1d1

    .line 640
    int-to-float v11, v12

    mul-float/2addr v11, v4

    .line 641
    const/16 v18, 0x0

    .line 642
    :goto_86
    const/16 v29, 0x0

    int-to-float v13, v1

    cmpg-float v17, v18, v13

    if-gez v17, :cond_175

    .line 643
    invoke-virtual {v10}, Ljava/util/Random;->nextFloat()F

    move-result v13

    const/high16 v17, 0x40a00000    # 5.0f

    mul-float v13, v13, v17

    const/high16 v17, 0x40400000    # 3.0f

    add-float v13, v13, v17

    .line 644
    invoke-virtual {v10}, Ljava/util/Random;->nextFloat()F

    move-result v17

    const v19, 0x3eb33333    # 0.35f

    mul-float v17, v17, v19

    add-float v17, v17, v27

    mul-float v30, v4, v17

    .line 645
    const/16 v9, 0xa

    invoke-virtual {v10, v9}, Ljava/util/Random;->nextInt(I)I

    move-result v9

    .line 647
    if-ge v9, v14, :cond_b9

    invoke-virtual {v10}, Ljava/util/Random;->nextFloat()F

    move-result v9

    const/high16 v17, 0x41b00000    # 22.0f

    mul-float v9, v9, v17

    add-float v9, v9, v17

    goto :goto_e5

    .line 648
    :cond_b9
    const/4 v14, 0x6

    if-ge v9, v14, :cond_cc

    invoke-virtual {v10}, Ljava/util/Random;->nextFloat()F

    move-result v9

    const/high16 v14, 0x3f000000    # 0.5f

    cmpg-float v9, v9, v14

    if-gez v9, :cond_c9

    const/high16 v9, 0x41400000    # 12.0f

    goto :goto_e5

    :cond_c9
    const/high16 v9, 0x43af0000    # 350.0f

    goto :goto_e5

    .line 649
    :cond_cc
    const/16 v14, 0x8

    if-ge v9, v14, :cond_db

    invoke-virtual {v10}, Ljava/util/Random;->nextFloat()F

    move-result v9

    const/high16 v14, 0x42200000    # 40.0f

    mul-float/2addr v9, v14

    const/high16 v14, 0x43430000    # 195.0f

    add-float/2addr v9, v14

    goto :goto_e5

    .line 650
    :cond_db
    invoke-virtual {v10}, Ljava/util/Random;->nextFloat()F

    move-result v9

    const/high16 v14, 0x41800000    # 16.0f

    mul-float/2addr v9, v14

    const/high16 v14, 0x42280000    # 42.0f

    add-float/2addr v9, v14

    .line 651
    :goto_e5
    invoke-virtual {v10}, Ljava/util/Random;->nextFloat()F

    move-result v14

    const v17, 0x3ec28f5c    # 0.38f

    mul-float v14, v14, v17

    const v17, 0x3eae147b    # 0.34f

    add-float v14, v14, v17

    .line 652
    if-eqz v8, :cond_101

    invoke-virtual {v10}, Ljava/util/Random;->nextFloat()F

    move-result v17

    mul-float v17, v17, v23

    const v19, 0x3db851ec    # 0.09f

    add-float v17, v17, v19

    goto :goto_10c

    .line 653
    :cond_101
    invoke-virtual {v10}, Ljava/util/Random;->nextFloat()F

    move-result v19

    mul-float v19, v19, v17

    const v17, 0x3ed70a3d    # 0.42f

    add-float v17, v19, v17

    .line 654
    :goto_10c
    move/from16 v31, v1

    new-array v1, v6, [F

    aput v9, v1, v29

    aput v14, v1, v28

    aput v17, v1, v24

    invoke-static {v1}, Landroid/graphics/Color;->HSVToColor([F)I

    move-result v1

    invoke-virtual {v7, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 655
    add-float v1, v11, v4

    sub-float v9, v1, v30

    const/high16 v14, 0x3fc00000    # 1.5f

    sub-float v19, v9, v14

    .line 656
    add-float v20, v18, v13

    sub-float v21, v1, v14

    move-object/from16 v17, v5

    move-object/from16 v22, v7

    invoke-virtual/range {v17 .. v22}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 657
    move/from16 v9, v18

    move/from16 v5, v19

    move-object/from16 v1, v22

    const v7, 0x40866666    # 4.2f

    cmpl-float v7, v13, v7

    if-lez v7, :cond_169

    invoke-virtual {v10}, Ljava/util/Random;->nextFloat()F

    move-result v7

    cmpg-float v7, v7, v27

    if-gez v7, :cond_169

    .line 658
    if-eqz v8, :cond_14b

    const v7, 0x70e8c06a

    goto :goto_14e

    :cond_14b
    const v7, -0x6f578ad2

    :goto_14e
    invoke-virtual {v1, v7}, Landroid/graphics/Paint;->setColor(I)V

    .line 659
    add-float v18, v9, v25

    mul-float v7, v30, v16

    add-float v19, v5, v7

    sub-float v20, v20, v25

    add-float v21, v19, v26

    move-object/from16 v22, v1

    invoke-virtual/range {v17 .. v22}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 660
    mul-float v30, v30, v27

    add-float v19, v5, v30

    add-float v21, v19, v26

    invoke-virtual/range {v17 .. v22}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 662
    :cond_169
    add-float v13, v13, v26

    add-float v18, v9, v13

    .line 663
    move-object v7, v1

    move-object/from16 v5, v17

    move/from16 v1, v31

    const/4 v14, 0x4

    goto/16 :goto_86

    .line 664
    :cond_175
    move/from16 v31, v1

    move-object/from16 v17, v5

    move-object v1, v7

    if-eqz v8, :cond_180

    const v5, -0xdbe9f8

    goto :goto_183

    :cond_180
    const v5, -0x38659c

    :goto_183
    invoke-virtual {v1, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 665
    add-float v21, v11, v4

    const v5, 0x3fe66666    # 1.8f

    sub-float v19, v21, v5

    const/16 v18, 0x0

    move-object/from16 v22, v1

    move/from16 v20, v13

    invoke-virtual/range {v17 .. v22}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 666
    move/from16 v11, v21

    if-eqz v8, :cond_19e

    const v5, 0x3be8c06a

    goto :goto_1a1

    :cond_19e
    const v5, 0x66ffffff

    :goto_1a1
    invoke-virtual {v1, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 667
    const v5, 0x3f99999a    # 1.2f

    sub-float v21, v11, v5

    const/16 v18, 0x0

    move-object/from16 v22, v1

    invoke-virtual/range {v17 .. v22}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 668
    if-eqz v8, :cond_1b5

    const/high16 v5, 0x66000000

    goto :goto_1b7

    :cond_1b5
    const/high16 v5, 0x33000000

    :goto_1b7
    invoke-virtual {v1, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 669
    const/16 v18, 0x0

    sub-float v19, v11, v26

    move-object/from16 v22, v1

    move/from16 v21, v11

    invoke-virtual/range {v17 .. v22}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 639
    add-int/lit8 v12, v12, 0x1

    move-object/from16 v5, v17

    move-object/from16 v7, v22

    move/from16 v1, v31

    const/4 v11, 0x5

    const/4 v14, 0x4

    goto/16 :goto_80

    .line 671
    :cond_1d1
    const/16 v29, 0x0

    iput-object v15, v0, Lcom/folha/reader/CarouselView;->wallCache:Landroid/graphics/Bitmap;

    .line 672
    iput v2, v0, Lcom/folha/reader/CarouselView;->wallW:I

    .line 673
    iput v3, v0, Lcom/folha/reader/CarouselView;->wallH:I

    .line 674
    iget-boolean v1, v0, Lcom/folha/reader/CarouselView;->homeDark:Z

    iput-boolean v1, v0, Lcom/folha/reader/CarouselView;->wallDark:Z

    .line 676
    :goto_1dd
    iget-object v1, v0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    const/4 v4, 0x0

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 677
    iget-object v1, v0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    iget-boolean v5, v0, Lcom/folha/reader/CarouselView;->homeDark:Z

    if-eqz v5, :cond_1ec

    const/16 v5, 0xe8

    goto :goto_1ee

    :cond_1ec
    const/16 v5, 0xf0

    :goto_1ee
    invoke-virtual {v1, v5}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 678
    iget-object v1, v0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    move/from16 v5, v28

    invoke-virtual {v1, v5}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 679
    iget-object v1, v0, Lcom/folha/reader/CarouselView;->wallCache:Landroid/graphics/Bitmap;

    new-instance v5, Landroid/graphics/RectF;

    int-to-float v10, v2

    int-to-float v11, v3

    const/4 v7, 0x0

    invoke-direct {v5, v7, v7, v10, v11}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v7, v0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    move-object/from16 v8, p1

    invoke-virtual {v8, v1, v4, v5, v7}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 680
    iget-object v1, v0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    move/from16 v5, v29

    invoke-virtual {v1, v5}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 681
    iget-object v1, v0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    const/16 v5, 0xff

    invoke-virtual {v1, v5}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 683
    iget-object v1, v0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    new-instance v31, Landroid/graphics/LinearGradient;

    .line 684
    iget-boolean v5, v0, Lcom/folha/reader/CarouselView;->homeDark:Z

    if-eqz v5, :cond_237

    const/4 v5, 0x4

    new-array v7, v5, [I

    const/high16 v9, -0x34000000    # -3.3554432E7f

    const/16 v29, 0x0

    aput v9, v7, v29

    const/high16 v12, 0x40000000    # 2.0f

    const/16 v28, 0x1

    aput v12, v7, v28

    const/high16 v12, 0x30000000

    aput v12, v7, v24

    aput v9, v7, v6

    move-object/from16 v36, v7

    goto :goto_252

    .line 685
    :cond_237
    const/4 v5, 0x4

    const/16 v28, 0x1

    const/16 v29, 0x0

    new-array v7, v5, [I

    const v9, 0x33fff8ea

    aput v9, v7, v29

    const v9, 0x14fff8ea

    aput v9, v7, v28

    const/high16 v9, 0xa000000

    aput v9, v7, v24

    const/high16 v9, 0x4d000000    # 1.3421773E8f

    aput v9, v7, v6

    move-object/from16 v36, v7

    :goto_252
    new-array v5, v5, [F

    fill-array-data v5, :array_316

    sget-object v38, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/16 v32, 0x0

    const/16 v33, 0x0

    const/16 v34, 0x0

    move-object/from16 v37, v5

    move/from16 v35, v11

    invoke-direct/range {v31 .. v38}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    .line 683
    move-object/from16 v5, v31

    invoke-virtual {v1, v5}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 687
    const/4 v9, 0x0

    iget-object v12, v0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    const/4 v8, 0x0

    move-object/from16 v7, p1

    invoke-virtual/range {v7 .. v12}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 688
    iget-object v1, v0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 690
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    long-to-float v1, v4

    const/high16 v4, 0x447a0000    # 1000.0f

    div-float/2addr v1, v4

    .line 691
    float-to-double v4, v1

    const-wide v6, 0x3ffb333333333333L    # 1.7

    mul-double/2addr v6, v4

    invoke-static {v6, v7}, Ljava/lang/Math;->sin(D)D

    move-result-wide v6

    double-to-float v1, v6

    const v6, 0x3e6147ae    # 0.22f

    mul-float/2addr v1, v6

    const v6, 0x3f47ae14    # 0.78f

    add-float/2addr v1, v6

    .line 692
    const-wide v6, 0x3feccccccccccccdL    # 0.9

    mul-double/2addr v6, v4

    const-wide v8, 0x4000cccccccccccdL    # 2.1

    add-double/2addr v6, v8

    invoke-static {v6, v7}, Ljava/lang/Math;->sin(D)D

    move-result-wide v6

    double-to-float v6, v6

    const/high16 v7, 0x3e800000    # 0.25f

    mul-float/2addr v6, v7

    const/high16 v7, 0x3f400000    # 0.75f

    add-float v8, v6, v7

    .line 693
    const-wide v6, 0x3ff4cccccccccccdL    # 1.3

    mul-double/2addr v4, v6

    const-wide v6, 0x4010cccccccccccdL    # 4.2

    add-double/2addr v4, v6

    invoke-static {v4, v5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v4

    double-to-float v4, v4

    const v5, 0x3e99999a    # 0.3f

    mul-float/2addr v4, v5

    const v9, 0x3f333333    # 0.7f

    add-float v11, v4, v9

    .line 694
    iget-boolean v4, v0, Lcom/folha/reader/CarouselView;->homeDark:Z

    if-eqz v4, :cond_2cf

    const/high16 v4, 0x3f800000    # 1.0f

    move v12, v4

    goto :goto_2d1

    :cond_2cf
    move/from16 v12, v27

    .line 695
    :goto_2d1
    mul-float v4, v10, v16

    mul-float v5, v35, v23

    invoke-static/range {p2 .. p3}, Ljava/lang/Math;->min(II)I

    move-result v6

    int-to-float v6, v6

    const v7, 0x3f1eb852    # 0.62f

    mul-float/2addr v6, v7

    mul-float v7, v1, v12

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v7}, Lcom/folha/reader/CarouselView;->drawLamp(Landroid/graphics/Canvas;IIFFFF)V

    .line 696
    const v0, 0x3f51eb85    # 0.82f

    mul-float v4, v10, v0

    mul-float v5, v35, v26

    invoke-static/range {p2 .. p3}, Ljava/lang/Math;->min(II)I

    move-result v0

    int-to-float v0, v0

    mul-float v6, v0, v9

    mul-float v7, v8, v12

    move-object/from16 v0, p0

    move/from16 v2, p2

    move/from16 v3, p3

    invoke-direct/range {v0 .. v7}, Lcom/folha/reader/CarouselView;->drawLamp(Landroid/graphics/Canvas;IIFFFF)V

    .line 697
    mul-float v4, v10, v27

    const v0, 0x3da3d70a    # 0.08f

    mul-float v5, v35, v0

    invoke-static/range {p2 .. p3}, Ljava/lang/Math;->min(II)I

    move-result v0

    int-to-float v0, v0

    mul-float v6, v0, v25

    mul-float/2addr v11, v9

    mul-float v7, v11, v12

    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v7}, Lcom/folha/reader/CarouselView;->drawLamp(Landroid/graphics/Canvas;IIFFFF)V

    .line 698
    return-void

    nop

    :array_316
    .array-data 4
        0x0
        0x3e8f5c29    # 0.28f
        0x3f3851ec    # 0.72f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private drawBranches(Landroid/graphics/Canvas;IIF)V
    .registers 34

    .line 512
    move-object/from16 v0, p0

    const/high16 v1, 0x3f000000    # 0.5f

    mul-float v1, v1, p4

    float-to-double v2, v1

    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    double-to-float v2, v2

    const v3, 0x400ccccd    # 2.2f

    invoke-direct {v0, v3}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v4

    int-to-float v4, v4

    mul-float v13, v2, v4

    .line 513
    const v14, 0x3f8ccccd    # 1.1f

    add-float/2addr v1, v14

    float-to-double v1, v1

    invoke-static {v1, v2}, Ljava/lang/Math;->sin(D)D

    move-result-wide v1

    double-to-float v1, v1

    const v2, 0x3fb33333    # 1.4f

    invoke-direct {v0, v2}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v2

    int-to-float v2, v2

    mul-float v15, v1, v2

    .line 514
    iget-object v1, v0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 515
    iget-object v1, v0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 516
    iget-object v1, v0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 518
    const/high16 v1, 0x41600000    # 14.0f

    invoke-direct {v0, v1}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v2

    neg-int v2, v2

    int-to-float v2, v2

    const/high16 v4, 0x41800000    # 16.0f

    invoke-direct {v0, v4}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v4

    neg-int v4, v4

    int-to-float v4, v4

    move/from16 v5, p2

    int-to-float v5, v5

    const v6, 0x3d4ccccd    # 0.05f

    move v7, v4

    mul-float v4, v5, v6

    move/from16 v8, p3

    int-to-float v8, v8

    mul-float/2addr v6, v8

    const v16, 0x3e0f5c29    # 0.14f

    mul-float v9, v5, v16

    add-float/2addr v9, v13

    const v17, 0x3df5c28f    # 0.12f

    move v10, v7

    mul-float v7, v8, v17

    const v11, 0x3e6b851f    # 0.23f

    mul-float v18, v5, v11

    move v11, v8

    add-float v8, v18, v13

    const v19, 0x3e6147ae    # 0.22f

    move v12, v5

    move v5, v6

    move v6, v9

    mul-float v9, v11, v19

    .line 522
    const/high16 v1, 0x41100000    # 9.0f

    invoke-direct {v0, v1}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v1

    int-to-float v1, v1

    invoke-direct {v0, v3}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v3

    int-to-float v3, v3

    .line 518
    move/from16 v20, v12

    const v12, -0x1fe9eff7

    move/from16 v21, v11

    move v11, v3

    move v3, v10

    move v10, v1

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v12}, Lcom/folha/reader/CarouselView;->taperedBranch(Landroid/graphics/Canvas;FFFFFFFFFFI)V

    .line 524
    move/from16 v22, v5

    move/from16 v23, v7

    const v1, 0x3dcccccd    # 0.1f

    mul-float v2, v20, v1

    const v24, 0x3db851ec    # 0.09f

    mul-float v3, v21, v24

    const v25, 0x3e23d70a    # 0.16f

    mul-float v5, v20, v25

    add-float v4, v5, v15

    const v26, 0x3d99999a    # 0.075f

    mul-float v5, v21, v26

    add-float v6, v18, v15

    mul-float v7, v21, v1

    const v1, 0x3e9eb852    # 0.31f

    mul-float v1, v1, v20

    add-float v8, v1, v15

    const v18, 0x3e0a3d71    # 0.135f

    mul-float v9, v21, v18

    .line 528
    const v1, 0x40933333    # 4.6f

    invoke-direct {v0, v1}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v1

    int-to-float v10, v1

    invoke-direct {v0, v14}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v1

    int-to-float v11, v1

    .line 524
    const v12, -0x2febf1f8

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v12}, Lcom/folha/reader/CarouselView;->taperedBranch(Landroid/graphics/Canvas;FFFFFFFFFFI)V

    .line 530
    move v14, v5

    move/from16 v27, v9

    mul-float v2, v20, v17

    mul-float v5, v20, v18

    add-float v4, v5, v15

    mul-float v5, v21, v25

    const v17, 0x3dd70a3d    # 0.105f

    mul-float v1, v20, v17

    add-float v6, v1, v15

    const v1, 0x3e4ccccd    # 0.2f

    mul-float v7, v21, v1

    const v18, 0x3e147ae1    # 0.145f

    mul-float v1, v20, v18

    add-float v8, v1, v15

    const v25, 0x3e7ae148    # 0.245f

    mul-float v9, v21, v25

    .line 534
    const/high16 v1, 0x40200000    # 2.5f

    invoke-direct {v0, v1}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v1

    int-to-float v10, v1

    const v1, 0x3f333333    # 0.7f

    invoke-direct {v0, v1}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v1

    int-to-float v11, v1

    .line 530
    const v12, -0x3fedf3f9

    move-object/from16 v1, p1

    move/from16 v3, v23

    invoke-direct/range {v0 .. v12}, Lcom/folha/reader/CarouselView;->taperedBranch(Landroid/graphics/Canvas;FFFFFFFFFFI)V

    .line 536
    move/from16 v23, v4

    move/from16 v28, v7

    const v1, 0x3d23d70a    # 0.04f

    mul-float v5, v20, v1

    const v1, 0x3c75c28f    # 0.015f

    mul-float v3, v21, v1

    const v1, 0x3da3d70a    # 0.08f

    mul-float v1, v1, v20

    add-float v4, v1, v13

    add-float v6, v2, v13

    const v1, 0x3d75c28f    # 0.06f

    mul-float v7, v21, v1

    const v1, 0x3e3851ec    # 0.18f

    mul-float v1, v1, v20

    add-float v8, v1, v13

    const v1, 0x3dae147b    # 0.085f

    mul-float v9, v21, v1

    .line 540
    const v1, 0x40266666    # 2.6f

    invoke-direct {v0, v1}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v1

    int-to-float v10, v1

    const v1, 0x3f4ccccd    # 0.8f

    invoke-direct {v0, v1}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v1

    int-to-float v11, v1

    .line 536
    const v12, -0x37edf3f9

    move-object/from16 v1, p1

    move v2, v5

    move/from16 v5, v22

    invoke-direct/range {v0 .. v12}, Lcom/folha/reader/CarouselView;->taperedBranch(Landroid/graphics/Canvas;FFFFFFFFFFI)V

    .line 542
    const v1, 0x3e428f5c    # 0.19f

    mul-float v2, v20, v1

    mul-float v3, v21, v16

    mul-float v5, v20, v19

    add-float v4, v5, v15

    const v1, 0x3e2e147b    # 0.17f

    mul-float v5, v21, v1

    const v1, 0x3e570a3d    # 0.21f

    mul-float v1, v1, v20

    add-float v6, v1, v15

    const/high16 v1, 0x3e800000    # 0.25f

    mul-float v1, v1, v20

    add-float v8, v1, v15

    const v1, 0x3e666666    # 0.225f

    mul-float v9, v21, v1

    .line 546
    const/high16 v1, 0x40000000    # 2.0f

    invoke-direct {v0, v1}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v1

    int-to-float v10, v1

    const v1, 0x3f19999a    # 0.6f

    invoke-direct {v0, v1}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v1

    int-to-float v11, v1

    .line 542
    const v12, -0x47eff4fa

    move-object/from16 v1, p1

    move/from16 v7, v28

    invoke-direct/range {v0 .. v12}, Lcom/folha/reader/CarouselView;->taperedBranch(Landroid/graphics/Canvas;FFFFFFFFFFI)V

    .line 548
    mul-float v5, v20, v26

    add-float v2, v5, v13

    const/high16 v1, 0x41700000    # 15.0f

    invoke-direct {v0, v1}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v1

    int-to-float v4, v1

    const/high16 v5, -0x3df80000    # -34.0f

    const v6, -0x2fd4c5e6

    move-object/from16 v1, p1

    move v3, v14

    invoke-direct/range {v0 .. v6}, Lcom/folha/reader/CarouselView;->drawLeaf(Landroid/graphics/Canvas;FFFFI)V

    .line 549
    const v7, 0x3deb851f    # 0.115f

    mul-float v5, v20, v7

    add-float v2, v5, v15

    mul-float v3, v21, v17

    const/high16 v1, 0x41500000    # 13.0f

    invoke-direct {v0, v1}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v1

    int-to-float v4, v1

    const/high16 v5, 0x41400000    # 12.0f

    const v6, -0x3fd3c5e4

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/folha/reader/CarouselView;->drawLeaf(Landroid/graphics/Canvas;FFFFI)V

    .line 550
    move v8, v2

    const v1, 0x3e1eb852    # 0.155f

    mul-float v10, v20, v1

    add-float v2, v10, v15

    const v1, 0x3dc28f5c    # 0.095f

    mul-float v3, v21, v1

    const/high16 v11, 0x41400000    # 12.0f

    invoke-direct {v0, v11}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v1

    int-to-float v4, v1

    const/high16 v5, -0x3e700000    # -18.0f

    const v6, -0x47cbbade

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/folha/reader/CarouselView;->drawLeaf(Landroid/graphics/Canvas;FFFFI)V

    .line 551
    const v12, 0x3e51eb85    # 0.205f

    mul-float v5, v20, v12

    add-float v2, v5, v15

    mul-float v3, v21, v7

    const/high16 v7, 0x41600000    # 14.0f

    invoke-direct {v0, v7}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v1

    int-to-float v4, v1

    const/high16 v5, 0x41b00000    # 22.0f

    const v6, -0x2fd4c5e6

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/folha/reader/CarouselView;->drawLeaf(Landroid/graphics/Canvas;FFFFI)V

    .line 552
    const v1, 0x3e828f5c    # 0.255f

    mul-float v5, v20, v1

    add-float v2, v5, v15

    const/high16 v14, 0x41300000    # 11.0f

    invoke-direct {v0, v14}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v1

    int-to-float v4, v1

    const/high16 v5, -0x3f000000    # -8.0f

    const v6, -0x47d1c2e3

    move-object/from16 v1, p1

    move/from16 v3, v27

    invoke-direct/range {v0 .. v6}, Lcom/folha/reader/CarouselView;->drawLeaf(Landroid/graphics/Canvas;FFFFI)V

    .line 553
    mul-float v5, v20, v24

    add-float v2, v5, v13

    mul-float v3, v21, v18

    invoke-direct {v0, v11}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v1

    int-to-float v4, v1

    const/high16 v5, 0x42780000    # 62.0f

    const v6, -0x3fd3c5e4

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/folha/reader/CarouselView;->drawLeaf(Landroid/graphics/Canvas;FFFFI)V

    .line 554
    const v1, 0x3e3d70a4    # 0.185f

    mul-float v3, v21, v1

    invoke-direct {v0, v7}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v1

    int-to-float v4, v1

    const/high16 v5, 0x429c0000    # 78.0f

    const v6, -0x47d1c2e3

    move-object/from16 v1, p1

    move v2, v8

    invoke-direct/range {v0 .. v6}, Lcom/folha/reader/CarouselView;->drawLeaf(Landroid/graphics/Canvas;FFFFI)V

    .line 555
    invoke-direct {v0, v14}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v1

    int-to-float v4, v1

    const/high16 v5, 0x42500000    # 52.0f

    const v6, -0x3fd3c5e4

    move-object/from16 v1, p1

    move v3, v9

    move/from16 v2, v23

    invoke-direct/range {v0 .. v6}, Lcom/folha/reader/CarouselView;->drawLeaf(Landroid/graphics/Canvas;FFFFI)V

    .line 556
    const v1, 0x3d6147ae    # 0.055f

    mul-float v5, v20, v1

    add-float v2, v5, v13

    const v1, 0x3d0f5c29    # 0.035f

    mul-float v3, v21, v1

    invoke-direct {v0, v11}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v1

    int-to-float v4, v1

    const/high16 v5, -0x3db00000    # -52.0f

    const v6, -0x47cbbade

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/folha/reader/CarouselView;->drawLeaf(Landroid/graphics/Canvas;FFFFI)V

    .line 557
    add-float v2, v10, v13

    const v1, 0x3d3851ec    # 0.045f

    mul-float v3, v21, v1

    invoke-direct {v0, v14}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v1

    int-to-float v4, v1

    const/high16 v5, -0x3ec00000    # -12.0f

    const v6, -0x3fd3c5e4

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/folha/reader/CarouselView;->drawLeaf(Landroid/graphics/Canvas;FFFFI)V

    .line 558
    const v1, 0x3e5c28f6    # 0.215f

    mul-float v5, v20, v1

    add-float v2, v5, v13

    const v1, 0x3d8f5c29    # 0.07f

    mul-float v3, v21, v1

    invoke-direct {v0, v11}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v1

    int-to-float v4, v1

    const/high16 v5, 0x41e00000    # 28.0f

    const v6, -0x47d1c2e3

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/folha/reader/CarouselView;->drawLeaf(Landroid/graphics/Canvas;FFFFI)V

    .line 559
    mul-float v5, v20, v25

    add-float v2, v5, v15

    mul-float v3, v21, v12

    const/high16 v1, 0x41200000    # 10.0f

    invoke-direct {v0, v1}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v1

    int-to-float v4, v1

    const/high16 v5, -0x3e400000    # -24.0f

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/folha/reader/CarouselView;->drawLeaf(Landroid/graphics/Canvas;FFFFI)V

    .line 561
    iget-object v1, v0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 562
    iget-object v1, v0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Cap;->BUTT:Landroid/graphics/Paint$Cap;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 563
    return-void
.end method

.method private drawCandles(Landroid/graphics/Canvas;IIF)V
    .registers 22

    .line 610
    move-object/from16 v0, p0

    const/16 v1, 0x4c

    const/16 v2, 0x5d

    const/4 v3, 0x7

    const/16 v4, 0x17

    filled-new-array {v3, v4, v1, v2}, [I

    move-result-object v1

    .line 611
    const/16 v2, 0x18

    const/16 v3, 0x42

    const/16 v4, 0x1e

    const/16 v5, 0x34

    filled-new-array {v4, v5, v2, v3}, [I

    move-result-object v2

    .line 612
    const/4 v3, 0x0

    move v4, v3

    :goto_1b
    const/4 v5, 0x4

    if-ge v4, v5, :cond_f4

    .line 613
    aget v5, v1, v4

    mul-int v5, v5, p2

    int-to-float v5, v5

    const/high16 v6, 0x42c80000    # 100.0f

    div-float v8, v5, v6

    .line 614
    aget v5, v2, v4

    mul-int v5, v5, p3

    int-to-float v5, v5

    div-float v11, v5, v6

    .line 615
    move/from16 v5, p4

    float-to-double v6, v5

    int-to-double v9, v4

    const-wide v12, 0x4008cccccccccccdL    # 3.1

    add-double/2addr v12, v9

    mul-double/2addr v6, v12

    const-wide v12, 0x400199999999999aL    # 2.2

    mul-double/2addr v9, v12

    add-double/2addr v6, v9

    invoke-static {v6, v7}, Ljava/lang/Math;->sin(D)D

    move-result-wide v6

    double-to-float v6, v6

    const v7, 0x3e6147ae    # 0.22f

    mul-float/2addr v6, v7

    const v7, 0x3f47ae14    # 0.78f

    add-float/2addr v6, v7

    .line 616
    iget-object v7, v0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    const v9, -0x162241

    invoke-virtual {v7, v9}, Landroid/graphics/Paint;->setColor(I)V

    .line 617
    const v7, 0x3fcccccd    # 1.6f

    invoke-direct {v0, v7}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v9

    int-to-float v9, v9

    sub-float v10, v8, v9

    invoke-direct {v0, v7}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v9

    int-to-float v9, v9

    add-float v12, v8, v9

    const/high16 v15, 0x41100000    # 9.0f

    invoke-direct {v0, v15}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v9

    int-to-float v9, v9

    add-float v13, v11, v9

    iget-object v14, v0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    move-object/from16 v9, p1

    invoke-virtual/range {v9 .. v14}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 618
    iget-object v9, v0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    const/high16 v10, 0x40000000    # 2.0f

    invoke-virtual {v9, v10}, Landroid/graphics/Paint;->setColor(I)V

    .line 619
    const v9, 0x3f19999a    # 0.6f

    invoke-direct {v0, v9}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v9

    int-to-float v9, v9

    add-float v10, v8, v9

    invoke-direct {v0, v7}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v7

    int-to-float v7, v7

    add-float v12, v8, v7

    invoke-direct {v0, v15}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v7

    int-to-float v7, v7

    add-float v13, v11, v7

    iget-object v14, v0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    move-object/from16 v9, p1

    invoke-virtual/range {v9 .. v14}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 620
    move v14, v11

    iget-object v15, v0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    new-instance v7, Landroid/graphics/RadialGradient;

    const/high16 v9, 0x40200000    # 2.5f

    invoke-direct {v0, v9}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v10

    int-to-float v10, v10

    sub-float v11, v14, v10

    const/high16 v10, 0x41000000    # 8.0f

    invoke-direct {v0, v10}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v12

    int-to-float v12, v12

    mul-float/2addr v12, v6

    const v13, -0x22001652

    const v9, 0x77ffb84d

    filled-new-array {v13, v9, v3}, [I

    move-result-object v9

    const/4 v13, 0x3

    new-array v13, v13, [F

    fill-array-data v13, :array_f6

    move/from16 v16, v10

    move v10, v12

    move-object v12, v13

    sget-object v13, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move v3, v11

    move-object v11, v9

    move v9, v3

    const/high16 v3, 0x40200000    # 2.5f

    invoke-direct/range {v7 .. v13}, Landroid/graphics/RadialGradient;-><init>(FFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v15, v7}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 623
    invoke-direct {v0, v3}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v3

    int-to-float v3, v3

    sub-float v11, v14, v3

    const/high16 v3, 0x41000000    # 8.0f

    invoke-direct {v0, v3}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v3, v6

    iget-object v6, v0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    move-object/from16 v9, p1

    invoke-virtual {v9, v8, v11, v3, v6}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 624
    iget-object v3, v0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    const/4 v6, 0x0

    invoke-virtual {v3, v6}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 612
    add-int/lit8 v4, v4, 0x1

    const/4 v3, 0x0

    goto/16 :goto_1b

    .line 626
    :cond_f4
    return-void

    nop

    :array_f6
    .array-data 4
        0x0
        0x3ecccccd    # 0.4f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private drawCracks(Landroid/graphics/Canvas;IIJII)V
    .registers 24

    .line 701
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    new-instance v2, Ljava/util/Random;

    move-wide/from16 v3, p4

    invoke-direct {v2, v3, v4}, Ljava/util/Random;-><init>(J)V

    .line 702
    iget-object v3, v0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 703
    const v3, 0x3f4ccccd    # 0.8f

    invoke-direct {v0, v3}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v4

    const/4 v5, 0x1

    invoke-static {v5, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    int-to-float v4, v4

    .line 704
    const/4 v5, 0x0

    :goto_20
    const/4 v6, 0x6

    if-ge v5, v6, :cond_93

    .line 705
    move/from16 v6, p3

    int-to-float v7, v6

    invoke-virtual {v2}, Ljava/util/Random;->nextFloat()F

    move-result v8

    mul-float/2addr v8, v3

    const v9, 0x3dcccccd    # 0.1f

    add-float/2addr v8, v9

    mul-float/2addr v7, v8

    .line 706
    invoke-virtual {v2}, Ljava/util/Random;->nextFloat()F

    move-result v8

    move/from16 v9, p2

    int-to-float v10, v9

    mul-float/2addr v8, v10

    mul-float/2addr v8, v3

    .line 707
    invoke-virtual {v2}, Ljava/util/Random;->nextFloat()F

    move-result v11

    const v12, 0x3e4ccccd    # 0.2f

    mul-float/2addr v11, v12

    const v12, 0x3d75c28f    # 0.06f

    add-float/2addr v11, v12

    mul-float/2addr v10, v11

    .line 708
    new-instance v11, Landroid/graphics/Path;

    invoke-direct {v11}, Landroid/graphics/Path;-><init>()V

    .line 709
    invoke-virtual {v11, v8, v7}, Landroid/graphics/Path;->moveTo(FF)V

    .line 710
    nop

    .line 711
    const/high16 v12, 0x40c00000    # 6.0f

    move v13, v12

    :goto_52
    cmpg-float v14, v13, v10

    if-gez v14, :cond_69

    .line 712
    invoke-virtual {v2}, Ljava/util/Random;->nextFloat()F

    move-result v14

    const/high16 v15, 0x3f000000    # 0.5f

    sub-float/2addr v14, v15

    const v15, 0x4019999a    # 2.4f

    mul-float/2addr v14, v15

    add-float/2addr v7, v14

    .line 713
    add-float v14, v8, v13

    invoke-virtual {v11, v14, v7}, Landroid/graphics/Path;->lineTo(FF)V

    .line 711
    add-float/2addr v13, v12

    goto :goto_52

    .line 715
    :cond_69
    iget-object v7, v0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v7, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 716
    iget-object v7, v0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    move/from16 v8, p6

    invoke-virtual {v7, v8}, Landroid/graphics/Paint;->setColor(I)V

    .line 717
    iget-object v7, v0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v11, v7}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 718
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    .line 719
    const/4 v7, 0x0

    invoke-virtual {v1, v7, v4}, Landroid/graphics/Canvas;->translate(FF)V

    .line 720
    iget-object v7, v0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    move/from16 v10, p7

    invoke-virtual {v7, v10}, Landroid/graphics/Paint;->setColor(I)V

    .line 721
    iget-object v7, v0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v11, v7}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 722
    invoke-virtual {v1}, Landroid/graphics/Canvas;->restore()V

    .line 704
    add-int/lit8 v5, v5, 0x1

    goto :goto_20

    .line 724
    :cond_93
    iget-object v1, v0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 725
    return-void
.end method

.method private drawHardcover(Landroid/graphics/Canvas;Landroid/graphics/RectF;Landroid/graphics/Bitmap;Lcom/folha/reader/Book;)V
    .registers 36

    .line 383
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v7, p3

    move-object/from16 v8, p4

    const/high16 v3, 0x41300000    # 11.0f

    invoke-direct {v0, v3}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v2}, Landroid/graphics/RectF;->width()F

    move-result v4

    const v9, 0x3d8f5c29    # 0.07f

    mul-float/2addr v4, v9

    invoke-static {v3, v4}, Ljava/lang/Math;->max(FF)F

    move-result v10

    .line 384
    invoke-direct {v0, v8}, Lcom/folha/reader/CarouselView;->spineColor(Lcom/folha/reader/Book;)I

    move-result v11

    .line 385
    const v3, -0xebf3fa

    const/high16 v4, 0x3f000000    # 0.5f

    invoke-direct {v0, v11, v3, v4}, Lcom/folha/reader/CarouselView;->blend(IIF)I

    move-result v18

    .line 387
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    .line 388
    mul-float/2addr v4, v10

    const/4 v12, 0x0

    invoke-virtual {v1, v4, v12}, Landroid/graphics/Canvas;->translate(FF)V

    .line 390
    iget v3, v2, Landroid/graphics/RectF;->left:F

    sub-float v13, v3, v10

    .line 391
    iget v14, v2, Landroid/graphics/RectF;->top:F

    .line 392
    iget v15, v2, Landroid/graphics/RectF;->right:F

    .line 393
    iget v5, v2, Landroid/graphics/RectF;->bottom:F

    .line 394
    add-float v4, v13, v10

    .line 395
    new-instance v2, Landroid/graphics/RectF;

    invoke-direct {v2, v13, v14, v15, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 397
    iget-object v3, v0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    sget-object v6, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v6}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 398
    iget-object v3, v0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    const/4 v6, 0x0

    invoke-virtual {v3, v6}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 399
    iget-object v3, v0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    const/high16 v6, 0x77000000

    invoke-virtual {v3, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 400
    new-instance v3, Landroid/graphics/RectF;

    const/high16 v6, 0x40c00000    # 6.0f

    move/from16 v27, v9

    invoke-direct {v0, v6}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v9

    int-to-float v9, v9

    add-float/2addr v9, v13

    const/high16 v6, 0x41100000    # 9.0f

    invoke-direct {v0, v6}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v6

    int-to-float v6, v6

    add-float/2addr v6, v14

    const/high16 v12, 0x40e00000    # 7.0f

    move-object/from16 v19, v2

    invoke-direct {v0, v12}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v2

    int-to-float v2, v2

    add-float/2addr v2, v15

    const/high16 v12, 0x41200000    # 10.0f

    move/from16 v22, v4

    invoke-direct {v0, v12}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v4

    int-to-float v4, v4

    add-float/2addr v4, v5

    invoke-direct {v3, v9, v6, v2, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 401
    const/high16 v2, 0x40e00000    # 7.0f

    invoke-direct {v0, v2}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v4

    int-to-float v4, v4

    invoke-direct {v0, v2}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v2

    int-to-float v2, v2

    iget-object v6, v0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    .line 400
    invoke-virtual {v1, v3, v4, v2, v6}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 403
    iget-object v2, v0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    const/4 v9, -0x1

    const v3, 0x3e99999a    # 0.3f

    invoke-direct {v0, v11, v9, v3}, Lcom/folha/reader/CarouselView;->blend(IIF)I

    move-result v4

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 404
    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {v0, v2}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v4

    int-to-float v4, v4

    sub-float v4, v15, v4

    const/high16 v6, 0x40400000    # 3.0f

    invoke-direct {v0, v6}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v6

    int-to-float v6, v6

    add-float/2addr v6, v14

    const/high16 v9, 0x40000000    # 2.0f

    invoke-direct {v0, v9}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v2

    int-to-float v2, v2

    add-float/2addr v2, v15

    move/from16 v23, v3

    move v3, v6

    iget-object v6, v0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    move/from16 v28, v4

    move v4, v2

    move/from16 v2, v28

    move-object/from16 v29, v19

    move/from16 v28, v22

    move/from16 v30, v23

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 405
    invoke-direct {v0, v9}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v1

    int-to-float v1, v1

    add-float v2, v13, v1

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-direct {v0, v1}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v3

    int-to-float v3, v3

    sub-float v3, v5, v3

    invoke-direct {v0, v9}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v4

    int-to-float v4, v4

    add-float/2addr v4, v15

    invoke-direct {v0, v9}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v6

    int-to-float v6, v6

    add-float/2addr v6, v5

    move/from16 v16, v5

    move v5, v6

    iget-object v6, v0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    move/from16 v21, v10

    move/from16 v9, v16

    move v10, v1

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 407
    new-instance v2, Landroid/graphics/RectF;

    move/from16 v4, v28

    invoke-direct {v2, v4, v14, v15, v9}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 408
    iget-object v3, v0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    move v5, v12

    new-instance v12, Landroid/graphics/LinearGradient;

    move v6, v13

    iget v13, v2, Landroid/graphics/RectF;->left:F

    move v15, v14

    iget v14, v2, Landroid/graphics/RectF;->top:F

    move/from16 v16, v15

    iget v15, v2, Landroid/graphics/RectF;->right:F

    iget v5, v2, Landroid/graphics/RectF;->bottom:F

    .line 409
    const v10, 0x3da3d70a    # 0.08f

    move/from16 v22, v4

    const/4 v4, -0x1

    invoke-direct {v0, v11, v4, v10}, Lcom/folha/reader/CarouselView;->blend(IIF)I

    move-result v10

    const/high16 v4, 0x41200000    # 10.0f

    sget-object v19, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move/from16 v17, v10

    move/from16 v10, v16

    move/from16 v16, v5

    move v5, v4

    const/4 v4, 0x0

    invoke-direct/range {v12 .. v19}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    .line 408
    move-object v13, v12

    move/from16 v12, v18

    invoke-virtual {v3, v13}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 410
    iget-object v3, v0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 411
    iget-object v3, v0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    const/4 v13, 0x0

    invoke-virtual {v3, v13}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 413
    iget-object v3, v8, Lcom/folha/reader/Book;->id:Ljava/lang/String;

    if-nez v3, :cond_140

    const-wide/16 v14, 0x7

    goto :goto_147

    :cond_140
    iget-object v3, v8, Lcom/folha/reader/Book;->id:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v3

    int-to-long v14, v3

    :goto_147
    invoke-direct {v0, v1, v2, v14, v15}, Lcom/folha/reader/CarouselView;->drawLeather(Landroid/graphics/Canvas;Landroid/graphics/RectF;J)V

    .line 415
    const v3, 0x3f4ccccd    # 0.8f

    mul-float v3, v3, v21

    const/high16 v8, 0x40c00000    # 6.0f

    invoke-direct {v0, v8}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v8

    int-to-float v8, v8

    invoke-static {v3, v8}, Ljava/lang/Math;->min(FF)F

    move-result v3

    .line 416
    new-instance v8, Landroid/graphics/Path;

    invoke-direct {v8}, Landroid/graphics/Path;-><init>()V

    .line 417
    new-instance v14, Landroid/graphics/RectF;

    move/from16 v17, v4

    const/high16 v15, 0x40000000    # 2.0f

    invoke-direct {v0, v15}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v4

    int-to-float v4, v4

    add-float/2addr v4, v10

    invoke-direct {v0, v15}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v5

    int-to-float v5, v5

    add-float v5, v22, v5

    invoke-direct {v0, v15}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v15

    int-to-float v15, v15

    sub-float v15, v9, v15

    invoke-direct {v14, v6, v4, v5, v15}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/16 v4, 0x8

    new-array v4, v4, [F

    const/4 v15, 0x0

    aput v3, v4, v15

    const/4 v5, 0x1

    aput v3, v4, v5

    const/4 v5, 0x2

    aput v17, v4, v5

    const/4 v5, 0x3

    aput v17, v4, v5

    const/16 v16, 0x4

    aput v17, v4, v16

    const/16 v16, 0x5

    aput v17, v4, v16

    const/16 v16, 0x6

    aput v3, v4, v16

    const/16 v16, 0x7

    aput v3, v4, v16

    sget-object v3, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v8, v14, v4, v3}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;[FLandroid/graphics/Path$Direction;)V

    .line 419
    iget-object v3, v0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    new-instance v19, Landroid/graphics/LinearGradient;

    .line 420
    const/high16 v4, -0x1000000

    const v14, 0x3e8f5c29    # 0.28f

    invoke-direct {v0, v12, v4, v14}, Lcom/folha/reader/CarouselView;->blend(IIF)I

    move-result v24

    const v4, 0x3d23d70a    # 0.04f

    const/4 v12, -0x1

    invoke-direct {v0, v11, v12, v4}, Lcom/folha/reader/CarouselView;->blend(IIF)I

    move-result v25

    sget-object v26, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/16 v21, 0x0

    const/16 v23, 0x0

    move/from16 v20, v6

    invoke-direct/range {v19 .. v26}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    .line 419
    move-object/from16 v4, v19

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 421
    iget-object v3, v0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v8, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 422
    iget-object v3, v0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v3, v13}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 423
    iget-object v3, v0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    const v4, 0x3affffff

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 424
    const v8, 0x40266666    # 2.6f

    invoke-direct {v0, v8}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v3

    int-to-float v3, v3

    add-float v3, v20, v3

    const/high16 v4, 0x40a00000    # 5.0f

    invoke-direct {v0, v4}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v6

    int-to-float v6, v6

    add-float v14, v10, v6

    const v6, 0x406ccccd    # 3.7f

    invoke-direct {v0, v6}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v6

    int-to-float v6, v6

    add-float v6, v20, v6

    invoke-direct {v0, v4}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v4

    int-to-float v4, v4

    sub-float v4, v9, v4

    move v12, v5

    move v5, v4

    move v4, v6

    iget-object v6, v0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    move v15, v12

    move-object v12, v2

    move v2, v3

    move v3, v14

    move v14, v15

    const/high16 v15, 0x41200000    # 10.0f

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 425
    const/4 v1, 0x0

    :goto_20c
    if-ge v1, v14, :cond_26b

    .line 426
    sub-float v5, v9, v10

    int-to-float v2, v1

    mul-float v2, v2, v30

    const v3, 0x3e4ccccd    # 0.2f

    add-float/2addr v2, v3

    mul-float/2addr v5, v2

    add-float v3, v10, v5

    .line 427
    iget-object v2, v0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    const/high16 v4, 0x45000000    # 2048.0f

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 428
    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {v0, v2}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v4

    int-to-float v2, v4

    add-float v2, v20, v2

    invoke-direct {v0, v8}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v4

    int-to-float v4, v4

    add-float v5, v3, v4

    iget-object v6, v0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    move/from16 v16, v1

    move/from16 v4, v22

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 429
    iget-object v1, v0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    const v2, 0x36ffffff

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 430
    const/high16 v1, 0x3f800000    # 1.0f

    invoke-direct {v0, v1}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v2

    int-to-float v1, v2

    add-float v2, v20, v1

    invoke-direct {v0, v8}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v1

    int-to-float v1, v1

    add-float/2addr v1, v3

    const v4, 0x4059999a    # 3.4f

    invoke-direct {v0, v4}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v4

    int-to-float v4, v4

    add-float v5, v3, v4

    iget-object v6, v0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    move v3, v1

    move/from16 v4, v22

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 425
    add-int/lit8 v2, v16, 0x1

    move v1, v2

    goto :goto_20c

    .line 433
    :cond_26b
    move-object/from16 v1, p1

    invoke-direct {v0, v15}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v12}, Landroid/graphics/RectF;->width()F

    move-result v3

    mul-float v3, v3, v27

    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v2

    .line 434
    new-instance v8, Landroid/graphics/RectF;

    iget v3, v12, Landroid/graphics/RectF;->left:F

    add-float/2addr v3, v2

    iget v4, v12, Landroid/graphics/RectF;->top:F

    add-float/2addr v4, v2

    iget v5, v12, Landroid/graphics/RectF;->right:F

    sub-float/2addr v5, v2

    iget v6, v12, Landroid/graphics/RectF;->bottom:F

    sub-float/2addr v6, v2

    invoke-direct {v8, v3, v4, v5, v6}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 435
    if-eqz v7, :cond_2d1

    .line 436
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    .line 437
    new-instance v2, Landroid/graphics/Path;

    invoke-direct {v2}, Landroid/graphics/Path;-><init>()V

    .line 438
    const/high16 v3, 0x40200000    # 2.5f

    invoke-direct {v0, v3}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v4

    int-to-float v4, v4

    invoke-direct {v0, v3}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v3

    int-to-float v3, v3

    sget-object v5, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v2, v8, v4, v3, v5}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    .line 439
    invoke-virtual {v1, v2}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 440
    iget-object v2, v0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    const/16 v3, 0xff

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 441
    iget-object v2, v0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v7, v13, v8, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 442
    iget-object v2, v0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v2, v11}, Landroid/graphics/Paint;->setColor(I)V

    .line 443
    iget-object v2, v0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    const/16 v4, 0x1a

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 444
    iget-object v2, v0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v8, v2}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 445
    iget-object v2, v0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 446
    invoke-virtual {v1}, Landroid/graphics/Canvas;->restore()V

    .line 447
    goto :goto_2fb

    .line 448
    :cond_2d1
    iget-object v2, v0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    new-instance v14, Landroid/graphics/LinearGradient;

    iget v15, v8, Landroid/graphics/RectF;->left:F

    iget v3, v8, Landroid/graphics/RectF;->top:F

    iget v4, v8, Landroid/graphics/RectF;->right:F

    iget v5, v8, Landroid/graphics/RectF;->bottom:F

    const v20, -0xe9f0f7

    sget-object v21, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const v19, -0xd1deea

    move/from16 v16, v3

    move/from16 v17, v4

    move/from16 v18, v5

    invoke-direct/range {v14 .. v21}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v2, v14}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 450
    iget-object v2, v0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v8, v2}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 451
    iget-object v2, v0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v2, v13}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 454
    :goto_2fb
    iget-object v2, v0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 455
    iget-object v2, v0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    const v3, 0x3fa66666    # 1.3f

    invoke-direct {v0, v3}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 456
    iget-object v2, v0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    const/high16 v3, 0x70000000

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 457
    iget v2, v8, Landroid/graphics/RectF;->left:F

    const/high16 v3, 0x3fc00000    # 1.5f

    invoke-direct {v0, v3}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v4

    int-to-float v4, v4

    sub-float/2addr v2, v4

    iget v4, v8, Landroid/graphics/RectF;->top:F

    invoke-direct {v0, v3}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v5

    int-to-float v5, v5

    sub-float/2addr v4, v5

    iget v5, v8, Landroid/graphics/RectF;->right:F

    .line 458
    invoke-direct {v0, v3}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v6

    int-to-float v6, v6

    add-float/2addr v5, v6

    iget v6, v8, Landroid/graphics/RectF;->bottom:F

    invoke-direct {v0, v3}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v3

    int-to-float v3, v3

    add-float/2addr v6, v3

    move v3, v4

    move v4, v5

    move v5, v6

    iget-object v6, v0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    .line 457
    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 459
    iget-object v1, v0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    const v2, 0x44ffffff    # 2047.9999f

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 460
    iget v1, v8, Landroid/graphics/RectF;->left:F

    const v2, 0x3f8ccccd    # 1.1f

    invoke-direct {v0, v2}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v3

    int-to-float v3, v3

    add-float/2addr v1, v3

    iget v3, v8, Landroid/graphics/RectF;->top:F

    invoke-direct {v0, v2}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v4

    int-to-float v4, v4

    add-float/2addr v3, v4

    iget v4, v8, Landroid/graphics/RectF;->right:F

    .line 461
    invoke-direct {v0, v2}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v5

    int-to-float v5, v5

    sub-float/2addr v4, v5

    iget v5, v8, Landroid/graphics/RectF;->bottom:F

    invoke-direct {v0, v2}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v2

    int-to-float v2, v2

    sub-float/2addr v5, v2

    iget-object v6, v0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    .line 460
    move v2, v1

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 462
    iget-object v1, v0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {v0, v2}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 463
    iget-object v1, v0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    const v2, 0x55ffefd0

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 464
    iget v1, v8, Landroid/graphics/RectF;->left:F

    const v2, 0x40666666    # 3.6f

    invoke-direct {v0, v2}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v3

    int-to-float v3, v3

    sub-float/2addr v1, v3

    iget v3, v8, Landroid/graphics/RectF;->top:F

    invoke-direct {v0, v2}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v4

    int-to-float v4, v4

    sub-float/2addr v3, v4

    iget v4, v8, Landroid/graphics/RectF;->right:F

    .line 465
    invoke-direct {v0, v2}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v5

    int-to-float v5, v5

    add-float/2addr v4, v5

    iget v5, v8, Landroid/graphics/RectF;->bottom:F

    invoke-direct {v0, v2}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v2

    int-to-float v2, v2

    add-float/2addr v5, v2

    iget-object v6, v0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    .line 464
    move v2, v1

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 466
    iget-object v2, v0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 468
    move-object/from16 v2, v29

    invoke-direct {v0, v1, v2}, Lcom/folha/reader/CarouselView;->drawLightOutline(Landroid/graphics/Canvas;Landroid/graphics/RectF;)V

    .line 469
    invoke-virtual {v1}, Landroid/graphics/Canvas;->restore()V

    .line 470
    return-void
.end method

.method private drawLamp(Landroid/graphics/Canvas;IIFF)V
    .registers 26

    .line 321
    move-object/from16 v0, p0

    move/from16 v1, p4

    float-to-double v7, v1

    const-wide v1, 0x3feb333333333333L    # 0.85

    mul-double/2addr v1, v7

    invoke-static {v1, v2}, Ljava/lang/Math;->sin(D)D

    move-result-wide v1

    double-to-float v1, v1

    const/high16 v2, 0x40e00000    # 7.0f

    invoke-direct {v0, v2}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v1, v2

    .line 322
    move/from16 v2, p2

    int-to-float v9, v2

    const/high16 v2, 0x40000000    # 2.0f

    div-float v2, v9, v2

    add-float v11, v2, v1

    .line 323
    move/from16 v1, p3

    int-to-float v10, v1

    const v1, 0x3d3851ec    # 0.045f

    mul-float v14, v10, v1

    .line 324
    iget-object v1, v0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    const v2, -0xe4ecf4

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 325
    const/high16 v1, 0x3f800000    # 1.0f

    invoke-direct {v0, v1}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v2

    int-to-float v2, v2

    sub-float v2, v11, v2

    invoke-direct {v0, v1}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v1

    int-to-float v1, v1

    add-float v4, v11, v1

    iget-object v6, v0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    const/4 v3, 0x0

    move-object/from16 v1, p1

    move v5, v14

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 326
    move v12, v5

    new-instance v2, Landroid/graphics/Path;

    invoke-direct {v2}, Landroid/graphics/Path;-><init>()V

    .line 327
    const/high16 v3, 0x42000000    # 32.0f

    invoke-direct {v0, v3}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v4

    int-to-float v4, v4

    sub-float v4, v11, v4

    const/high16 v5, 0x41800000    # 16.0f

    invoke-direct {v0, v5}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v6

    int-to-float v6, v6

    add-float v14, v12, v6

    invoke-virtual {v2, v4, v14}, Landroid/graphics/Path;->moveTo(FF)V

    .line 328
    invoke-direct {v0, v3}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v4

    int-to-float v4, v4

    add-float/2addr v4, v11

    invoke-direct {v0, v5}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v5

    int-to-float v5, v5

    add-float v14, v12, v5

    invoke-virtual {v2, v4, v14}, Landroid/graphics/Path;->lineTo(FF)V

    .line 329
    const/high16 v13, 0x41600000    # 14.0f

    invoke-direct {v0, v13}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v4

    int-to-float v4, v4

    add-float/2addr v4, v11

    invoke-virtual {v2, v4, v12}, Landroid/graphics/Path;->lineTo(FF)V

    .line 330
    invoke-direct {v0, v13}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v4

    int-to-float v4, v4

    sub-float v4, v11, v4

    invoke-virtual {v2, v4, v12}, Landroid/graphics/Path;->lineTo(FF)V

    .line 331
    invoke-virtual {v2}, Landroid/graphics/Path;->close()V

    .line 332
    iget-object v4, v0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    const v5, -0xc4d5e7

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 333
    iget-object v4, v0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v4}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 334
    iget-object v2, v0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    const v4, -0xa4bad4

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 335
    invoke-direct {v0, v3}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v2

    int-to-float v2, v2

    sub-float v2, v11, v2

    invoke-direct {v0, v13}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v4

    int-to-float v4, v4

    add-float v14, v12, v4

    invoke-direct {v0, v3}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v3

    int-to-float v3, v3

    add-float v4, v11, v3

    const/high16 v3, 0x41880000    # 17.0f

    invoke-direct {v0, v3}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v3

    int-to-float v3, v3

    add-float v5, v12, v3

    iget-object v6, v0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    move v3, v14

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 336
    const-wide v2, 0x4015333333333333L    # 5.3

    mul-double/2addr v2, v7

    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    double-to-float v2, v2

    const v3, 0x3df5c28f    # 0.12f

    mul-float/2addr v2, v3

    const v3, 0x3f6147ae    # 0.88f

    add-float/2addr v2, v3

    const-wide v3, 0x4027666666666666L    # 11.7

    mul-double/2addr v7, v3

    invoke-static {v7, v8}, Ljava/lang/Math;->sin(D)D

    move-result-wide v3

    double-to-float v3, v3

    const v4, 0x3d75c28f    # 0.06f

    mul-float/2addr v3, v4

    add-float/2addr v2, v3

    .line 337
    iget-object v3, v0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    move v4, v10

    new-instance v10, Landroid/graphics/RadialGradient;

    const/high16 v5, 0x41a00000    # 20.0f

    invoke-direct {v0, v5}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v6

    int-to-float v6, v6

    add-float v14, v12, v6

    const/high16 v6, 0x41d00000    # 26.0f

    invoke-direct {v0, v6}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v7

    int-to-float v7, v7

    mul-float/2addr v7, v2

    const/16 v8, -0x417

    const v15, -0x19002676

    const v13, 0x66ffb84d

    const/4 v6, 0x0

    filled-new-array {v8, v15, v13, v6}, [I

    move-result-object v8

    const/4 v13, 0x4

    new-array v15, v13, [F

    fill-array-data v15, :array_214

    sget-object v16, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move v13, v7

    move v7, v12

    move v12, v14

    move-object v14, v8

    const/high16 v8, 0x41600000    # 14.0f

    invoke-direct/range {v10 .. v16}, Landroid/graphics/RadialGradient;-><init>(FFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v3, v10}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 340
    invoke-direct {v0, v5}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v3

    int-to-float v3, v3

    add-float v14, v7, v3

    const/high16 v3, 0x41d00000    # 26.0f

    invoke-direct {v0, v3}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v3, v2

    iget-object v5, v0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v11, v14, v3, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 341
    iget-object v3, v0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    const/4 v10, 0x0

    invoke-virtual {v3, v10}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 343
    new-instance v3, Landroid/graphics/Path;

    invoke-direct {v3}, Landroid/graphics/Path;-><init>()V

    .line 344
    invoke-direct {v0, v8}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v5

    int-to-float v5, v5

    sub-float v5, v11, v5

    const/high16 v12, 0x41200000    # 10.0f

    invoke-direct {v0, v12}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v13

    int-to-float v13, v13

    add-float v14, v7, v13

    invoke-virtual {v3, v5, v14}, Landroid/graphics/Path;->moveTo(FF)V

    .line 345
    invoke-direct {v0, v8}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v5

    int-to-float v5, v5

    add-float/2addr v5, v11

    invoke-direct {v0, v12}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v8

    int-to-float v8, v8

    add-float v14, v7, v8

    invoke-virtual {v3, v5, v14}, Landroid/graphics/Path;->lineTo(FF)V

    .line 346
    const/high16 v5, 0x434d0000    # 205.0f

    invoke-direct {v0, v5}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v8

    int-to-float v8, v8

    add-float/2addr v8, v11

    const/high16 v12, 0x42200000    # 40.0f

    invoke-direct {v0, v12}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v13

    int-to-float v13, v13

    add-float v13, p5, v13

    invoke-virtual {v3, v8, v13}, Landroid/graphics/Path;->lineTo(FF)V

    .line 347
    invoke-direct {v0, v5}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v5

    int-to-float v5, v5

    sub-float/2addr v11, v5

    invoke-direct {v0, v12}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v5

    int-to-float v5, v5

    add-float v5, p5, v5

    invoke-virtual {v3, v11, v5}, Landroid/graphics/Path;->lineTo(FF)V

    .line 348
    invoke-virtual {v3}, Landroid/graphics/Path;->close()V

    .line 349
    const/high16 v5, 0x42bc0000    # 94.0f

    mul-float/2addr v5, v2

    float-to-int v5, v5

    .line 350
    iget-object v8, v0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    new-instance v11, Landroid/graphics/LinearGradient;

    invoke-direct {v0, v12}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v12

    int-to-float v12, v12

    add-float v16, p5, v12

    .line 351
    const/16 v12, 0xff

    const/16 v13, 0xea

    const/16 v14, 0xb2

    invoke-static {v5, v12, v13, v14}, Landroid/graphics/Color;->argb(IIII)I

    move-result v13

    div-int/lit8 v14, v5, 0x2

    const/16 v15, 0xd8

    const/16 v6, 0x96

    invoke-static {v14, v12, v15, v6}, Landroid/graphics/Color;->argb(IIII)I

    move-result v6

    div-int/lit8 v5, v5, 0x5

    .line 352
    const/16 v14, 0xcd

    const/16 v15, 0x8c

    invoke-static {v5, v12, v14, v15}, Landroid/graphics/Color;->argb(IIII)I

    move-result v5

    filled-new-array {v13, v6, v5}, [I

    move-result-object v17

    const/4 v5, 0x3

    new-array v5, v5, [F

    fill-array-data v5, :array_220

    sget-object v19, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v13, 0x0

    const/4 v15, 0x0

    move-object/from16 v18, v5

    move v5, v12

    move v6, v14

    move v14, v7

    move-object v12, v11

    invoke-direct/range {v12 .. v19}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    .line 350
    invoke-virtual {v8, v12}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 354
    iget-object v7, v0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v7}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 355
    iget-object v3, v0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v3, v10}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 357
    iget-object v3, v0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    new-instance v11, Landroid/graphics/LinearGradient;

    const v7, 0x3f0ccccd    # 0.55f

    mul-float v15, v4, v7

    const/high16 v4, 0x42680000    # 58.0f

    mul-float/2addr v2, v4

    float-to-int v2, v2

    .line 358
    const/16 v4, 0xf0

    invoke-static {v2, v5, v4, v6}, Landroid/graphics/Color;->argb(IIII)I

    move-result v2

    const/4 v4, 0x0

    filled-new-array {v2, v4}, [I

    move-result-object v16

    const/4 v2, 0x2

    new-array v2, v2, [F

    fill-array-data v2, :array_22a

    sget-object v18, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v12, 0x0

    const/4 v14, 0x0

    move-object/from16 v17, v2

    invoke-direct/range {v11 .. v18}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    .line 357
    invoke-virtual {v3, v11}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 360
    const/4 v3, 0x0

    iget-object v6, v0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    const/4 v2, 0x0

    move v4, v9

    move v5, v15

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 361
    iget-object v1, v0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v10}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 362
    return-void

    nop

    :array_214
    .array-data 4
        0x0
        0x3e99999a    # 0.3f
        0x3f19999a    # 0.6f
        0x3f800000    # 1.0f
    .end array-data

    :array_220
    .array-data 4
        0x0
        0x3f000000    # 0.5f
        0x3f800000    # 1.0f
    .end array-data

    :array_22a
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private drawLamp(Landroid/graphics/Canvas;IIFFFF)V
    .registers 16

    .line 728
    iget-boolean v0, p0, Lcom/folha/reader/CarouselView;->homeDark:Z

    if-eqz v0, :cond_7

    const/16 v0, 0x38

    goto :goto_9

    :cond_7
    const/16 v0, 0x30

    :goto_9
    int-to-float v0, v0

    mul-float/2addr v0, p7

    float-to-int p7, v0

    .line 729
    iget-object v0, p0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    new-instance v1, Landroid/graphics/RadialGradient;

    .line 730
    const/16 v2, 0xff

    const/16 v3, 0xd0

    const/16 v4, 0x78

    invoke-static {p7, v2, v3, v4}, Landroid/graphics/Color;->argb(IIII)I

    move-result v3

    const/4 v4, 0x3

    div-int/2addr p7, v4

    const/16 v5, 0xb0

    const/16 v6, 0x54

    invoke-static {p7, v2, v5, v6}, Landroid/graphics/Color;->argb(IIII)I

    move-result p7

    const/4 v2, 0x0

    filled-new-array {v3, p7, v2}, [I

    move-result-object v5

    new-array v6, v4, [F

    fill-array-data v6, :array_4a

    sget-object v7, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move v2, p4

    move v3, p5

    move v4, p6

    invoke-direct/range {v1 .. v7}, Landroid/graphics/RadialGradient;-><init>(FFF[I[FLandroid/graphics/Shader$TileMode;)V

    .line 729
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 732
    int-to-float p4, p2

    int-to-float p5, p3

    iget-object p6, p0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    const/4 p2, 0x0

    const/4 p3, 0x0

    invoke-virtual/range {p1 .. p6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 733
    iget-object p1, p0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 734
    return-void

    nop

    :array_4a
    .array-data 4
        0x0
        0x3f000000    # 0.5f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private drawLeaf(Landroid/graphics/Canvas;FFFFI)V
    .registers 20

    .line 585
    move/from16 v6, p3

    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 586
    move/from16 v0, p5

    invoke-virtual {p1, v0, p2, v6}, Landroid/graphics/Canvas;->rotate(FFF)V

    .line 587
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    .line 588
    invoke-virtual {v0, p2, v6}, Landroid/graphics/Path;->moveTo(FF)V

    .line 589
    const v1, 0x3e99999a    # 0.3f

    mul-float v1, v1, p4

    add-float/2addr v1, p2

    const v2, 0x3ecccccd    # 0.4f

    mul-float v2, v2, p4

    sub-float v8, v6, v2

    const v3, 0x3f3851ec    # 0.72f

    mul-float v3, v3, p4

    add-float v9, p2, v3

    const v3, 0x3e851eb8    # 0.26f

    mul-float v3, v3, p4

    sub-float v10, v6, v3

    add-float v11, p2, p4

    move v7, v1

    move v12, v6

    move-object v6, v0

    invoke-virtual/range {v6 .. v12}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 590
    add-float v3, p3, v3

    add-float v4, p3, v2

    move v5, p2

    move/from16 v6, p3

    move v2, v3

    move v3, v1

    move v1, v9

    invoke-virtual/range {v0 .. v6}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 591
    move v7, v3

    iget-object v1, p0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 592
    iget-object v1, p0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    move/from16 v2, p6

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 593
    iget-object v1, p0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 595
    iget-object v0, p0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 596
    iget-object v0, p0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    const v1, 0x3f333333    # 0.7f

    invoke-direct {p0, v1}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 597
    iget-object v0, p0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    const v1, 0x1effffff

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 598
    const v0, 0x3e0f5c29    # 0.14f

    mul-float v0, v0, p4

    add-float v1, p2, v0

    const v0, 0x3f570a3d    # 0.84f

    mul-float v0, v0, p4

    add-float v3, p2, v0

    iget-object v5, p0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    move/from16 v4, p3

    move-object v0, p1

    move/from16 v2, p3

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 600
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    .line 601
    invoke-virtual {v0, p2, v2}, Landroid/graphics/Path;->moveTo(FF)V

    .line 602
    move v6, v2

    move v1, v7

    move v2, v8

    move v3, v9

    move v4, v10

    move v5, v11

    invoke-virtual/range {v0 .. v6}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 603
    iget-object v1, p0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    const v2, 0x3f19999a    # 0.6f

    invoke-direct {p0, v2}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 604
    iget-object v1, p0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    const v2, 0x18e9ddbf

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 605
    iget-object v1, p0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 606
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 607
    return-void
.end method

.method private drawLeather(Landroid/graphics/Canvas;Landroid/graphics/RectF;J)V
    .registers 15

    .line 473
    new-instance v0, Ljava/util/Random;

    invoke-direct {v0, p3, p4}, Ljava/util/Random;-><init>(J)V

    .line 474
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 475
    new-instance p3, Landroid/graphics/Path;

    invoke-direct {p3}, Landroid/graphics/Path;-><init>()V

    .line 476
    sget-object p4, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {p3, p2, p4}, Landroid/graphics/Path;->addRect(Landroid/graphics/RectF;Landroid/graphics/Path$Direction;)V

    .line 477
    invoke-virtual {p1, p3}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 478
    iget-object p3, p0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    const/4 p4, 0x0

    invoke-virtual {p3, p4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 479
    iget-object p3, p0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    sget-object p4, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p3, p4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 480
    iget-object p3, p0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    sget-object p4, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {p3, p4}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 481
    const/4 p3, 0x0

    move p4, p3

    :goto_2b
    const/16 v1, 0x1e

    const v2, 0x3f19999a    # 0.6f

    if-ge p4, v1, :cond_d1

    .line 482
    iget v1, p2, Landroid/graphics/RectF;->left:F

    invoke-virtual {v0}, Ljava/util/Random;->nextFloat()F

    move-result v3

    invoke-virtual {p2}, Landroid/graphics/RectF;->width()F

    move-result v4

    mul-float/2addr v3, v4

    add-float/2addr v1, v3

    .line 483
    iget v3, p2, Landroid/graphics/RectF;->top:F

    invoke-virtual {v0}, Ljava/util/Random;->nextFloat()F

    move-result v4

    invoke-virtual {p2}, Landroid/graphics/RectF;->height()F

    move-result v5

    mul-float/2addr v4, v5

    add-float/2addr v3, v4

    .line 484
    new-instance v4, Landroid/graphics/Path;

    invoke-direct {v4}, Landroid/graphics/Path;-><init>()V

    .line 485
    invoke-virtual {v4, v1, v3}, Landroid/graphics/Path;->moveTo(FF)V

    .line 486
    const/4 v5, 0x3

    invoke-virtual {v0, v5}, Ljava/util/Random;->nextInt(I)I

    move-result v5

    add-int/lit8 v5, v5, 0x2

    .line 487
    move v6, p3

    :goto_5a
    const/high16 v7, 0x3f000000    # 0.5f

    if-ge v6, v5, :cond_82

    .line 488
    invoke-virtual {v0}, Ljava/util/Random;->nextFloat()F

    move-result v8

    sub-float/2addr v8, v7

    invoke-virtual {p2}, Landroid/graphics/RectF;->width()F

    move-result v9

    mul-float/2addr v8, v9

    const v9, 0x3e23d70a    # 0.16f

    mul-float/2addr v8, v9

    add-float/2addr v1, v8

    .line 489
    invoke-virtual {v0}, Ljava/util/Random;->nextFloat()F

    move-result v8

    sub-float/2addr v8, v7

    invoke-virtual {p2}, Landroid/graphics/RectF;->height()F

    move-result v7

    mul-float/2addr v8, v7

    const v7, 0x3d4ccccd    # 0.05f

    mul-float/2addr v8, v7

    add-float/2addr v3, v8

    .line 490
    invoke-virtual {v4, v1, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 487
    add-int/lit8 v6, v6, 0x1

    goto :goto_5a

    .line 492
    :cond_82
    iget-object v1, p0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0}, Ljava/util/Random;->nextFloat()F

    move-result v3

    mul-float/2addr v3, v7

    add-float/2addr v3, v2

    invoke-direct {p0, v3}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v3

    int-to-float v3, v3

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-static {v5, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 493
    iget-object v1, p0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    const/high16 v3, 0x2e000000

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 494
    iget-object v1, p0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v4, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 495
    invoke-direct {p0, v2}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v1

    int-to-float v1, v1

    invoke-direct {p0, v2}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {p1, v1, v3}, Landroid/graphics/Canvas;->translate(FF)V

    .line 496
    iget-object v1, p0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    const v3, 0x14ffffff

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 497
    iget-object v1, p0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v4, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 498
    invoke-direct {p0, v2}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v1

    neg-int v1, v1

    int-to-float v1, v1

    invoke-direct {p0, v2}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v2

    neg-int v2, v2

    int-to-float v2, v2

    invoke-virtual {p1, v1, v2}, Landroid/graphics/Canvas;->translate(FF)V

    .line 481
    add-int/lit8 p4, p4, 0x1

    goto/16 :goto_2b

    .line 500
    :cond_d1
    iget-object p4, p0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p4, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 501
    nop

    :goto_d9
    const/16 p4, 0x5a

    if-ge p3, p4, :cond_118

    .line 502
    iget p4, p2, Landroid/graphics/RectF;->left:F

    invoke-virtual {v0}, Ljava/util/Random;->nextFloat()F

    move-result v1

    invoke-virtual {p2}, Landroid/graphics/RectF;->width()F

    move-result v3

    mul-float/2addr v1, v3

    add-float/2addr p4, v1

    .line 503
    iget v1, p2, Landroid/graphics/RectF;->top:F

    invoke-virtual {v0}, Ljava/util/Random;->nextFloat()F

    move-result v3

    invoke-virtual {p2}, Landroid/graphics/RectF;->height()F

    move-result v4

    mul-float/2addr v3, v4

    add-float/2addr v1, v3

    .line 504
    iget-object v3, p0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0}, Ljava/util/Random;->nextBoolean()Z

    move-result v4

    if-eqz v4, :cond_101

    const v4, 0x10ffffff

    goto :goto_103

    :cond_101
    const/high16 v4, 0x14000000

    :goto_103
    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 505
    invoke-virtual {v0}, Ljava/util/Random;->nextFloat()F

    move-result v3

    add-float/2addr v3, v2

    invoke-direct {p0, v3}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v3

    int-to-float v3, v3

    iget-object v4, p0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, p4, v1, v3, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 501
    add-int/lit8 p3, p3, 0x1

    goto :goto_d9

    .line 507
    :cond_118
    iget-object p2, p0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    sget-object p3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p2, p3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 508
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 509
    return-void
.end method

.method private drawLightOutline(Landroid/graphics/Canvas;Landroid/graphics/RectF;)V
    .registers 20

    .line 365
    move-object/from16 v0, p0

    move-object/from16 v1, p2

    iget v2, v1, Landroid/graphics/RectF;->top:F

    invoke-virtual {v1}, Landroid/graphics/RectF;->height()F

    move-result v3

    const/high16 v4, 0x3f000000    # 0.5f

    mul-float/2addr v3, v4

    add-float v8, v2, v3

    .line 366
    const v2, 0x3fd9999a    # 1.7f

    invoke-direct {v0, v2}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v2

    int-to-float v2, v2

    .line 368
    iget-object v3, v0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 369
    iget-object v3, v0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    new-instance v9, Landroid/graphics/LinearGradient;

    iget v10, v1, Landroid/graphics/RectF;->left:F

    iget v12, v1, Landroid/graphics/RectF;->right:F

    const v4, 0x14fff6e4

    const v5, -0x1700020a

    filled-new-array {v4, v5, v4}, [I

    move-result-object v14

    const/4 v4, 0x3

    new-array v15, v4, [F

    fill-array-data v15, :array_94

    sget-object v16, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v11, 0x0

    const/4 v13, 0x0

    invoke-direct/range {v9 .. v16}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v3, v9}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 372
    iget v11, v1, Landroid/graphics/RectF;->left:F

    iget v12, v1, Landroid/graphics/RectF;->top:F

    iget v13, v1, Landroid/graphics/RectF;->right:F

    iget v3, v1, Landroid/graphics/RectF;->top:F

    add-float v14, v3, v2

    iget-object v15, v0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    move-object/from16 v10, p1

    invoke-virtual/range {v10 .. v15}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 374
    iget-object v3, v0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    new-instance v4, Landroid/graphics/LinearGradient;

    iget v6, v1, Landroid/graphics/RectF;->top:F

    const v5, -0x2600143e

    const v7, 0xffe7b8

    filled-new-array {v5, v7}, [I

    move-result-object v9

    const/4 v5, 0x2

    new-array v10, v5, [F

    fill-array-data v10, :array_9e

    sget-object v11, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v5, 0x0

    const/4 v7, 0x0

    invoke-direct/range {v4 .. v11}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 377
    iget v5, v1, Landroid/graphics/RectF;->left:F

    iget v6, v1, Landroid/graphics/RectF;->top:F

    iget v3, v1, Landroid/graphics/RectF;->left:F

    add-float v7, v3, v2

    iget-object v9, v0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    move-object/from16 v4, p1

    invoke-virtual/range {v4 .. v9}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 378
    iget v3, v1, Landroid/graphics/RectF;->right:F

    sub-float v5, v3, v2

    iget v6, v1, Landroid/graphics/RectF;->top:F

    iget v7, v1, Landroid/graphics/RectF;->right:F

    iget-object v9, v0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    invoke-virtual/range {v4 .. v9}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 379
    iget-object v1, v0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 380
    return-void

    :array_94
    .array-data 4
        0x0
        0x3f000000    # 0.5f
        0x3f800000    # 1.0f
    .end array-data

    :array_9e
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private drawShelf(Landroid/graphics/Canvas;IF)V
    .registers 28

    .line 737
    move-object/from16 v0, p0

    move/from16 v1, p2

    iget-boolean v2, v0, Lcom/folha/reader/CarouselView;->homeDark:Z

    const/high16 v3, 0x40000000    # 2.0f

    const/high16 v4, 0x41500000    # 13.0f

    const/4 v5, 0x0

    const/4 v6, 0x3

    const/high16 v7, 0x3f800000    # 1.0f

    if-nez v2, :cond_7e

    .line 738
    invoke-direct {v0, v4}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v2

    int-to-float v2, v2

    .line 739
    iget-object v4, v0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    new-instance v8, Landroid/graphics/LinearGradient;

    add-float v13, p3, v2

    const v2, -0x4672a4

    const v9, -0x759dc8

    const v10, -0x264e7d

    filled-new-array {v10, v2, v9}, [I

    move-result-object v2

    new-array v14, v6, [F

    fill-array-data v14, :array_1f8

    sget-object v15, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v9, 0x0

    const/4 v11, 0x0

    move/from16 v10, p3

    move v12, v13

    move-object v13, v2

    invoke-direct/range {v8 .. v15}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    move v13, v12

    invoke-virtual {v4, v8}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 742
    int-to-float v12, v1

    iget-object v14, v0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    const/4 v10, 0x0

    move-object/from16 v9, p1

    move/from16 v11, p3

    invoke-virtual/range {v9 .. v14}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 743
    iget-object v1, v0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v5}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 744
    iget-object v1, v0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    const v2, -0x77000001

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 745
    invoke-direct {v0, v7}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v1

    int-to-float v1, v1

    add-float v20, p3, v1

    iget-object v1, v0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    const/16 v17, 0x0

    move-object/from16 v16, p1

    move/from16 v18, p3

    move-object/from16 v21, v1

    move/from16 v19, v12

    invoke-virtual/range {v16 .. v21}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 746
    iget-object v1, v0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    const/high16 v2, 0x44000000    # 512.0f

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 747
    invoke-direct {v0, v3}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v1

    int-to-float v1, v1

    sub-float v11, v13, v1

    iget-object v14, v0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    invoke-virtual/range {v9 .. v14}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 748
    return-void

    .line 750
    :cond_7e
    iget v2, v0, Lcom/folha/reader/CarouselView;->shelfStyle:I

    const/4 v8, 0x1

    const/4 v9, 0x0

    if-ne v2, v8, :cond_e1

    .line 751
    iget-object v2, v0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    new-instance v16, Landroid/graphics/LinearGradient;

    const/high16 v3, 0x41200000    # 10.0f

    invoke-direct {v0, v3}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v4

    int-to-float v4, v4

    add-float v20, p3, v4

    const v4, 0x66ffffff

    const v8, 0x14ffffff

    filled-new-array {v4, v8, v9}, [I

    move-result-object v21

    new-array v4, v6, [F

    fill-array-data v4, :array_202

    sget-object v23, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/16 v17, 0x0

    const/16 v19, 0x0

    move/from16 v18, p3

    move-object/from16 v22, v4

    invoke-direct/range {v16 .. v23}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    move-object/from16 v4, v16

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 754
    int-to-float v1, v1

    invoke-direct {v0, v3}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v2

    int-to-float v2, v2

    add-float v20, p3, v2

    iget-object v2, v0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    move-object/from16 v16, p1

    move/from16 v19, v1

    move-object/from16 v21, v2

    invoke-virtual/range {v16 .. v21}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 755
    iget-object v1, v0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v5}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 756
    iget-object v1, v0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    const v2, -0x66000001

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 757
    invoke-direct {v0, v7}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v1

    int-to-float v1, v1

    add-float v20, p3, v1

    iget-object v1, v0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    move-object/from16 v21, v1

    invoke-virtual/range {v16 .. v21}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 758
    return-void

    .line 760
    :cond_e1
    iget v2, v0, Lcom/folha/reader/CarouselView;->shelfStyle:I

    if-ne v2, v6, :cond_140

    .line 761
    iget-object v2, v0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    new-instance v16, Landroid/graphics/LinearGradient;

    const/high16 v3, 0x41e00000    # 28.0f

    invoke-direct {v0, v3}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v4

    int-to-float v4, v4

    add-float v20, p3, v4

    const/high16 v4, 0x73000000

    const/high16 v8, 0x26000000

    filled-new-array {v4, v8, v9}, [I

    move-result-object v21

    new-array v4, v6, [F

    fill-array-data v4, :array_20c

    sget-object v23, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/16 v17, 0x0

    const/16 v19, 0x0

    move/from16 v18, p3

    move-object/from16 v22, v4

    invoke-direct/range {v16 .. v23}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    move-object/from16 v4, v16

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 764
    int-to-float v1, v1

    invoke-direct {v0, v3}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v2

    int-to-float v2, v2

    add-float v20, p3, v2

    iget-object v2, v0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    move-object/from16 v16, p1

    move/from16 v19, v1

    move-object/from16 v21, v2

    invoke-virtual/range {v16 .. v21}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 765
    iget-object v1, v0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v5}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 766
    iget-object v1, v0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    const v2, 0x2effe6c2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 767
    invoke-direct {v0, v7}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v1

    int-to-float v1, v1

    add-float v20, p3, v1

    iget-object v1, v0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    move-object/from16 v21, v1

    invoke-virtual/range {v16 .. v21}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 768
    return-void

    .line 770
    :cond_140
    iget v2, v0, Lcom/folha/reader/CarouselView;->shelfStyle:I

    const/4 v10, 0x2

    if-ne v2, v10, :cond_147

    move v2, v8

    goto :goto_148

    :cond_147
    move v2, v9

    .line 771
    :goto_148
    iget v11, v0, Lcom/folha/reader/CarouselView;->shelfStyle:I

    const/4 v12, 0x4

    if-ne v11, v12, :cond_14f

    move v11, v8

    goto :goto_150

    :cond_14f
    move v11, v9

    .line 772
    :goto_150
    invoke-direct {v0, v4}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v4

    int-to-float v4, v4

    .line 773
    iget-object v12, v0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    new-instance v16, Landroid/graphics/LinearGradient;

    add-float v20, p3, v4

    .line 774
    if-eqz v11, :cond_171

    new-array v2, v6, [I

    const v4, -0xb1a3ce

    aput v4, v2, v9

    const v4, -0xccbfe0

    aput v4, v2, v8

    const v4, -0xe9e2f4

    aput v4, v2, v10

    move-object/from16 v21, v2

    goto :goto_19a

    .line 775
    :cond_171
    if-eqz v2, :cond_187

    new-array v2, v6, [I

    const v4, -0x75a4cd

    aput v4, v2, v9

    const v4, -0xa3c4e2

    aput v4, v2, v8

    const v4, -0xc5dbef

    aput v4, v2, v10

    move-object/from16 v21, v2

    goto :goto_19a

    .line 776
    :cond_187
    new-array v2, v6, [I

    const v4, -0xa7bfd6

    aput v4, v2, v9

    const v4, -0xc5d5e5

    aput v4, v2, v8

    const v4, -0xe3ebf3

    aput v4, v2, v10

    move-object/from16 v21, v2

    :goto_19a
    new-array v2, v6, [F

    fill-array-data v2, :array_216

    sget-object v23, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/16 v17, 0x0

    const/16 v19, 0x0

    move/from16 v18, p3

    move-object/from16 v22, v2

    invoke-direct/range {v16 .. v23}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    .line 773
    move-object/from16 v2, v16

    invoke-virtual {v12, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 778
    int-to-float v1, v1

    iget-object v2, v0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    move-object/from16 v16, p1

    move/from16 v19, v1

    move-object/from16 v21, v2

    invoke-virtual/range {v16 .. v21}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 779
    move/from16 v1, v20

    iget-object v2, v0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 780
    iget-object v2, v0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    const v4, 0x33ffe6c2

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 781
    invoke-direct {v0, v7}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v2

    int-to-float v2, v2

    add-float v20, p3, v2

    iget-object v2, v0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    move-object/from16 v21, v2

    invoke-virtual/range {v16 .. v21}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 782
    iget-object v2, v0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    const/high16 v4, 0x66000000

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 783
    invoke-direct {v0, v3}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v2

    int-to-float v2, v2

    sub-float v17, v1, v2

    iget-object v2, v0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    const/16 v16, 0x0

    move-object/from16 v15, p1

    move-object/from16 v20, v2

    move/from16 v18, v19

    move/from16 v19, v1

    invoke-virtual/range {v15 .. v20}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 784
    return-void

    :array_1f8
    .array-data 4
        0x0
        0x3ee66666    # 0.45f
        0x3f800000    # 1.0f
    .end array-data

    :array_202
    .array-data 4
        0x0
        0x3ecccccd    # 0.4f
        0x3f800000    # 1.0f
    .end array-data

    :array_20c
    .array-data 4
        0x0
        0x3ecccccd    # 0.4f
        0x3f800000    # 1.0f
    .end array-data

    :array_216
    .array-data 4
        0x0
        0x3ee66666    # 0.45f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private drawSpine(Landroid/graphics/Canvas;Lcom/folha/reader/Book;FFFFI)V
    .registers 24

    .line 808
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v7, p2

    move/from16 v2, p5

    move/from16 v3, p6

    invoke-direct {v0, v7}, Lcom/folha/reader/CarouselView;->spineColor(Lcom/folha/reader/Book;)I

    move-result v4

    .line 809
    const v5, -0xedf2f8

    const v6, 0x3f0ccccd    # 0.55f

    invoke-direct {v0, v4, v5, v6}, Lcom/folha/reader/CarouselView;->blend(IIF)I

    move-result v5

    .line 810
    const/4 v6, -0x1

    const v8, 0x3e3851ec    # 0.18f

    invoke-direct {v0, v4, v6, v8}, Lcom/folha/reader/CarouselView;->blend(IIF)I

    move-result v6

    .line 811
    iget-object v8, v0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    move-object v9, v8

    new-instance v8, Landroid/graphics/LinearGradient;

    filled-new-array {v5, v4, v6, v5}, [I

    move-result-object v13

    const/4 v5, 0x4

    new-array v14, v5, [F

    fill-array-data v14, :array_12c

    sget-object v15, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v10, 0x0

    const/4 v12, 0x0

    move/from16 v11, p4

    move-object v5, v9

    move/from16 v9, p3

    invoke-direct/range {v8 .. v15}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v5, v8}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 814
    new-instance v5, Landroid/graphics/RectF;

    invoke-direct {v5, v9, v2, v11, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 815
    const/high16 v8, 0x40000000    # 2.0f

    invoke-direct {v0, v8}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v6

    int-to-float v6, v6

    invoke-direct {v0, v8}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v10

    int-to-float v10, v10

    iget-object v12, v0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v5, v6, v10, v12}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 816
    iget-object v5, v0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    const/4 v6, 0x0

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 817
    iget-object v5, v0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    const v6, 0x26ffffff

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 818
    invoke-direct {v0, v8}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v5

    int-to-float v5, v5

    add-float/2addr v5, v9

    const/high16 v6, 0x40c00000    # 6.0f

    invoke-direct {v0, v6}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v6

    int-to-float v6, v6

    add-float/2addr v6, v2

    invoke-direct {v0, v8}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v10

    int-to-float v10, v10

    sub-float v10, v11, v10

    const/high16 v12, 0x40e00000    # 7.0f

    invoke-direct {v0, v12}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v12

    int-to-float v12, v12

    add-float/2addr v12, v2

    move v3, v6

    iget-object v6, v0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    move v2, v10

    move v10, v4

    move v4, v2

    move v2, v5

    move v5, v12

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 819
    iget-object v1, v0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    const/high16 v2, 0x30000000

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 820
    const/high16 v1, 0x3f800000    # 1.0f

    invoke-direct {v0, v1}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v1

    int-to-float v1, v1

    add-float v4, v9, v1

    iget-object v6, v0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move/from16 v3, p5

    move/from16 v5, p6

    move v2, v9

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 822
    sub-float v2, v11, p3

    .line 823
    iget-object v3, v7, Lcom/folha/reader/Book;->title:Ljava/lang/String;

    if-nez v3, :cond_af

    const-string v3, ""

    goto :goto_b1

    :cond_af
    iget-object v3, v7, Lcom/folha/reader/Book;->title:Ljava/lang/String;

    .line 824
    :goto_b1
    const/high16 v4, 0x41100000    # 9.0f

    invoke-direct {v0, v4}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v4

    int-to-float v4, v4

    cmpl-float v4, v2, v4

    if-ltz v4, :cond_12a

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_12a

    .line 825
    const/high16 v4, 0x41200000    # 10.0f

    invoke-direct {v0, v4}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v4

    int-to-float v4, v4

    const v5, 0x3f147ae1    # 0.58f

    mul-float/2addr v2, v5

    invoke-static {v4, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    .line 826
    iget-object v4, v0, Lcom/folha/reader/CarouselView;->spineTextPaint:Landroid/graphics/Paint;

    invoke-virtual {v4, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 827
    iget-object v2, v0, Lcom/folha/reader/CarouselView;->spineTextPaint:Landroid/graphics/Paint;

    invoke-static {v10}, Lcom/folha/reader/CarouselView;->textColorFor(I)I

    move-result v4

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 828
    iget-object v2, v0, Lcom/folha/reader/CarouselView;->spineTextPaint:Landroid/graphics/Paint;

    const/16 v4, 0xd7

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 829
    sub-float v2, p6, p5

    const/high16 v4, 0x41800000    # 16.0f

    invoke-direct {v0, v4}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v4

    int-to-float v4, v4

    sub-float/2addr v2, v4

    .line 830
    const/high16 v4, 0x41a00000    # 20.0f

    invoke-direct {v0, v4}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v4

    int-to-float v4, v4

    cmpl-float v4, v2, v4

    if-lez v4, :cond_12a

    .line 831
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    .line 832
    add-float v4, p3, v11

    div-float/2addr v4, v8

    add-float v5, p5, p6

    div-float/2addr v5, v8

    invoke-virtual {v1, v4, v5}, Landroid/graphics/Canvas;->translate(FF)V

    .line 833
    const/high16 v4, -0x3d4c0000    # -90.0f

    invoke-virtual {v1, v4}, Landroid/graphics/Canvas;->rotate(F)V

    .line 834
    iget-object v4, v0, Lcom/folha/reader/CarouselView;->spineTextPaint:Landroid/graphics/Paint;

    invoke-virtual {v4}, Landroid/graphics/Paint;->ascent()F

    move-result v4

    iget-object v5, v0, Lcom/folha/reader/CarouselView;->spineTextPaint:Landroid/graphics/Paint;

    invoke-virtual {v5}, Landroid/graphics/Paint;->descent()F

    move-result v5

    add-float/2addr v4, v5

    neg-float v4, v4

    div-float/2addr v4, v8

    .line 835
    iget-object v5, v0, Lcom/folha/reader/CarouselView;->spineTextPaint:Landroid/graphics/Paint;

    invoke-static {v3, v5, v2}, Lcom/folha/reader/CarouselView;->ellipsize(Ljava/lang/String;Landroid/graphics/Paint;F)Ljava/lang/String;

    move-result-object v2

    iget-object v3, v0, Lcom/folha/reader/CarouselView;->spineTextPaint:Landroid/graphics/Paint;

    const/4 v5, 0x0

    invoke-virtual {v1, v2, v5, v4, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 836
    invoke-virtual {v1}, Landroid/graphics/Canvas;->restore()V

    .line 839
    :cond_12a
    return-void

    nop

    :array_12c
    .array-data 4
        0x0
        0x3e99999a    # 0.3f
        0x3f0ccccd    # 0.55f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private drawSpines(Landroid/graphics/Canvas;IFFI)V
    .registers 17

    .line 787
    nop

    .line 788
    const/4 v0, 0x1

    move v4, p3

    :goto_3
    iget-object p3, p0, Lcom/folha/reader/CarouselView;->books:Ljava/util/List;

    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result p3

    if-gt v0, p3, :cond_c4

    .line 789
    iget p3, p0, Lcom/folha/reader/CarouselView;->selected:I

    mul-int v1, p2, v0

    add-int/2addr p3, v1

    .line 790
    if-ltz p3, :cond_c4

    iget-object v1, p0, Lcom/folha/reader/CarouselView;->books:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-lt p3, v1, :cond_1c

    goto/16 :goto_c4

    .line 791
    :cond_1c
    iget-object v1, p0, Lcom/folha/reader/CarouselView;->books:Ljava/util/List;

    invoke-interface {v1, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    move-object v3, v1

    check-cast v3, Lcom/folha/reader/Book;

    .line 792
    iget-object v1, v3, Lcom/folha/reader/Book;->title:Ljava/lang/String;

    if-nez v1, :cond_2a

    goto :goto_30

    :cond_2a
    iget-object p3, v3, Lcom/folha/reader/Book;->title:Ljava/lang/String;

    invoke-virtual {p3}, Ljava/lang/String;->hashCode()I

    move-result p3

    .line 793
    :goto_30
    invoke-static {p3}, Ljava/lang/Math;->abs(I)I

    move-result v1

    rem-int/lit8 v1, v1, 0x3

    mul-int/lit8 v1, v1, 0x3

    add-int/lit8 v1, v1, 0x16

    int-to-float v1, v1

    invoke-direct {p0, v1}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v1

    int-to-float v1, v1

    int-to-float v2, v0

    const v5, 0x3d3851ec    # 0.045f

    mul-float/2addr v2, v5

    const v5, 0x3eb33333    # 0.35f

    invoke-static {v5, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    const/high16 v5, 0x3f800000    # 1.0f

    sub-float/2addr v5, v2

    mul-float v9, v1, v5

    .line 794
    invoke-virtual {p0}, Lcom/folha/reader/CarouselView;->getHeight()I

    move-result v1

    int-to-float v1, v1

    const v2, 0x3eb851ec    # 0.36f

    mul-float/2addr v1, v2

    shr-int/lit8 v2, p3, 0x3

    invoke-static {v2}, Ljava/lang/Math;->abs(I)I

    move-result v2

    rem-int/lit8 v2, v2, 0x7

    int-to-float v2, v2

    const/high16 v5, 0x40e00000    # 7.0f

    div-float/2addr v2, v5

    const v5, 0x3e4ccccd    # 0.2f

    mul-float/2addr v2, v5

    const v5, 0x3f3851ec    # 0.72f

    add-float/2addr v2, v5

    mul-float/2addr v1, v2

    .line 795
    const/high16 v10, 0x40400000    # 3.0f

    const/high16 v2, 0x40800000    # 4.0f

    if-gez p2, :cond_97

    .line 796
    move v5, v4

    sub-float v4, v5, v9

    invoke-direct {p0, v2}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v2

    int-to-float v2, v2

    cmpg-float v2, v4, v2

    if-gez v2, :cond_82

    goto :goto_c4

    .line 797
    :cond_82
    sub-float v6, p4, v1

    invoke-static {p3}, Ljava/lang/Math;->abs(I)I

    move-result v8

    move-object v1, p0

    move-object v2, p1

    move v7, p4

    invoke-direct/range {v1 .. v8}, Lcom/folha/reader/CarouselView;->drawSpine(Landroid/graphics/Canvas;Lcom/folha/reader/Book;FFFFI)V

    .line 798
    invoke-direct {p0, v10}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result p3

    int-to-float p3, p3

    add-float/2addr v9, p3

    sub-float v4, v5, v9

    goto :goto_c0

    .line 800
    :cond_97
    move v5, v4

    move-object v4, v3

    move-object v6, v4

    move v4, v5

    add-float v5, v4, v9

    invoke-direct {p0, v2}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v2

    sub-int v2, p5, v2

    int-to-float v2, v2

    cmpl-float v2, v5, v2

    if-lez v2, :cond_a9

    goto :goto_c4

    .line 801
    :cond_a9
    sub-float v1, p4, v1

    invoke-static {p3}, Ljava/lang/Math;->abs(I)I

    move-result v8

    move-object v2, p1

    move v7, p4

    move-object v3, v6

    move v6, v1

    move-object v1, p0

    invoke-direct/range {v1 .. v8}, Lcom/folha/reader/CarouselView;->drawSpine(Landroid/graphics/Canvas;Lcom/folha/reader/Book;FFFFI)V

    .line 802
    move v5, v4

    invoke-direct {p0, v10}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result p3

    int-to-float p3, p3

    add-float/2addr v9, p3

    add-float v4, v5, v9

    .line 788
    :goto_c0
    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_3

    .line 805
    :cond_c4
    :goto_c4
    return-void
.end method

.method private drawSynopsis(Landroid/graphics/Canvas;IFFFI)F
    .registers 11

    .line 842
    iget-object v0, p0, Lcom/folha/reader/CarouselView;->books:Ljava/util/List;

    iget v1, p0, Lcom/folha/reader/CarouselView;->selected:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/folha/reader/Book;

    .line 843
    iget-object v1, v0, Lcom/folha/reader/Book;->description:Ljava/lang/String;

    if-nez v1, :cond_f

    return p3

    .line 844
    :cond_f
    iget-object v0, v0, Lcom/folha/reader/Book;->description:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/folha/reader/CarouselView;->cleanText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 845
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1c

    return p3

    .line 846
    :cond_1c
    iget-object v1, p0, Lcom/folha/reader/CarouselView;->synPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, p4}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 847
    iget-object p4, p0, Lcom/folha/reader/CarouselView;->synPaint:Landroid/graphics/Paint;

    iget-boolean v1, p0, Lcom/folha/reader/CarouselView;->homeDark:Z

    if-eqz v1, :cond_2b

    const v1, -0x505d6c

    goto :goto_2e

    :cond_2b
    const v1, -0xa3b5ca

    :goto_2e
    invoke-virtual {p4, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 848
    iget-object p4, p0, Lcom/folha/reader/CarouselView;->synPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {p4, v1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 849
    iget-object p4, p0, Lcom/folha/reader/CarouselView;->synPaint:Landroid/graphics/Paint;

    const-string v1, "sans-serif"

    const/4 v2, 0x0

    invoke-static {v1, v2}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {p4, v1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 850
    iget-object p4, p0, Lcom/folha/reader/CarouselView;->synPaint:Landroid/graphics/Paint;

    int-to-float p2, p2

    const v1, 0x3f570a3d    # 0.84f

    mul-float/2addr v1, p2

    invoke-direct {p0, p4, v0, v1, p6}, Lcom/folha/reader/CarouselView;->wrapText(Landroid/graphics/Paint;Ljava/lang/String;FI)Ljava/util/List;

    move-result-object p4

    .line 851
    iget-object p6, p0, Lcom/folha/reader/CarouselView;->synPaint:Landroid/graphics/Paint;

    invoke-virtual {p6}, Landroid/graphics/Paint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object p6

    .line 852
    nop

    .line 853
    invoke-interface {p4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p4

    :goto_5a
    invoke-interface {p4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_75

    invoke-interface {p4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 854
    const/high16 v1, 0x40000000    # 2.0f

    div-float v1, p2, v1

    iget v2, p6, Landroid/graphics/Paint$FontMetrics;->ascent:F

    sub-float v2, p3, v2

    iget-object v3, p0, Lcom/folha/reader/CarouselView;->synPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 855
    add-float/2addr p3, p5

    .line 856
    goto :goto_5a

    .line 857
    :cond_75
    iget p1, p6, Landroid/graphics/Paint$FontMetrics;->descent:F

    iget p2, p6, Landroid/graphics/Paint$FontMetrics;->ascent:F

    sub-float/2addr p1, p2

    sub-float/2addr p5, p1

    sub-float/2addr p3, p5

    return p3
.end method

.method private static ellipsize(Ljava/lang/String;Landroid/graphics/Paint;F)Ljava/lang/String;
    .registers 10

    .line 897
    if-nez p0, :cond_5

    const-string p0, ""

    return-object p0

    .line 898
    :cond_5
    invoke-virtual {p1, p0}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v0

    cmpg-float v0, v0, p2

    if-gtz v0, :cond_e

    return-object p0

    .line 899
    :cond_e
    nop

    .line 900
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    .line 901
    :goto_15
    const-string v3, "\u2026"

    if-ge v2, v0, :cond_42

    .line 902
    add-int v4, v2, v0

    add-int/lit8 v4, v4, 0x1

    div-int/lit8 v4, v4, 0x2

    .line 903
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

    .line 904
    :cond_3e
    add-int/lit8 v4, v4, -0x1

    move v0, v4

    .line 905
    :goto_41
    goto :goto_15

    .line 906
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

.method private move(I)V
    .registers 4

    .line 985
    iget v0, p0, Lcom/folha/reader/CarouselView;->selected:I

    add-int/2addr v0, p1

    .line 986
    if-ltz v0, :cond_5c

    iget-object p1, p0, Lcom/folha/reader/CarouselView;->books:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-lt v0, p1, :cond_e

    goto :goto_5c

    .line 987
    :cond_e
    iput v0, p0, Lcom/folha/reader/CarouselView;->selected:I

    .line 988
    iget-object p1, p0, Lcom/folha/reader/CarouselView;->anim:Landroid/animation/ValueAnimator;

    if-eqz p1, :cond_19

    iget-object p1, p0, Lcom/folha/reader/CarouselView;->anim:Landroid/animation/ValueAnimator;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->cancel()V

    .line 989
    :cond_19
    const/4 p1, 0x2

    new-array p1, p1, [F

    fill-array-data p1, :array_5e

    invoke-static {p1}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object p1

    iput-object p1, p0, Lcom/folha/reader/CarouselView;->anim:Landroid/animation/ValueAnimator;

    .line 990
    iget-object p1, p0, Lcom/folha/reader/CarouselView;->anim:Landroid/animation/ValueAnimator;

    const-wide/16 v0, 0xbe

    invoke-virtual {p1, v0, v1}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 991
    iget-object p1, p0, Lcom/folha/reader/CarouselView;->anim:Landroid/animation/ValueAnimator;

    new-instance v0, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v0}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    invoke-virtual {p1, v0}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 992
    iget-object p1, p0, Lcom/folha/reader/CarouselView;->anim:Landroid/animation/ValueAnimator;

    new-instance v0, Lcom/folha/reader/CarouselView$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/folha/reader/CarouselView$$ExternalSyntheticLambda0;-><init>(Lcom/folha/reader/CarouselView;)V

    invoke-virtual {p1, v0}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 996
    iget-object p1, p0, Lcom/folha/reader/CarouselView;->anim:Landroid/animation/ValueAnimator;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    .line 997
    iget-object p1, p0, Lcom/folha/reader/CarouselView;->books:Ljava/util/List;

    iget v0, p0, Lcom/folha/reader/CarouselView;->selected:I

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/folha/reader/Book;

    .line 998
    iget-object v0, p1, Lcom/folha/reader/Book;->title:Ljava/lang/String;

    if-nez v0, :cond_56

    const-string p1, "Livro"

    goto :goto_58

    :cond_56
    iget-object p1, p1, Lcom/folha/reader/Book;->title:Ljava/lang/String;

    :goto_58
    invoke-virtual {p0, p1}, Lcom/folha/reader/CarouselView;->announceForAccessibility(Ljava/lang/CharSequence;)V

    .line 999
    return-void

    .line 986
    :cond_5c
    :goto_5c
    return-void

    nop

    :array_5e
    .array-data 4
        0x3eb33333    # 0.35f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private open()V
    .registers 4

    .line 1002
    iget-object v0, p0, Lcom/folha/reader/CarouselView;->listener:Lcom/folha/reader/CarouselView$Listener;

    if-eqz v0, :cond_1b

    iget-object v0, p0, Lcom/folha/reader/CarouselView;->books:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1b

    iget-object v0, p0, Lcom/folha/reader/CarouselView;->listener:Lcom/folha/reader/CarouselView$Listener;

    iget-object v1, p0, Lcom/folha/reader/CarouselView;->books:Ljava/util/List;

    iget v2, p0, Lcom/folha/reader/CarouselView;->selected:I

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/folha/reader/Book;

    invoke-interface {v0, v1}, Lcom/folha/reader/CarouselView$Listener;->onOpen(Lcom/folha/reader/Book;)V

    .line 1003
    :cond_1b
    return-void
.end method

.method private spineColor(Lcom/folha/reader/Book;)I
    .registers 19

    .line 945
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    iget-object v0, v1, Lcom/folha/reader/CarouselView;->colors:Ljava/util/HashMap;

    iget-object v3, v2, Lcom/folha/reader/Book;->id:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    .line 946
    if-eqz v0, :cond_15

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0

    .line 947
    :cond_15
    nop

    .line 948
    invoke-direct/range {p0 .. p1}, Lcom/folha/reader/CarouselView;->cover(Lcom/folha/reader/Book;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 949
    const/16 v3, 0x8

    const/4 v4, 0x0

    if-eqz v0, :cond_7d

    .line 951
    :try_start_1f
    invoke-static {v0, v3, v3, v4}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object v5

    .line 952
    nop

    .line 953
    nop

    .line 954
    const-wide/16 v6, 0x0

    move v12, v4

    move v13, v12

    move-wide v8, v6

    move-wide v10, v8

    :goto_2b
    if-ge v12, v3, :cond_5f

    .line 955
    move v14, v4

    :goto_2e
    if-ge v14, v3, :cond_59

    .line 956
    invoke-virtual {v5, v14, v12}, Landroid/graphics/Bitmap;->getPixel(II)I

    move-result v15
    :try_end_34
    .catch Ljava/lang/Exception; {:try_start_1f .. :try_end_34} :catch_79

    .line 957
    move/from16 v16, v3

    :try_start_36
    invoke-static {v15}, Landroid/graphics/Color;->alpha(I)I

    move-result v3

    const/16 v4, 0xc8

    if-ge v3, v4, :cond_3f

    goto :goto_53

    .line 958
    :cond_3f
    invoke-static {v15}, Landroid/graphics/Color;->red(I)I

    move-result v3

    int-to-long v3, v3

    add-long/2addr v6, v3

    .line 959
    invoke-static {v15}, Landroid/graphics/Color;->green(I)I

    move-result v3

    int-to-long v3, v3

    add-long/2addr v8, v3

    .line 960
    invoke-static {v15}, Landroid/graphics/Color;->blue(I)I

    move-result v3

    int-to-long v3, v3

    add-long/2addr v10, v3

    .line 961
    add-int/lit8 v13, v13, 0x1

    .line 955
    :goto_53
    add-int/lit8 v14, v14, 0x1

    move/from16 v3, v16

    const/4 v4, 0x0

    goto :goto_2e

    .line 954
    :cond_59
    move/from16 v16, v3

    add-int/lit8 v12, v12, 0x1

    const/4 v4, 0x0

    goto :goto_2b

    .line 964
    :cond_5f
    move/from16 v16, v3

    if-eq v5, v0, :cond_69

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->recycle()V

    goto :goto_69

    .line 966
    :catch_67
    move-exception v0

    goto :goto_7f

    .line 965
    :cond_69
    :goto_69
    if-lez v13, :cond_77

    int-to-long v3, v13

    div-long/2addr v6, v3

    long-to-int v0, v6

    div-long/2addr v8, v3

    long-to-int v5, v8

    div-long/2addr v10, v3

    long-to-int v3, v10

    invoke-static {v0, v5, v3}, Landroid/graphics/Color;->rgb(III)I

    move-result v4
    :try_end_76
    .catch Ljava/lang/Exception; {:try_start_36 .. :try_end_76} :catch_67

    goto :goto_78

    :cond_77
    const/4 v4, 0x0

    .line 967
    :goto_78
    goto :goto_80

    .line 966
    :catch_79
    move-exception v0

    move/from16 v16, v3

    goto :goto_7f

    .line 949
    :cond_7d
    move/from16 v16, v3

    .line 969
    :goto_7f
    const/4 v4, 0x0

    :goto_80
    if-nez v4, :cond_a7

    .line 970
    iget-object v0, v2, Lcom/folha/reader/Book;->title:Ljava/lang/String;

    if-nez v0, :cond_89

    iget-object v0, v2, Lcom/folha/reader/Book;->id:Ljava/lang/String;

    goto :goto_8b

    :cond_89
    iget-object v0, v2, Lcom/folha/reader/Book;->title:Ljava/lang/String;

    :goto_8b
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    .line 971
    rem-int/lit8 v3, v0, 0x32

    add-int/lit8 v3, v3, 0x46

    shr-int/lit8 v4, v0, 0x4

    rem-int/lit8 v4, v4, 0x28

    add-int/lit8 v4, v4, 0x32

    shr-int/lit8 v0, v0, 0x8

    rem-int/lit8 v0, v0, 0x1e

    add-int/lit8 v0, v0, 0x1e

    invoke-static {v3, v4, v0}, Landroid/graphics/Color;->rgb(III)I

    move-result v4

    .line 973
    :cond_a7
    iget-object v0, v1, Lcom/folha/reader/CarouselView;->colors:Ljava/util/HashMap;

    iget-object v2, v2, Lcom/folha/reader/Book;->id:Ljava/lang/String;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 974
    return v4
.end method

.method private taperedBranch(Landroid/graphics/Canvas;FFFFFFFFFFI)V
    .registers 23

    .line 568
    iget-object v0, p0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 569
    iget-object v0, p0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    move/from16 v1, p12

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 570
    nop

    .line 571
    nop

    .line 572
    const/4 v0, 0x1

    move v2, p2

    move v3, p3

    :goto_13
    const/16 v1, 0x10

    if-gt v0, v1, :cond_56

    .line 573
    int-to-float v4, v0

    int-to-float v1, v1

    div-float/2addr v4, v1

    .line 574
    const/high16 v1, 0x3f800000    # 1.0f

    sub-float/2addr v1, v4

    .line 575
    mul-float v5, v1, v1

    mul-float/2addr v5, v1

    mul-float v6, v5, p2

    const/high16 v7, 0x40400000    # 3.0f

    mul-float/2addr v7, v1

    mul-float/2addr v1, v7

    mul-float/2addr v1, v4

    mul-float v8, v1, p4

    add-float/2addr v6, v8

    mul-float/2addr v7, v4

    mul-float/2addr v7, v4

    mul-float v8, v7, p6

    add-float/2addr v6, v8

    mul-float v8, v4, v4

    mul-float/2addr v8, v4

    mul-float v9, v8, p8

    add-float/2addr v6, v9

    .line 576
    mul-float/2addr v5, p3

    mul-float/2addr v1, p5

    add-float/2addr v5, v1

    mul-float v7, v7, p7

    add-float/2addr v5, v7

    mul-float v8, v8, p9

    add-float/2addr v5, v8

    .line 577
    iget-object v1, p0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    sub-float v7, p11, p10

    mul-float/2addr v7, v4

    add-float v7, p10, v7

    invoke-virtual {v1, v7}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 578
    move v4, v6

    iget-object v6, p0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    move-object v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 579
    nop

    .line 580
    nop

    .line 572
    add-int/lit8 v0, v0, 0x1

    move v2, v4

    move v3, v5

    goto :goto_13

    .line 582
    :cond_56
    return-void
.end method

.method private static textColorFor(I)I
    .registers 7

    .line 910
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

    .line 911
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

.method private wrapText(Landroid/graphics/Paint;Ljava/lang/String;FI)Ljava/util/List;
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/graphics/Paint;",
            "Ljava/lang/String;",
            "FI)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 868
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 869
    nop

    .line 870
    :goto_6
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-nez v1, :cond_47

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-ge v1, p4, :cond_47

    .line 871
    const/4 v1, 0x0

    invoke-virtual {p1, p2, v3, p3, v1}, Landroid/graphics/Paint;->breakText(Ljava/lang/String;ZF[F)I

    move-result v1

    .line 872
    if-gtz v1, :cond_1c

    goto :goto_47

    .line 874
    :cond_1c
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v3

    if-lt v1, v3, :cond_26

    .line 875
    nop

    .line 876
    const-string v1, ""

    goto :goto_3e

    .line 878
    :cond_26
    const/16 v3, 0x20

    invoke-virtual {p2, v3, v1}, Ljava/lang/String;->lastIndexOf(II)I

    move-result v3

    .line 879
    if-gtz v3, :cond_2f

    goto :goto_30

    :cond_2f
    move v1, v3

    .line 880
    :goto_30
    invoke-virtual {p2, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    .line 881
    invoke-virtual {p2, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    move-object v1, p2

    move-object p2, v2

    .line 883
    :goto_3e
    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    invoke-interface {v0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 884
    move-object p2, v1

    goto :goto_6

    .line 885
    :cond_47
    :goto_47
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_9e

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_9e

    .line 886
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p2

    sub-int/2addr p2, v3

    .line 887
    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Ljava/lang/String;

    .line 888
    :goto_5e
    invoke-virtual {p4}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v4, 0x3

    const-string v5, "\u2026"

    if-le v1, v4, :cond_8a

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v1

    cmpl-float v1, v1, p3

    if-lez v1, :cond_8a

    .line 889
    invoke-virtual {p4}, Ljava/lang/String;->length()I

    move-result v1

    sub-int/2addr v1, v3

    invoke-virtual {p4, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p4

    goto :goto_5e

    .line 891
    :cond_8a
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p2, p1}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 893
    :cond_9e
    return-object v0
.end method


# virtual methods
.method synthetic lambda$move$0$com-folha-reader-CarouselView(Landroid/animation/ValueAnimator;)V
    .registers 2

    .line 993
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    iput p1, p0, Lcom/folha/reader/CarouselView;->lift:F

    .line 994
    invoke-virtual {p0}, Lcom/folha/reader/CarouselView;->invalidate()V

    .line 995
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 45

    .line 125
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-super/range {p0 .. p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 126
    invoke-virtual {v0}, Lcom/folha/reader/CarouselView;->getWidth()I

    move-result v7

    .line 127
    invoke-virtual {v0}, Lcom/folha/reader/CarouselView;->getHeight()I

    move-result v8

    .line 128
    if-eqz v7, :cond_65c

    if-eqz v8, :cond_65c

    iget-object v2, v0, Lcom/folha/reader/CarouselView;->books:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1e

    move-object v6, v0

    goto/16 :goto_65d

    .line 130
    :cond_1e
    int-to-float v9, v8

    const v2, 0x3f0a3d71    # 0.54f

    mul-float v10, v9, v2

    .line 131
    const v2, 0x3eb851ec    # 0.36f

    mul-float v11, v9, v2

    .line 132
    int-to-float v3, v7

    const v2, 0x3ed70a3d    # 0.42f

    mul-float v12, v3, v2

    .line 134
    invoke-virtual {v0}, Lcom/folha/reader/CarouselView;->isShown()Z

    move-result v2

    const/4 v14, 0x0

    if-eqz v2, :cond_3e

    invoke-virtual {v0}, Lcom/folha/reader/CarouselView;->getWindowVisibility()I

    move-result v2

    if-nez v2, :cond_3e

    const/4 v15, 0x1

    goto :goto_3f

    :cond_3e
    move v15, v14

    .line 135
    :goto_3f
    const/high16 v2, 0x40800000    # 4.0f

    if-eqz v15, :cond_5f

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v5

    long-to-double v5, v5

    const-wide v16, 0x408db00000000000L    # 950.0

    div-double v5, v5, v16

    invoke-static {v5, v6}, Ljava/lang/Math;->sin(D)D

    move-result-wide v5

    invoke-direct {v0, v2}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v4

    move/from16 v17, v3

    int-to-double v2, v4

    mul-double/2addr v5, v2

    double-to-float v2, v5

    move/from16 v19, v2

    goto :goto_63

    :cond_5f
    move/from16 v17, v3

    const/16 v19, 0x0

    .line 137
    :goto_63
    invoke-direct {v0, v1, v7, v8}, Lcom/folha/reader/CarouselView;->drawBackdrop(Landroid/graphics/Canvas;II)V

    .line 139
    iget-object v2, v0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    new-instance v20, Landroid/graphics/LinearGradient;

    const v28, 0x3e99999a    # 0.3f

    mul-float v5, v9, v28

    .line 140
    iget-boolean v3, v0, Lcom/folha/reader/CarouselView;->homeDark:Z

    if-eqz v3, :cond_76

    const/high16 v3, 0x73000000

    goto :goto_78

    :cond_76
    const/high16 v3, 0x4d000000    # 1.3421773E8f

    :goto_78
    move/from16 v25, v3

    const/16 v26, 0x0

    sget-object v27, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    move/from16 v24, v5

    invoke-direct/range {v20 .. v27}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    .line 139
    move-object/from16 v3, v20

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 141
    const/4 v3, 0x0

    iget-object v6, v0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    const/4 v2, 0x0

    move/from16 v4, v17

    const/high16 v13, 0x40800000    # 4.0f

    const/16 v20, 0x1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 142
    iget-object v2, v0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    const/4 v6, 0x0

    invoke-virtual {v2, v6}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 143
    new-instance v6, Landroid/graphics/Paint;

    invoke-direct {v6}, Landroid/graphics/Paint;-><init>()V

    const v2, -0x17eff4fa

    invoke-virtual {v6, v2}, Landroid/graphics/Paint;->setColor(I)V

    const v2, 0x3ea8f5c3    # 0.33f

    mul-float v2, v17, v2

    const v3, 0x3f547ae1    # 0.83f

    mul-float v3, v9, v3

    const v4, 0x3f2b851f    # 0.67f

    mul-float v4, v17, v4

    const v5, 0x3f75c28f    # 0.96f

    mul-float v5, v9, v5

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    const v2, 0x3eeb851f    # 0.46f

    mul-float v2, v17, v2

    const v3, 0x3f59999a    # 0.85f

    mul-float v3, v9, v3

    const v4, 0x3f11eb85    # 0.57f

    mul-float v4, v17, v4

    const v5, 0x3f75c28f    # 0.96f

    mul-float v5, v9, v5

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    const v2, 0x3f03d70a    # 0.515f

    mul-float v2, v17, v2

    const v3, 0x3f51eb85    # 0.82f

    mul-float v3, v9, v3

    const v4, 0x3ccccccd    # 0.025f

    mul-float v4, v17, v4

    move-object v5, v6

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    const v2, 0x3efae148    # 0.49f

    mul-float v2, v17, v2

    const v3, 0x3f600000    # 0.875f

    mul-float v3, v9, v3

    const v4, 0x3f1c28f6    # 0.61f

    mul-float v4, v17, v4

    const v5, 0x3f666666    # 0.9f

    mul-float v5, v9, v5

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    const v2, 0x3e947ae1    # 0.29f

    mul-float v2, v17, v2

    const v3, 0x3f666666    # 0.9f

    mul-float v3, v9, v3

    const v4, 0x3eb851ec    # 0.36f

    mul-float v4, v17, v4

    const v5, 0x3f7ae148    # 0.98f

    mul-float v5, v9, v5

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    const v2, 0x3f23d70a    # 0.64f

    mul-float v2, v17, v2

    const v3, 0x3f666666    # 0.9f

    mul-float v3, v9, v3

    const v4, 0x3f35c28f    # 0.71f

    mul-float v4, v17, v4

    const v5, 0x3f7ae148    # 0.98f

    mul-float v5, v9, v5

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    const v2, 0x3e99999a    # 0.3f

    mul-float v2, v17, v2

    const v3, 0x3f71eb85    # 0.945f

    mul-float v3, v9, v3

    const v4, 0x3f333333    # 0.7f

    mul-float v4, v17, v4

    const v5, 0x3f7c28f6    # 0.985f

    mul-float v5, v9, v5

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    const/4 v6, 0x0

    .line 144
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    long-to-float v2, v2

    const/high16 v3, 0x447a0000    # 1000.0f

    div-float v4, v2, v3

    .line 145
    invoke-direct {v0, v1, v7, v8, v4}, Lcom/folha/reader/CarouselView;->drawBranches(Landroid/graphics/Canvas;IIF)V

    .line 146
    invoke-direct {v0, v1, v7, v8, v4}, Lcom/folha/reader/CarouselView;->drawCandles(Landroid/graphics/Canvas;IIF)V

    .line 147
    move v2, v7

    move v3, v8

    move v5, v10

    invoke-direct/range {v0 .. v5}, Lcom/folha/reader/CarouselView;->drawLamp(Landroid/graphics/Canvas;IIFF)V

    .line 149
    move-object v7, v0

    move v8, v2

    move v10, v3

    move v4, v5

    const/high16 v0, 0x3f000000    # 0.5f

    mul-float/2addr v0, v11

    sub-float v0, v4, v0

    const v1, 0x3f19999a    # 0.6f

    mul-float v1, v1, v19

    add-float v23, v0, v1

    .line 150
    iget v1, v7, Lcom/folha/reader/CarouselView;->shelfStyle:I

    const/4 v2, 0x4

    if-ne v1, v2, :cond_17b

    iget-boolean v1, v7, Lcom/folha/reader/CarouselView;->homeDark:Z

    if-eqz v1, :cond_17b

    move/from16 v16, v20

    goto :goto_17d

    :cond_17b
    move/from16 v16, v14

    .line 151
    :goto_17d
    iget-object v1, v7, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    new-instance v21, Landroid/graphics/RadialGradient;

    const/high16 v2, 0x40000000    # 2.0f

    div-float v30, v17, v2

    invoke-static {v12, v11}, Ljava/lang/Math;->max(FF)F

    move-result v3

    const v5, 0x3f933333    # 1.15f

    mul-float v24, v3, v5

    .line 152
    iget-boolean v3, v7, Lcom/folha/reader/CarouselView;->homeDark:Z

    const/4 v5, 0x2

    const/4 v13, 0x3

    if-eqz v3, :cond_1af

    if-eqz v16, :cond_19a

    const v3, 0x4dd8e8b0    # 4.54891E8f

    goto :goto_19d

    :cond_19a
    const v3, 0x59ffe6c2    # 9.00373E15f

    :goto_19d
    if-eqz v16, :cond_1a3

    const v22, 0x22a8c060

    goto :goto_1a6

    :cond_1a3
    const v22, 0x26e2a85c

    :goto_1a6
    move/from16 v2, v22

    filled-new-array {v3, v2, v14}, [I

    move-result-object v2

    move-object/from16 v25, v2

    goto :goto_1bf

    .line 153
    :cond_1af
    new-array v2, v13, [I

    const v3, 0x40fff6dc

    aput v3, v2, v14

    const v3, 0x1afff0cc

    aput v3, v2, v20

    aput v14, v2, v5

    move-object/from16 v25, v2

    :goto_1bf
    new-array v2, v13, [F

    fill-array-data v2, :array_65e

    sget-object v27, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object/from16 v26, v2

    move/from16 v22, v30

    invoke-direct/range {v21 .. v27}, Landroid/graphics/RadialGradient;-><init>(FFF[I[FLandroid/graphics/Shader$TileMode;)V

    .line 151
    move-object/from16 v2, v21

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 155
    const/4 v2, 0x0

    move v1, v5

    iget-object v5, v7, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    move v3, v1

    const/4 v1, 0x0

    move v13, v9

    move v9, v4

    move v4, v13

    move/from16 v36, v0

    move v13, v3

    move/from16 v3, v17

    move-object/from16 v0, p1

    move/from16 v17, v14

    const/high16 v14, 0x40000000    # 2.0f

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 156
    iget-object v0, v7, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    new-instance v21, Landroid/graphics/RadialGradient;

    invoke-static {v12, v11}, Ljava/lang/Math;->max(FF)F

    move-result v1

    const v2, 0x3f0ccccd    # 0.55f

    mul-float v24, v1, v2

    .line 157
    iget-boolean v1, v7, Lcom/folha/reader/CarouselView;->homeDark:Z

    if-eqz v1, :cond_204

    if-eqz v16, :cond_200

    const v1, 0x33d8e8b0

    goto :goto_207

    :cond_200
    const v1, 0x33fff0d4

    goto :goto_207

    :cond_204
    const v1, 0x33ffffff

    :goto_207
    move/from16 v25, v1

    const/16 v26, 0x0

    sget-object v27, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move/from16 v22, v30

    invoke-direct/range {v21 .. v27}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    .line 156
    move-object/from16 v1, v21

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 158
    const/4 v2, 0x0

    iget-object v5, v7, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    const/4 v1, 0x0

    move-object/from16 v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 159
    move/from16 v16, v3

    iget-object v1, v7, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v6}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 161
    invoke-direct {v7, v0, v8, v9}, Lcom/folha/reader/CarouselView;->drawShelf(Landroid/graphics/Canvas;IF)V

    .line 163
    iget-object v1, v7, Lcom/folha/reader/CarouselView;->books:Ljava/util/List;

    iget v2, v7, Lcom/folha/reader/CarouselView;->selected:I

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/folha/reader/Book;

    invoke-direct {v7, v1}, Lcom/folha/reader/CarouselView;->cover(Lcom/folha/reader/Book;)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 164
    const/high16 v2, 0x41800000    # 16.0f

    invoke-direct {v7, v2}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v2

    int-to-float v2, v2

    sub-float v2, v9, v2

    add-float v3, v2, v19

    move-object v0, v7

    move v5, v11

    move/from16 v2, v30

    move v7, v4

    move v4, v12

    invoke-direct/range {v0 .. v5}, Lcom/folha/reader/CarouselView;->coverRect(Landroid/graphics/Bitmap;FFFF)Landroid/graphics/RectF;

    move-result-object v11

    .line 166
    move v12, v2

    iget v2, v11, Landroid/graphics/RectF;->left:F

    const/high16 v3, 0x41000000    # 8.0f

    invoke-direct {v0, v3}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v4

    int-to-float v4, v4

    sub-float/2addr v2, v4

    move v4, v3

    move v3, v2

    const/4 v2, -0x1

    move v5, v9

    move v9, v4

    move v4, v5

    move v5, v8

    move-object v8, v1

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/folha/reader/CarouselView;->drawSpines(Landroid/graphics/Canvas;IFFI)V

    .line 167
    move v2, v5

    iget v1, v11, Landroid/graphics/RectF;->right:F

    invoke-direct {v0, v9}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v3

    int-to-float v3, v3

    add-float/2addr v3, v1

    const/4 v2, 0x1

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/folha/reader/CarouselView;->drawSpines(Landroid/graphics/Canvas;IFFI)V

    .line 169
    move/from16 v19, v5

    iget v2, v0, Lcom/folha/reader/CarouselView;->lift:F

    const v3, 0x3da3d70a    # 0.08f

    mul-float/2addr v2, v3

    const v5, 0x3f6b851f    # 0.92f

    add-float/2addr v2, v5

    .line 170
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    .line 171
    invoke-virtual {v11}, Landroid/graphics/RectF;->centerY()F

    move-result v5

    invoke-virtual {v1, v2, v2, v12, v5}, Landroid/graphics/Canvas;->scale(FFFF)V

    .line 172
    iget-object v2, v0, Lcom/folha/reader/CarouselView;->books:Ljava/util/List;

    iget v5, v0, Lcom/folha/reader/CarouselView;->selected:I

    invoke-interface {v2, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/folha/reader/Book;

    invoke-direct {v0, v1, v11, v8, v2}, Lcom/folha/reader/CarouselView;->drawHardcover(Landroid/graphics/Canvas;Landroid/graphics/RectF;Landroid/graphics/Bitmap;Lcom/folha/reader/Book;)V

    .line 173
    invoke-virtual {v1}, Landroid/graphics/Canvas;->restore()V

    .line 174
    if-eqz v15, :cond_2a4

    move v2, v3

    move v5, v4

    const-wide/16 v3, 0x28

    invoke-virtual {v0, v3, v4}, Lcom/folha/reader/CarouselView;->postInvalidateDelayed(J)V

    goto :goto_2a6

    :cond_2a4
    move v2, v3

    move v5, v4

    .line 176
    :goto_2a6
    iget-object v3, v0, Lcom/folha/reader/CarouselView;->books:Ljava/util/List;

    iget v4, v0, Lcom/folha/reader/CarouselView;->selected:I

    invoke-interface {v3, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/folha/reader/Book;

    .line 177
    sub-float v4, v7, v5

    const/high16 v8, 0x42500000    # 52.0f

    invoke-direct {v0, v8}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v8

    int-to-float v8, v8

    sub-float v8, v4, v8

    .line 178
    const/high16 v11, 0x41280000    # 10.5f

    invoke-direct {v0, v11}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v11

    int-to-float v11, v11

    const/high16 v15, 0x41600000    # 14.0f

    invoke-direct {v0, v15}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v15

    int-to-float v15, v15

    const v21, 0x3cb43958    # 0.022f

    move/from16 v22, v2

    mul-float v2, v7, v21

    invoke-static {v15, v2}, Ljava/lang/Math;->min(FF)F

    move-result v15

    invoke-static {v11, v15}, Ljava/lang/Math;->max(FF)F

    move-result v11

    .line 179
    const/high16 v15, 0x41880000    # 17.0f

    invoke-direct {v0, v15}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v15

    int-to-float v15, v15

    const/high16 v6, 0x41d00000    # 26.0f

    invoke-direct {v0, v6}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v6

    int-to-float v6, v6

    const v23, 0x3d1ba5e3    # 0.038f

    mul-float v9, v7, v23

    invoke-static {v6, v9}, Ljava/lang/Math;->min(FF)F

    move-result v6

    invoke-static {v15, v6}, Ljava/lang/Math;->max(FF)F

    move-result v6

    .line 180
    const/high16 v9, 0x41300000    # 11.0f

    invoke-direct {v0, v9}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v15

    int-to-float v15, v15

    const/high16 v14, 0x41700000    # 15.0f

    invoke-direct {v0, v14}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v14

    int-to-float v14, v14

    invoke-static {v14, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    invoke-static {v15, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    .line 181
    const/high16 v14, 0x41100000    # 9.0f

    invoke-direct {v0, v14}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v15

    int-to-float v15, v15

    const/high16 v14, 0x41400000    # 12.0f

    invoke-direct {v0, v14}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v14

    int-to-float v14, v14

    const v25, 0x3c9374bc    # 0.018f

    mul-float v9, v7, v25

    invoke-static {v14, v9}, Ljava/lang/Math;->min(FF)F

    move-result v9

    invoke-static {v15, v9}, Ljava/lang/Math;->max(FF)F

    move-result v9

    .line 182
    const/high16 v14, 0x3fc00000    # 1.5f

    mul-float/2addr v14, v11

    .line 183
    const/high16 v15, 0x41200000    # 10.0f

    invoke-direct {v0, v15}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v15

    int-to-float v15, v15

    mul-float v13, v8, v22

    invoke-static {v15, v13}, Ljava/lang/Math;->max(FF)F

    move-result v13

    .line 184
    const/high16 v15, 0x40c00000    # 6.0f

    invoke-direct {v0, v15}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v1

    int-to-float v1, v1

    const v22, 0x3d4ccccd    # 0.05f

    mul-float v15, v8, v22

    invoke-static {v1, v15}, Ljava/lang/Math;->max(FF)F

    move-result v15

    .line 185
    move/from16 v22, v4

    const/high16 v1, 0x40800000    # 4.0f

    invoke-direct {v0, v1}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v4

    int-to-float v1, v4

    const v4, 0x3d23d70a    # 0.04f

    mul-float/2addr v4, v8

    invoke-static {v1, v4}, Ljava/lang/Math;->max(FF)F

    move-result v37

    .line 186
    const/high16 v1, 0x40400000    # 3.0f

    invoke-direct {v0, v1}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v1

    int-to-float v1, v1

    const v4, 0x3d0f5c29    # 0.035f

    mul-float/2addr v4, v8

    invoke-static {v1, v4}, Ljava/lang/Math;->max(FF)F

    move-result v38

    .line 187
    iget-object v1, v0, Lcom/folha/reader/CarouselView;->titlePaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v6}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 188
    iget-object v1, v3, Lcom/folha/reader/Book;->title:Ljava/lang/String;

    if-nez v1, :cond_370

    const-string v1, "Sem t\u00edtulo"

    goto :goto_372

    :cond_370
    iget-object v1, v3, Lcom/folha/reader/Book;->title:Ljava/lang/String;

    .line 189
    :goto_372
    iget-object v4, v0, Lcom/folha/reader/CarouselView;->titlePaint:Landroid/graphics/Paint;

    const v30, 0x3f5c28f6    # 0.86f

    move/from16 v39, v5

    mul-float v5, v16, v30

    move/from16 v30, v6

    const/4 v6, 0x2

    invoke-direct {v0, v4, v1, v5, v6}, Lcom/folha/reader/CarouselView;->wrapText(Landroid/graphics/Paint;Ljava/lang/String;FI)Ljava/util/List;

    move-result-object v40

    .line 191
    iget-object v1, v0, Lcom/folha/reader/CarouselView;->authorPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 192
    iget-object v1, v3, Lcom/folha/reader/Book;->author:Ljava/lang/String;

    if-eqz v1, :cond_39b

    iget-object v1, v3, Lcom/folha/reader/Book;->author:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_398

    goto :goto_39b

    :cond_398
    iget-object v1, v3, Lcom/folha/reader/Book;->author:Ljava/lang/String;

    goto :goto_39d

    :cond_39b
    :goto_39b
    const-string v1, "Autor desconhecido"

    .line 193
    :goto_39d
    iget-object v3, v0, Lcom/folha/reader/CarouselView;->authorPaint:Landroid/graphics/Paint;

    move/from16 v4, v20

    invoke-direct {v0, v3, v1, v5, v4}, Lcom/folha/reader/CarouselView;->wrapText(Landroid/graphics/Paint;Ljava/lang/String;FI)Ljava/util/List;

    move-result-object v6

    .line 195
    const v1, 0x3fa3d70a    # 1.28f

    mul-float v41, v30, v1

    .line 196
    const v1, 0x3fa66666    # 1.3f

    mul-float v42, v2, v1

    .line 197
    invoke-interface/range {v40 .. v40}, Ljava/util/List;->size()I

    move-result v1

    int-to-float v1, v1

    mul-float v1, v1, v41

    .line 198
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v2

    int-to-float v2, v2

    mul-float v2, v2, v42

    .line 199
    add-float/2addr v1, v15

    add-float v1, v1, v37

    add-float/2addr v1, v2

    add-float v1, v1, v38

    add-float/2addr v1, v9

    .line 200
    sub-float v2, v8, v13

    sub-float/2addr v2, v1

    div-float/2addr v2, v14

    float-to-int v2, v2

    .line 201
    const/4 v3, 0x5

    invoke-static {v3, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    const/4 v4, 0x1

    invoke-static {v4, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 202
    int-to-float v3, v2

    mul-float/2addr v3, v14

    add-float/2addr v3, v13

    add-float/2addr v3, v1

    .line 203
    cmpg-float v1, v3, v8

    if-gez v1, :cond_3df

    sub-float/2addr v8, v3

    mul-float v8, v8, v28

    add-float/2addr v13, v8

    .line 205
    :cond_3df
    add-float v8, v39, v13

    .line 206
    iget-boolean v1, v0, Lcom/folha/reader/CarouselView;->homeDark:Z

    if-eqz v1, :cond_455

    .line 207
    iget-object v1, v0, Lcom/folha/reader/CarouselView;->titlePaint:Landroid/graphics/Paint;

    const v4, -0x40c1a

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 208
    iget-object v1, v0, Lcom/folha/reader/CarouselView;->authorPaint:Landroid/graphics/Paint;

    const v4, -0x364354

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 209
    iget-object v1, v0, Lcom/folha/reader/CarouselView;->countPaint:Landroid/graphics/Paint;

    const v4, -0x657384

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 210
    iget-object v1, v0, Lcom/folha/reader/CarouselView;->titlePaint:Landroid/graphics/Paint;

    const/high16 v4, 0x41300000    # 11.0f

    invoke-direct {v0, v4}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v4

    int-to-float v4, v4

    const/high16 v5, 0x40000000    # 2.0f

    invoke-direct {v0, v5}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v13

    int-to-float v13, v13

    const/high16 v3, -0xe000000

    const/4 v5, 0x0

    invoke-virtual {v1, v4, v5, v13, v3}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    .line 211
    iget-object v1, v0, Lcom/folha/reader/CarouselView;->authorPaint:Landroid/graphics/Paint;

    const/high16 v3, 0x41100000    # 9.0f

    invoke-direct {v0, v3}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v3

    int-to-float v3, v3

    const/high16 v4, 0x40000000    # 2.0f

    invoke-direct {v0, v4}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v4

    int-to-float v4, v4

    const/high16 v13, -0x1a000000

    invoke-virtual {v1, v3, v5, v4, v13}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    .line 212
    iget-object v1, v0, Lcom/folha/reader/CarouselView;->countPaint:Landroid/graphics/Paint;

    const/high16 v3, 0x40e00000    # 7.0f

    invoke-direct {v0, v3}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v3

    int-to-float v3, v3

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {v0, v4}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v13

    int-to-float v13, v13

    const/high16 v4, -0x27000000

    invoke-virtual {v1, v3, v5, v13, v4}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    .line 213
    iget-object v1, v0, Lcom/folha/reader/CarouselView;->synPaint:Landroid/graphics/Paint;

    const/high16 v4, 0x41000000    # 8.0f

    invoke-direct {v0, v4}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v3

    int-to-float v3, v3

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {v0, v4}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v4

    int-to-float v4, v4

    const/high16 v13, -0x1a000000

    invoke-virtual {v1, v3, v5, v4, v13}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    move/from16 v18, v2

    goto :goto_4c0

    .line 215
    :cond_455
    const/4 v5, 0x0

    iget-object v1, v0, Lcom/folha/reader/CarouselView;->titlePaint:Landroid/graphics/Paint;

    const v3, -0xdbe5f0

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 216
    iget-object v1, v0, Lcom/folha/reader/CarouselView;->authorPaint:Landroid/graphics/Paint;

    const v3, -0xb1c2d5

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 217
    iget-object v1, v0, Lcom/folha/reader/CarouselView;->countPaint:Landroid/graphics/Paint;

    const v3, -0x94a5b8

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 218
    iget-object v1, v0, Lcom/folha/reader/CarouselView;->titlePaint:Landroid/graphics/Paint;

    const/high16 v3, 0x40c00000    # 6.0f

    invoke-direct {v0, v3}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v3

    int-to-float v3, v3

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {v0, v4}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v13

    int-to-float v13, v13

    const v4, -0x7f000714

    invoke-virtual {v1, v3, v5, v13, v4}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    .line 219
    iget-object v1, v0, Lcom/folha/reader/CarouselView;->authorPaint:Landroid/graphics/Paint;

    const/high16 v3, 0x40a00000    # 5.0f

    invoke-direct {v0, v3}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v4

    int-to-float v4, v4

    const/high16 v13, 0x3f800000    # 1.0f

    invoke-direct {v0, v13}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v3

    int-to-float v3, v3

    const v13, 0x70fff8ec

    invoke-virtual {v1, v4, v5, v3, v13}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    .line 220
    iget-object v1, v0, Lcom/folha/reader/CarouselView;->countPaint:Landroid/graphics/Paint;

    const/high16 v3, 0x40800000    # 4.0f

    invoke-direct {v0, v3}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v3

    int-to-float v3, v3

    move/from16 v18, v2

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {v0, v4}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v1, v3, v5, v2, v13}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    .line 221
    iget-object v1, v0, Lcom/folha/reader/CarouselView;->synPaint:Landroid/graphics/Paint;

    const/high16 v2, 0x40a00000    # 5.0f

    invoke-direct {v0, v2}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v2

    int-to-float v2, v2

    invoke-direct {v0, v4}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v1, v2, v5, v3, v13}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    .line 223
    :goto_4c0
    iget-object v1, v0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    new-instance v29, Landroid/graphics/RadialGradient;

    const v13, 0x3ee66666    # 0.45f

    mul-float v4, v22, v13

    add-float v2, v39, v4

    invoke-static {v7, v2}, Ljava/lang/Math;->min(FF)F

    move-result v31

    const v2, 0x3f28f5c3    # 0.66f

    mul-float v3, v16, v2

    .line 224
    const/high16 v2, 0x430c0000    # 140.0f

    invoke-direct {v0, v2}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v2

    int-to-float v2, v2

    invoke-static {v3, v2}, Ljava/lang/Math;->max(FF)F

    move-result v32

    .line 225
    iget-boolean v2, v0, Lcom/folha/reader/CarouselView;->homeDark:Z

    if-eqz v2, :cond_4f7

    const/4 v2, 0x3

    new-array v3, v2, [I

    const/high16 v4, -0x62000000

    aput v4, v3, v17

    const/high16 v4, 0x66000000

    const/16 v20, 0x1

    aput v4, v3, v20

    const/16 v25, 0x2

    aput v17, v3, v25

    move-object/from16 v33, v3

    goto :goto_50f

    .line 226
    :cond_4f7
    const/4 v2, 0x3

    const/16 v20, 0x1

    const/16 v25, 0x2

    new-array v3, v2, [I

    const v4, -0x73000714

    aput v4, v3, v17

    const v4, 0x55fff8ec

    aput v4, v3, v20

    const v4, 0xfff8ec

    aput v4, v3, v25

    move-object/from16 v33, v3

    :goto_50f
    new-array v3, v2, [F

    fill-array-data v3, :array_668

    sget-object v35, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object/from16 v34, v3

    move/from16 v30, v12

    invoke-direct/range {v29 .. v35}, Landroid/graphics/RadialGradient;-><init>(FFF[I[FLandroid/graphics/Shader$TileMode;)V

    .line 223
    move-object/from16 v2, v29

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 228
    const/4 v1, 0x0

    iget-object v5, v0, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    move v4, v7

    move/from16 v3, v16

    move/from16 v2, v39

    move-object v7, v0

    move-object/from16 v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 229
    move-object v1, v0

    move/from16 v22, v3

    move/from16 v16, v4

    iget-object v0, v7, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 230
    iget-object v0, v7, Lcom/folha/reader/CarouselView;->titlePaint:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/graphics/Paint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object v0

    .line 231
    invoke-interface/range {v40 .. v40}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_545
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_55e

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 232
    iget v5, v0, Landroid/graphics/Paint$FontMetrics;->ascent:F

    sub-float v5, v8, v5

    iget-object v2, v7, Lcom/folha/reader/CarouselView;->titlePaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v4, v12, v5, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 233
    add-float v8, v8, v41

    .line 234
    const/4 v2, 0x0

    goto :goto_545

    .line 236
    :cond_55e
    add-float/2addr v8, v15

    .line 237
    iget-object v0, v7, Lcom/folha/reader/CarouselView;->authorPaint:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/graphics/Paint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object v0

    .line 238
    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_569
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_581

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 239
    iget v4, v0, Landroid/graphics/Paint$FontMetrics;->ascent:F

    sub-float v4, v8, v4

    iget-object v5, v7, Lcom/folha/reader/CarouselView;->authorPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v12, v4, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 240
    add-float v8, v8, v42

    .line 241
    goto :goto_569

    .line 243
    :cond_581
    add-float v3, v8, v37

    .line 244
    move-object v0, v7

    move v4, v11

    move v5, v14

    move/from16 v6, v18

    move/from16 v2, v19

    const/4 v7, 0x0

    invoke-direct/range {v0 .. v6}, Lcom/folha/reader/CarouselView;->drawSynopsis(Landroid/graphics/Canvas;IFFFI)F

    move-result v3

    .line 246
    move-object v6, v0

    iget-object v0, v6, Lcom/folha/reader/CarouselView;->countPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v9}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 247
    add-float v3, v3, v38

    .line 248
    iget-object v0, v6, Lcom/folha/reader/CarouselView;->countPaint:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/graphics/Paint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object v0

    .line 249
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget v5, v6, Lcom/folha/reader/CarouselView;->selected:I

    const/16 v20, 0x1

    add-int/lit8 v5, v5, 0x1

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " / "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, v6, Lcom/folha/reader/CarouselView;->books:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    iget v0, v0, Landroid/graphics/Paint$FontMetrics;->ascent:F

    sub-float/2addr v3, v0

    iget-object v0, v6, Lcom/folha/reader/CarouselView;->countPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v4, v12, v3, v0}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 251
    iget-object v0, v6, Lcom/folha/reader/CarouselView;->books:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v4, 0x1

    if-le v0, v4, :cond_61e

    .line 252
    iget-object v0, v6, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    const v3, -0x661d57a4

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 253
    iget-object v0, v6, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 254
    iget-object v0, v6, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    const/high16 v3, 0x41f00000    # 30.0f

    invoke-direct {v6, v3}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 255
    iget-object v0, v6, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    const-string v3, "sans-serif"

    move/from16 v4, v17

    invoke-static {v3, v4}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 256
    const/high16 v0, 0x41b00000    # 22.0f

    invoke-direct {v6, v0}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v3

    int-to-float v3, v3

    iget-object v4, v6, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    const-string v5, "\u2039"

    move/from16 v8, v36

    invoke-virtual {v1, v5, v3, v8, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 257
    invoke-direct {v6, v0}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v0

    sub-int v0, v2, v0

    int-to-float v0, v0

    iget-object v3, v6, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    const-string v4, "\u203a"

    invoke-virtual {v1, v4, v0, v8, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 258
    iget-object v0, v6, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 261
    :cond_61e
    iget-object v0, v6, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    new-instance v29, Landroid/graphics/RadialGradient;

    mul-float v31, v16, v13

    invoke-static {v2, v10}, Ljava/lang/Math;->max(II)I

    move-result v2

    int-to-float v2, v2

    const v3, 0x3f3851ec    # 0.72f

    mul-float v32, v2, v3

    const/high16 v2, 0x59000000

    const/4 v4, 0x0

    filled-new-array {v4, v4, v2}, [I

    move-result-object v33

    const/4 v2, 0x3

    new-array v2, v2, [F

    fill-array-data v2, :array_672

    sget-object v35, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object/from16 v34, v2

    move/from16 v30, v12

    invoke-direct/range {v29 .. v35}, Landroid/graphics/RadialGradient;-><init>(FFF[I[FLandroid/graphics/Shader$TileMode;)V

    move-object/from16 v2, v29

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 264
    const/4 v2, 0x0

    iget-object v5, v6, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    const/4 v1, 0x0

    move-object/from16 v0, p1

    move/from16 v4, v16

    move/from16 v3, v22

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 265
    iget-object v0, v6, Lcom/folha/reader/CarouselView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, v7}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 266
    return-void

    .line 128
    :cond_65c
    move-object v6, v0

    :goto_65d
    return-void

    :array_65e
    .array-data 4
        0x0
        0x3ee66666    # 0.45f
        0x3f800000    # 1.0f
    .end array-data

    :array_668
    .array-data 4
        0x0
        0x3f0ccccd    # 0.55f
        0x3f800000    # 1.0f
    .end array-data

    :array_672
    .array-data 4
        0x0
        0x3f1eb852    # 0.62f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .registers 4

    .line 1007
    const/4 v0, 0x1

    sparse-switch p1, :sswitch_data_16

    .line 1021
    invoke-super {p0, p1, p2}, Landroid/view/View;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1

    .line 1018
    :sswitch_9
    invoke-direct {p0}, Lcom/folha/reader/CarouselView;->open()V

    .line 1019
    return v0

    .line 1012
    :sswitch_d
    invoke-direct {p0, v0}, Lcom/folha/reader/CarouselView;->move(I)V

    .line 1013
    return v0

    .line 1009
    :sswitch_11
    const/4 p1, -0x1

    invoke-direct {p0, p1}, Lcom/folha/reader/CarouselView;->move(I)V

    .line 1010
    return v0

    :sswitch_data_16
    .sparse-switch
        0x15 -> :sswitch_11
        0x16 -> :sswitch_d
        0x17 -> :sswitch_9
        0x3e -> :sswitch_9
        0x42 -> :sswitch_9
        0x60 -> :sswitch_9
    .end sparse-switch
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 8

    .line 1027
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v1, 0x1

    packed-switch v0, :pswitch_data_96

    .line 1044
    invoke-super {p0, p1}, Landroid/view/View;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1

    .line 1033
    :pswitch_d
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iget v2, p0, Lcom/folha/reader/CarouselView;->downX:F

    sub-float/2addr v0, v2

    .line 1034
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    iget v3, p0, Lcom/folha/reader/CarouselView;->downY:F

    sub-float/2addr v2, v3

    .line 1035
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v3

    const/high16 v4, 0x41f00000    # 30.0f

    invoke-direct {p0, v4}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v4

    int-to-float v4, v4

    cmpl-float v3, v3, v4

    const/4 v4, -0x1

    if-lez v3, :cond_41

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v3

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v5

    cmpl-float v3, v3, v5

    if-lez v3, :cond_41

    .line 1036
    const/4 p1, 0x0

    cmpg-float p1, v0, p1

    if-gez p1, :cond_3d

    move v4, v1

    :cond_3d
    invoke-direct {p0, v4}, Lcom/folha/reader/CarouselView;->move(I)V

    goto :goto_88

    .line 1037
    :cond_41
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const/high16 v3, 0x41800000    # 16.0f

    invoke-direct {p0, v3}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v5

    int-to-float v5, v5

    cmpg-float v0, v0, v5

    if-gez v0, :cond_88

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v0

    invoke-direct {p0, v3}, Lcom/folha/reader/CarouselView;->dp(F)I

    move-result v2

    int-to-float v2, v2

    cmpg-float v0, v0, v2

    if-gez v0, :cond_88

    .line 1038
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-virtual {p0}, Lcom/folha/reader/CarouselView;->getWidth()I

    move-result v2

    int-to-float v2, v2

    const/high16 v3, 0x3e800000    # 0.25f

    mul-float/2addr v2, v3

    cmpg-float v0, v0, v2

    if-gez v0, :cond_71

    invoke-direct {p0, v4}, Lcom/folha/reader/CarouselView;->move(I)V

    goto :goto_88

    .line 1039
    :cond_71
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    invoke-virtual {p0}, Lcom/folha/reader/CarouselView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const/high16 v2, 0x3f400000    # 0.75f

    mul-float/2addr v0, v2

    cmpl-float p1, p1, v0

    if-lez p1, :cond_85

    invoke-direct {p0, v1}, Lcom/folha/reader/CarouselView;->move(I)V

    goto :goto_88

    .line 1040
    :cond_85
    invoke-direct {p0}, Lcom/folha/reader/CarouselView;->open()V

    .line 1042
    :cond_88
    :goto_88
    return v1

    .line 1029
    :pswitch_89
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Lcom/folha/reader/CarouselView;->downX:F

    .line 1030
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iput p1, p0, Lcom/folha/reader/CarouselView;->downY:F

    .line 1031
    return v1

    :pswitch_data_96
    .packed-switch 0x0
        :pswitch_89
        :pswitch_d
    .end packed-switch
.end method

.method public setBooks(Ljava/util/List;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/folha/reader/Book;",
            ">;)V"
        }
    .end annotation

    .line 101
    iget v0, p0, Lcom/folha/reader/CarouselView;->selected:I

    if-ltz v0, :cond_1b

    iget v0, p0, Lcom/folha/reader/CarouselView;->selected:I

    iget-object v1, p0, Lcom/folha/reader/CarouselView;->books:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_1b

    iget-object v0, p0, Lcom/folha/reader/CarouselView;->books:Ljava/util/List;

    iget v1, p0, Lcom/folha/reader/CarouselView;->selected:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/folha/reader/Book;

    iget-object v0, v0, Lcom/folha/reader/Book;->id:Ljava/lang/String;

    goto :goto_1c

    :cond_1b
    const/4 v0, 0x0

    .line 102
    :goto_1c
    iget-object v1, p0, Lcom/folha/reader/CarouselView;->books:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 103
    iget-object v1, p0, Lcom/folha/reader/CarouselView;->books:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 104
    iget-object p1, p0, Lcom/folha/reader/CarouselView;->covers:Ljava/util/HashMap;

    invoke-virtual {p1}, Ljava/util/HashMap;->clear()V

    .line 105
    iget-object p1, p0, Lcom/folha/reader/CarouselView;->colors:Ljava/util/HashMap;

    invoke-virtual {p1}, Ljava/util/HashMap;->clear()V

    .line 106
    const/4 p1, 0x0

    iput p1, p0, Lcom/folha/reader/CarouselView;->selected:I

    .line 107
    if-eqz v0, :cond_54

    .line 108
    move v1, p1

    :goto_36
    iget-object v2, p0, Lcom/folha/reader/CarouselView;->books:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_54

    .line 109
    iget-object v2, p0, Lcom/folha/reader/CarouselView;->books:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/folha/reader/Book;

    iget-object v2, v2, Lcom/folha/reader/Book;->id:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_51

    .line 110
    iput v1, p0, Lcom/folha/reader/CarouselView;->selected:I

    .line 111
    goto :goto_54

    .line 108
    :cond_51
    add-int/lit8 v1, v1, 0x1

    goto :goto_36

    .line 115
    :cond_54
    :goto_54
    iget v0, p0, Lcom/folha/reader/CarouselView;->selected:I

    iget-object v1, p0, Lcom/folha/reader/CarouselView;->books:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-lt v0, v1, :cond_6c

    iget-object v0, p0, Lcom/folha/reader/CarouselView;->books:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-static {p1, v0}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lcom/folha/reader/CarouselView;->selected:I

    .line 116
    :cond_6c
    invoke-virtual {p0}, Lcom/folha/reader/CarouselView;->invalidate()V

    .line 117
    return-void
.end method

.method public setHomeDark(Z)V
    .registers 2

    .line 96
    iput-boolean p1, p0, Lcom/folha/reader/CarouselView;->homeDark:Z

    .line 97
    invoke-virtual {p0}, Lcom/folha/reader/CarouselView;->invalidate()V

    .line 98
    return-void
.end method

.method public setListener(Lcom/folha/reader/CarouselView$Listener;)V
    .registers 2

    .line 87
    iput-object p1, p0, Lcom/folha/reader/CarouselView;->listener:Lcom/folha/reader/CarouselView$Listener;

    .line 88
    return-void
.end method

.method public setShelfStyle(I)V
    .registers 2

    .line 91
    iput p1, p0, Lcom/folha/reader/CarouselView;->shelfStyle:I

    .line 92
    invoke-virtual {p0}, Lcom/folha/reader/CarouselView;->invalidate()V

    .line 93
    return-void
.end method
