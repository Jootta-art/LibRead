.class public final synthetic Lcom/folha/reader/MainActivity$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/folha/reader/MainActivity;

.field public final synthetic f$1:Landroid/view/ViewGroup;

.field public final synthetic f$2:Landroid/widget/ImageView;

.field public final synthetic f$3:Lcom/folha/reader/Book;


# direct methods
.method public synthetic constructor <init>(Lcom/folha/reader/MainActivity;Landroid/view/ViewGroup;Landroid/widget/ImageView;Lcom/folha/reader/Book;)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/folha/reader/MainActivity$$ExternalSyntheticLambda2;->f$0:Lcom/folha/reader/MainActivity;

    iput-object p2, p0, Lcom/folha/reader/MainActivity$$ExternalSyntheticLambda2;->f$1:Landroid/view/ViewGroup;

    iput-object p3, p0, Lcom/folha/reader/MainActivity$$ExternalSyntheticLambda2;->f$2:Landroid/widget/ImageView;

    iput-object p4, p0, Lcom/folha/reader/MainActivity$$ExternalSyntheticLambda2;->f$3:Lcom/folha/reader/Book;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/folha/reader/MainActivity$$ExternalSyntheticLambda2;->f$0:Lcom/folha/reader/MainActivity;

    iget-object v1, p0, Lcom/folha/reader/MainActivity$$ExternalSyntheticLambda2;->f$1:Landroid/view/ViewGroup;

    iget-object v2, p0, Lcom/folha/reader/MainActivity$$ExternalSyntheticLambda2;->f$2:Landroid/widget/ImageView;

    iget-object v3, p0, Lcom/folha/reader/MainActivity$$ExternalSyntheticLambda2;->f$3:Lcom/folha/reader/Book;

    invoke-virtual {v0, v1, v2, v3}, Lcom/folha/reader/MainActivity;->lambda$openBookAnimated$9$com-folha-reader-MainActivity(Landroid/view/ViewGroup;Landroid/widget/ImageView;Lcom/folha/reader/Book;)V

    return-void
.end method
