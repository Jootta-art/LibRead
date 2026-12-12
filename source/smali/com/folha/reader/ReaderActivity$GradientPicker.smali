.class Lcom/folha/reader/ReaderActivity$GradientPicker;
.super Landroid/view/View;
.source "ReaderActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/folha/reader/ReaderActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "GradientPicker"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/folha/reader/ReaderActivity$GradientPicker$Listener;
    }
.end annotation


# instance fields
.field private final d:F

.field private listener:Lcom/folha/reader/ReaderActivity$GradientPicker$Listener;

.field private map:Landroid/graphics/Bitmap;

.field private final p:Landroid/graphics/Paint;

.field private selX:F

.field private selY:F

.field private final stroke:Landroid/graphics/Paint;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .registers 4

    .line 1214
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1206
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x2

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/folha/reader/ReaderActivity$GradientPicker;->p:Landroid/graphics/Paint;

    .line 1207
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/folha/reader/ReaderActivity$GradientPicker;->stroke:Landroid/graphics/Paint;

    .line 1209
    const p1, 0x3dcccccd    # 0.1f

    iput p1, p0, Lcom/folha/reader/ReaderActivity$GradientPicker;->selX:F

    const p1, 0x3ecccccd    # 0.4f

    iput p1, p0, Lcom/folha/reader/ReaderActivity$GradientPicker;->selY:F

    .line 1215
    invoke-virtual {p0}, Lcom/folha/reader/ReaderActivity$GradientPicker;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    iput p1, p0, Lcom/folha/reader/ReaderActivity$GradientPicker;->d:F

    .line 1216
    iget-object p1, p0, Lcom/folha/reader/ReaderActivity$GradientPicker;->stroke:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1217
    iget-object p1, p0, Lcom/folha/reader/ReaderActivity$GradientPicker;->stroke:Landroid/graphics/Paint;

    const/high16 v0, 0x40000000    # 2.0f

    iget v1, p0, Lcom/folha/reader/ReaderActivity$GradientPicker;->d:F

    mul-float/2addr v1, v0

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1218
    return-void
.end method

