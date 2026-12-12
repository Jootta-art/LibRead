.class public final synthetic Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda7;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/folha/reader/ReaderActivity$GradientPicker$Listener;


# instance fields
.field public final synthetic f$0:Lcom/folha/reader/ReaderActivity;

.field public final synthetic f$1:[Z

.field public final synthetic f$2:Landroid/widget/EditText;

.field public final synthetic f$3:Landroid/widget/TextView;


# direct methods
.method public synthetic constructor <init>(Lcom/folha/reader/ReaderActivity;[ZLandroid/widget/EditText;Landroid/widget/TextView;)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda7;->f$0:Lcom/folha/reader/ReaderActivity;

    iput-object p2, p0, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda7;->f$1:[Z

    iput-object p3, p0, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda7;->f$2:Landroid/widget/EditText;

    iput-object p4, p0, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda7;->f$3:Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method public final onColor(I)V
    .registers 6

    .line 0
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda7;->f$0:Lcom/folha/reader/ReaderActivity;

    iget-object v1, p0, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda7;->f$1:[Z

    iget-object v2, p0, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda7;->f$2:Landroid/widget/EditText;

    iget-object v3, p0, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda7;->f$3:Landroid/widget/TextView;

    invoke-virtual {v0, v1, v2, v3, p1}, Lcom/folha/reader/ReaderActivity;->lambda$showTextColorDialog$56$com-folha-reader-ReaderActivity([ZLandroid/widget/EditText;Landroid/widget/TextView;I)V

    return-void
.end method
