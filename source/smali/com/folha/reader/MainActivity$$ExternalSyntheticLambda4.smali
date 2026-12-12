.class public final synthetic Lcom/folha/reader/MainActivity$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/folha/reader/CarouselView;


# direct methods
.method public synthetic constructor <init>(Lcom/folha/reader/CarouselView;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/folha/reader/MainActivity$$ExternalSyntheticLambda4;->f$0:Lcom/folha/reader/CarouselView;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/folha/reader/MainActivity$$ExternalSyntheticLambda4;->f$0:Lcom/folha/reader/CarouselView;

    invoke-virtual {v0}, Landroid/view/View;->invalidate()V

    return-void
.end method
