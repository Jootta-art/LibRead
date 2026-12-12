.class public final synthetic Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda24;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# instance fields
.field public final synthetic f$0:Lcom/folha/reader/ReaderActivity;

.field public final synthetic f$1:Landroid/view/GestureDetector;

.field public final synthetic f$2:Landroid/view/View;


# direct methods
.method public synthetic constructor <init>(Lcom/folha/reader/ReaderActivity;Landroid/view/GestureDetector;Landroid/view/View;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda24;->f$0:Lcom/folha/reader/ReaderActivity;

    iput-object p2, p0, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda24;->f$1:Landroid/view/GestureDetector;

    iput-object p3, p0, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda24;->f$2:Landroid/view/View;

    return-void
.end method


# virtual methods
.method public final onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 6

    .line 0
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda24;->f$0:Lcom/folha/reader/ReaderActivity;

    iget-object v1, p0, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda24;->f$1:Landroid/view/GestureDetector;

    iget-object v2, p0, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda24;->f$2:Landroid/view/View;

    invoke-virtual {v0, v1, v2, p1, p2}, Lcom/folha/reader/ReaderActivity;->lambda$setupPanelTabs$72$com-folha-reader-ReaderActivity(Landroid/view/GestureDetector;Landroid/view/View;Landroid/view/View;Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method