.method private ensureMap()V
    .registers 11

    .line 1225
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity$GradientPicker;->map:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_5

    return-void

    .line 1226
    :cond_5
    nop

    .line 1227
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    const/16 v1, 0x80

    const/16 v2, 0x40

    invoke-static {v1, v2, v0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/folha/reader/ReaderActivity$GradientPicker;->map:Landroid/graphics/Bitmap;

    .line 1228
    const/4 v0, 0x0

    move v3, v0

    :goto_14
    if-ge v3, v2, :cond_4a

    .line 1229
    int-to-float v4, v3

    const/16 v5, 0x3f

    int-to-float v5, v5

    div-float/2addr v4, v5

    const v5, 0x3f6e147b    # 0.93f

    mul-float/2addr v4, v5

    const/high16 v5, 0x3f800000    # 1.0f

    sub-float/2addr v5, v4

    .line 1230
    move v4, v0

    :goto_23
    if-ge v4, v1, :cond_47

    .line 1231
    int-to-float v6, v4

    const/16 v7, 0x7f

    int-to-float v7, v7

    div-float/2addr v6, v7

    const/high16 v7, 0x43b40000    # 360.0f

    mul-float/2addr v6, v7

    .line 1232
    iget-object v7, p0, Lcom/folha/reader/ReaderActivity$GradientPicker;->map:Landroid/graphics/Bitmap;

    const/4 v8, 0x3

    new-array v8, v8, [F

    aput v6, v8, v0

    const v6, 0x3f3851ec    # 0.72f

    const/4 v9, 0x1

    aput v6, v8, v9

    const/4 v6, 0x2

    aput v5, v8, v6

    invoke-static {v8}, Landroid/graphics/Color;->HSVToColor([F)I

    move-result v6

    invoke-virtual {v7, v4, v3, v6}, Landroid/graphics/Bitmap;->setPixel(III)V

    .line 1230
    add-int/lit8 v4, v4, 0x1

    goto :goto_23

    .line 1228
    :cond_47
    add-int/lit8 v3, v3, 0x1

    goto :goto_14

    .line 1235
    :cond_4a
    return-void
.end method


# virtual methods
.method color()I
    .registers 5

    .line 1238
    iget v0, p0, Lcom/folha/reader/ReaderActivity$GradientPicker;->selX:F

    const/high16 v1, 0x43b40000    # 360.0f

    mul-float/2addr v0, v1

    iget v1, p0, Lcom/folha/reader/ReaderActivity$GradientPicker;->selY:F

    const v2, 0x3f6e147b    # 0.93f

    mul-float/2addr v1, v2

    const/high16 v2, 0x3f800000    # 1.0f

    sub-float/2addr v2, v1

    const/4 v1, 0x3

    new-array v1, v1, [F

    const/4 v3, 0x0

    aput v0, v1, v3

    const v0, 0x3f3851ec    # 0.72f

    const/4 v3, 0x1

    aput v0, v1, v3

    const/4 v0, 0x2

    aput v2, v1, v0

    invoke-static {v1}, Landroid/graphics/Color;->HSVToColor([F)I

    move-result v0

    return v0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 6

    .line 1251
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity$GradientPicker;->ensureMap()V

    .line 1252
    new-instance v0, Landroid/graphics/RectF;

    invoke-virtual {p0}, Lcom/folha/reader/ReaderActivity$GradientPicker;->getWidth()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p0}, Lcom/folha/reader/ReaderActivity$GradientPicker;->getHeight()I

    move-result v2

    int-to-float v2, v2

    const/4 v3, 0x0

    invoke-direct {v0, v3, v3, v1, v2}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 1253
    iget-object v1, p0, Lcom/folha/reader/ReaderActivity$GradientPicker;->map:Landroid/graphics/Bitmap;

    const/4 v2, 0x0

    iget-object v3, p0, Lcom/folha/reader/ReaderActivity$GradientPicker;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2, v0, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 1254
    iget v0, p0, Lcom/folha/reader/ReaderActivity$GradientPicker;->selX:F

    invoke-virtual {p0}, Lcom/folha/reader/ReaderActivity$GradientPicker;->getWidth()I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr v0, v1

    iget v1, p0, Lcom/folha/reader/ReaderActivity$GradientPicker;->selY:F

    invoke-virtual {p0}, Lcom/folha/reader/ReaderActivity$GradientPicker;->getHeight()I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v1, v2

    .line 1255
    iget-object v2, p0, Lcom/folha/reader/ReaderActivity$GradientPicker;->stroke:Landroid/graphics/Paint;

    const/high16 v3, -0x34000000    # -3.3554432E7f

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 1256
    const/high16 v2, 0x41400000    # 12.0f

    iget v3, p0, Lcom/folha/reader/ReaderActivity$GradientPicker;->d:F

    mul-float/2addr v3, v2

    iget-object v2, p0, Lcom/folha/reader/ReaderActivity$GradientPicker;->stroke:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v3, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1257
    iget-object v2, p0, Lcom/folha/reader/ReaderActivity$GradientPicker;->stroke:Landroid/graphics/Paint;

    const/4 v3, -0x1

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 1258
    const/high16 v2, 0x41200000    # 10.0f

    iget v3, p0, Lcom/folha/reader/ReaderActivity$GradientPicker;->d:F

    mul-float/2addr v3, v2

    iget-object v2, p0, Lcom/folha/reader/ReaderActivity$GradientPicker;->stroke:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v3, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1259
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 6

    .line 1263
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    .line 1264
    if-eqz v0, :cond_f

    const/4 v1, 0x2

    if-ne v0, v1, :cond_a

    goto :goto_f

    .line 1271
    :cond_a
    invoke-super {p0, p1}, Landroid/view/View;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1

    .line 1265
    :cond_f
    :goto_f
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-virtual {p0}, Lcom/folha/reader/ReaderActivity$GradientPicker;->getWidth()I

    move-result v1

    const/4 v2, 0x1

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v0, v1

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const/4 v3, 0x0

    invoke-static {v3, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iput v0, p0, Lcom/folha/reader/ReaderActivity$GradientPicker;->selX:F

    .line 1266
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    invoke-virtual {p0}, Lcom/folha/reader/ReaderActivity$GradientPicker;->getHeight()I

    move-result v0

    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    int-to-float v0, v0

    div-float/2addr p1, v0

    invoke-static {v1, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    invoke-static {v3, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    iput p1, p0, Lcom/folha/reader/ReaderActivity$GradientPicker;->selY:F

    .line 1267
    invoke-virtual {p0}, Lcom/folha/reader/ReaderActivity$GradientPicker;->invalidate()V

    .line 1268
    iget-object p1, p0, Lcom/folha/reader/ReaderActivity$GradientPicker;->listener:Lcom/folha/reader/ReaderActivity$GradientPicker$Listener;

    if-eqz p1, :cond_53

    iget-object p1, p0, Lcom/folha/reader/ReaderActivity$GradientPicker;->listener:Lcom/folha/reader/ReaderActivity$GradientPicker$Listener;

    invoke-virtual {p0}, Lcom/folha/reader/ReaderActivity$GradientPicker;->color()I

    move-result v0

    invoke-interface {p1, v0}, Lcom/folha/reader/ReaderActivity$GradientPicker$Listener;->onColor(I)V

    .line 1269
    :cond_53
    return v2
.end method

.method setColor(I)V
    .registers 5

    .line 1242
    const/4 v0, 0x3

    new-array v0, v0, [F

    .line 1243
    invoke-static {p1, v0}, Landroid/graphics/Color;->colorToHSV(I[F)V

    .line 1244
    const/4 p1, 0x0

    aget p1, v0, p1

    const/high16 v1, 0x43b40000    # 360.0f

    div-float/2addr p1, v1

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v1, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    const/4 v2, 0x0

    invoke-static {v2, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    iput p1, p0, Lcom/folha/reader/ReaderActivity$GradientPicker;->selX:F

    .line 1245
    const/4 p1, 0x2

    aget p1, v0, p1

    sub-float p1, v1, p1

    const v0, 0x3f6e147b    # 0.93f

    div-float/2addr p1, v0

    invoke-static {v1, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    invoke-static {v2, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    iput p1, p0, Lcom/folha/reader/ReaderActivity$GradientPicker;->selY:F

    .line 1246
    invoke-virtual {p0}, Lcom/folha/reader/ReaderActivity$GradientPicker;->invalidate()V

    .line 1247
    return-void
.end method

.method setListener(Lcom/folha/reader/ReaderActivity$GradientPicker$Listener;)V
    .registers 2

    .line 1221
    iput-object p1, p0, Lcom/folha/reader/ReaderActivity$GradientPicker;->listener:Lcom/folha/reader/ReaderActivity$GradientPicker$Listener;

    .line 1222
    return-void
.end method
