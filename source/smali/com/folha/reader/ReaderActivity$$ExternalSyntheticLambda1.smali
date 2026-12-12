.class public final synthetic Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/folha/reader/ReaderActivity;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Landroid/widget/EditText;

.field public final synthetic f$3:I

.field public final synthetic f$4:I

.field public final synthetic f$5:Landroid/app/Dialog;


# direct methods
.method public synthetic constructor <init>(Lcom/folha/reader/ReaderActivity;Ljava/lang/String;Landroid/widget/EditText;IILandroid/app/Dialog;)V
    .registers 7

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda1;->f$0:Lcom/folha/reader/ReaderActivity;

    iput-object p2, p0, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda1;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda1;->f$2:Landroid/widget/EditText;

    iput p4, p0, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda1;->f$3:I

    iput p5, p0, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda1;->f$4:I

    iput-object p6, p0, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda1;->f$5:Landroid/app/Dialog;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 9

    .line 0
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda1;->f$0:Lcom/folha/reader/ReaderActivity;

    iget-object v1, p0, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda1;->f$1:Ljava/lang/String;

    iget-object v2, p0, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda1;->f$2:Landroid/widget/EditText;

    iget v3, p0, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda1;->f$3:I

    iget v4, p0, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda1;->f$4:I

    iget-object v5, p0, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda1;->f$5:Landroid/app/Dialog;

    move-object v6, p1

    invoke-virtual/range {v0 .. v6}, Lcom/folha/reader/ReaderActivity;->lambda$showNoteDialog$66$com-folha-reader-ReaderActivity(Ljava/lang/String;Landroid/widget/EditText;IILandroid/app/Dialog;Landroid/view/View;)V

    return-void
.end method
