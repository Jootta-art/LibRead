.class public final synthetic Lcom/folha/reader/MainActivity$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/folha/reader/MainActivity;

.field public final synthetic f$1:Landroid/app/Dialog;

.field public final synthetic f$2:Lcom/folha/reader/Book;


# direct methods
.method public synthetic constructor <init>(Lcom/folha/reader/MainActivity;Landroid/app/Dialog;Lcom/folha/reader/Book;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/folha/reader/MainActivity$$ExternalSyntheticLambda5;->f$0:Lcom/folha/reader/MainActivity;

    iput-object p2, p0, Lcom/folha/reader/MainActivity$$ExternalSyntheticLambda5;->f$1:Landroid/app/Dialog;

    iput-object p3, p0, Lcom/folha/reader/MainActivity$$ExternalSyntheticLambda5;->f$2:Lcom/folha/reader/Book;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/folha/reader/MainActivity$$ExternalSyntheticLambda5;->f$0:Lcom/folha/reader/MainActivity;

    iget-object v1, p0, Lcom/folha/reader/MainActivity$$ExternalSyntheticLambda5;->f$1:Landroid/app/Dialog;

    iget-object v2, p0, Lcom/folha/reader/MainActivity$$ExternalSyntheticLambda5;->f$2:Lcom/folha/reader/Book;

    invoke-virtual {v0, v1, v2, p1}, Lcom/folha/reader/MainActivity;->lambda$showBookPopup$13$com-folha-reader-MainActivity(Landroid/app/Dialog;Lcom/folha/reader/Book;Landroid/view/View;)V

    return-void
.end method
