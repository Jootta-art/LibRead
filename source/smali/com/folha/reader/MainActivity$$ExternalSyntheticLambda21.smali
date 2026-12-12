.class public final synthetic Lcom/folha/reader/MainActivity$$ExternalSyntheticLambda21;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/folha/reader/MainActivity;

.field public final synthetic f$1:Ljava/util/List;

.field public final synthetic f$2:Z


# direct methods
.method public synthetic constructor <init>(Lcom/folha/reader/MainActivity;Ljava/util/List;Z)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/folha/reader/MainActivity$$ExternalSyntheticLambda21;->f$0:Lcom/folha/reader/MainActivity;

    iput-object p2, p0, Lcom/folha/reader/MainActivity$$ExternalSyntheticLambda21;->f$1:Ljava/util/List;

    iput-boolean p3, p0, Lcom/folha/reader/MainActivity$$ExternalSyntheticLambda21;->f$2:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/folha/reader/MainActivity$$ExternalSyntheticLambda21;->f$0:Lcom/folha/reader/MainActivity;

    iget-object v1, p0, Lcom/folha/reader/MainActivity$$ExternalSyntheticLambda21;->f$1:Ljava/util/List;

    iget-boolean v2, p0, Lcom/folha/reader/MainActivity$$ExternalSyntheticLambda21;->f$2:Z

    invoke-virtual {v0, v1, v2}, Lcom/folha/reader/MainActivity;->lambda$startImport$12$com-folha-reader-MainActivity(Ljava/util/List;Z)V

    return-void
.end method
