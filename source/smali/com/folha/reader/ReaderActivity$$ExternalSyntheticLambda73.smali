.class public final synthetic Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda73;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# instance fields
.field public final synthetic f$0:Lcom/folha/reader/ReaderActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/folha/reader/ReaderActivity;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda73;->f$0:Lcom/folha/reader/ReaderActivity;

    return-void
.end method


# virtual methods
.method public final onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda73;->f$0:Lcom/folha/reader/ReaderActivity;

    invoke-virtual {v0, p1, p2}, Lcom/folha/reader/ReaderActivity;->lambda$bindViews$21$com-folha-reader-ReaderActivity(Landroid/view/View;Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method
