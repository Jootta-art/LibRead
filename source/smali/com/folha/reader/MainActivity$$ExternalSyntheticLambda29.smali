.class public final synthetic Lcom/folha/reader/MainActivity$$ExternalSyntheticLambda29;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/folha/reader/MainActivity;

.field public final synthetic f$1:I

.field public final synthetic f$2:Ljava/util/List;


# direct methods
.method public synthetic constructor <init>(Lcom/folha/reader/MainActivity;ILjava/util/List;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/folha/reader/MainActivity$$ExternalSyntheticLambda29;->f$0:Lcom/folha/reader/MainActivity;

    iput p2, p0, Lcom/folha/reader/MainActivity$$ExternalSyntheticLambda29;->f$1:I

    iput-object p3, p0, Lcom/folha/reader/MainActivity$$ExternalSyntheticLambda29;->f$2:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/folha/reader/MainActivity$$ExternalSyntheticLambda29;->f$0:Lcom/folha/reader/MainActivity;

    iget v1, p0, Lcom/folha/reader/MainActivity$$ExternalSyntheticLambda29;->f$1:I

    iget-object v2, p0, Lcom/folha/reader/MainActivity$$ExternalSyntheticLambda29;->f$2:Ljava/util/List;

    invoke-virtual {v0, v1, v2}, Lcom/folha/reader/MainActivity;->lambda$startImport$10$com-folha-reader-MainActivity(ILjava/util/List;)V

    return-void
.end method
