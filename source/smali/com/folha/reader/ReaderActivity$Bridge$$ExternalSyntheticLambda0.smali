.class public final synthetic Lcom/folha/reader/ReaderActivity$Bridge$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/folha/reader/ReaderActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/folha/reader/ReaderActivity;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/folha/reader/ReaderActivity$Bridge$$ExternalSyntheticLambda0;->f$0:Lcom/folha/reader/ReaderActivity;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity$Bridge$$ExternalSyntheticLambda0;->f$0:Lcom/folha/reader/ReaderActivity;

    invoke-static {v0}, Lcom/folha/reader/ReaderActivity$Bridge;->lambda$gestureEnd$5(Lcom/folha/reader/ReaderActivity;)V

    return-void
.end method
