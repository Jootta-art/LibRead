.class public final synthetic Lcom/folha/reader/MainActivity$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# instance fields
.field public final synthetic f$0:Lcom/folha/reader/MainActivity;

.field public final synthetic f$1:Lcom/folha/reader/Book;


# direct methods
.method public synthetic constructor <init>(Lcom/folha/reader/MainActivity;Lcom/folha/reader/Book;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/folha/reader/MainActivity$$ExternalSyntheticLambda1;->f$0:Lcom/folha/reader/MainActivity;

    iput-object p2, p0, Lcom/folha/reader/MainActivity$$ExternalSyntheticLambda1;->f$1:Lcom/folha/reader/Book;

    return-void
.end method


# virtual methods
.method public final onLongClick(Landroid/view/View;)Z
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/folha/reader/MainActivity$$ExternalSyntheticLambda1;->f$0:Lcom/folha/reader/MainActivity;

    iget-object v1, p0, Lcom/folha/reader/MainActivity$$ExternalSyntheticLambda1;->f$1:Lcom/folha/reader/Book;

    invoke-virtual {v0, v1, p1}, Lcom/folha/reader/MainActivity;->lambda$buildShelf$8$com-folha-reader-MainActivity(Lcom/folha/reader/Book;Landroid/view/View;)Z

    move-result p1

    return p1
.end method
