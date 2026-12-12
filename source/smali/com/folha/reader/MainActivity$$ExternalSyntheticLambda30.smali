.class public final synthetic Lcom/folha/reader/MainActivity$$ExternalSyntheticLambda30;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/folha/reader/MainActivity;

.field public final synthetic f$1:I

.field public final synthetic f$2:Ljava/util/List;

.field public final synthetic f$3:Z

.field public final synthetic f$4:Lcom/folha/reader/Book;


# direct methods
.method public synthetic constructor <init>(Lcom/folha/reader/MainActivity;ILjava/util/List;ZLcom/folha/reader/Book;)V
    .registers 6

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/folha/reader/MainActivity$$ExternalSyntheticLambda30;->f$0:Lcom/folha/reader/MainActivity;

    iput p2, p0, Lcom/folha/reader/MainActivity$$ExternalSyntheticLambda30;->f$1:I

    iput-object p3, p0, Lcom/folha/reader/MainActivity$$ExternalSyntheticLambda30;->f$2:Ljava/util/List;

    iput-boolean p4, p0, Lcom/folha/reader/MainActivity$$ExternalSyntheticLambda30;->f$3:Z

    iput-object p5, p0, Lcom/folha/reader/MainActivity$$ExternalSyntheticLambda30;->f$4:Lcom/folha/reader/Book;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 6

    .line 0
    iget-object v0, p0, Lcom/folha/reader/MainActivity$$ExternalSyntheticLambda30;->f$0:Lcom/folha/reader/MainActivity;

    iget v1, p0, Lcom/folha/reader/MainActivity$$ExternalSyntheticLambda30;->f$1:I

    iget-object v2, p0, Lcom/folha/reader/MainActivity$$ExternalSyntheticLambda30;->f$2:Ljava/util/List;

    iget-boolean v3, p0, Lcom/folha/reader/MainActivity$$ExternalSyntheticLambda30;->f$3:Z

    iget-object v4, p0, Lcom/folha/reader/MainActivity$$ExternalSyntheticLambda30;->f$4:Lcom/folha/reader/Book;

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/folha/reader/MainActivity;->lambda$startImport$11$com-folha-reader-MainActivity(ILjava/util/List;ZLcom/folha/reader/Book;)V

    return-void
.end method
