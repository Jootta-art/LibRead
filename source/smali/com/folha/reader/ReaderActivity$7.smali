.class Lcom/folha/reader/ReaderActivity$7;
.super Landroid/view/GestureDetector$SimpleOnGestureListener;
.source "ReaderActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/folha/reader/ReaderActivity;->setupPanelTabs()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/folha/reader/ReaderActivity;


# direct methods
.method constructor <init>(Lcom/folha/reader/ReaderActivity;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 1888
    iput-object p1, p0, Lcom/folha/reader/ReaderActivity$7;->this$0:Lcom/folha/reader/ReaderActivity;

    invoke-direct {p0}, Landroid/view/GestureDetector$SimpleOnGestureListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onFling(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z
    .registers 7

    .line 1891
    const/4 p3, 0x0

    if-eqz p1, :cond_65

    if-nez p2, :cond_6

    goto :goto_65

    .line 1892
    :cond_6
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result p4

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    sub-float/2addr p4, v0

    .line 1893
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result p2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    sub-float/2addr p2, p1

    .line 1894
    invoke-static {p4}, Ljava/lang/Math;->abs(F)F

    move-result p1

    iget-object v0, p0, Lcom/folha/reader/ReaderActivity$7;->this$0:Lcom/folha/reader/ReaderActivity;

    const/16 v1, 0x40

    # invokes: Lcom/folha/reader/ReaderActivity;->dp(I)I
    invoke-static {v0, v1}, Lcom/folha/reader/ReaderActivity;->access$1000(Lcom/folha/reader/ReaderActivity;I)I

    move-result v0

    int-to-float v0, v0

    cmpl-float p1, p1, v0

    if-lez p1, :cond_64

    invoke-static {p4}, Ljava/lang/Math;->abs(F)F

    move-result p1

    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result p2

    const v0, 0x3fb33333    # 1.4f

    mul-float/2addr p2, v0

    cmpl-float p1, p1, p2

    if-lez p1, :cond_64

    .line 1895
    iget-object p1, p0, Lcom/folha/reader/ReaderActivity$7;->this$0:Lcom/folha/reader/ReaderActivity;

    const/4 p2, 0x0

    cmpg-float p2, p4, p2

    const/4 p4, 0x1

    if-gez p2, :cond_55

    iget-object p2, p0, Lcom/folha/reader/ReaderActivity$7;->this$0:Lcom/folha/reader/ReaderActivity;

    # getter for: Lcom/folha/reader/ReaderActivity;->tabStarts:[I
    invoke-static {p2}, Lcom/folha/reader/ReaderActivity;->access$1100(Lcom/folha/reader/ReaderActivity;)[I

    move-result-object p2

    array-length p2, p2

    sub-int/2addr p2, p4

    iget-object p3, p0, Lcom/folha/reader/ReaderActivity$7;->this$0:Lcom/folha/reader/ReaderActivity;

    # getter for: Lcom/folha/reader/ReaderActivity;->activeTab:I
    invoke-static {p3}, Lcom/folha/reader/ReaderActivity;->access$1200(Lcom/folha/reader/ReaderActivity;)I

    move-result p3

    add-int/2addr p3, p4

    invoke-static {p2, p3}, Ljava/lang/Math;->min(II)I

    move-result p2

    goto :goto_60

    .line 1896
    :cond_55
    iget-object p2, p0, Lcom/folha/reader/ReaderActivity$7;->this$0:Lcom/folha/reader/ReaderActivity;

    # getter for: Lcom/folha/reader/ReaderActivity;->activeTab:I
    invoke-static {p2}, Lcom/folha/reader/ReaderActivity;->access$1200(Lcom/folha/reader/ReaderActivity;)I

    move-result p2

    sub-int/2addr p2, p4

    invoke-static {p3, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    .line 1895
    :goto_60
    # invokes: Lcom/folha/reader/ReaderActivity;->selectTab(I)V
    invoke-static {p1, p2}, Lcom/folha/reader/ReaderActivity;->access$1300(Lcom/folha/reader/ReaderActivity;I)V

    .line 1897
    return p4

    .line 1899
    :cond_64
    return p3

    .line 1891
    :cond_65
    :goto_65
    return p3
.end method
