.class public final synthetic Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda12;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/folha/reader/ReaderActivity;

.field public final synthetic f$1:Ljava/util/List;

.field public final synthetic f$2:Landroid/widget/TextView;

.field public final synthetic f$3:Landroid/widget/TextView;


# direct methods
.method public synthetic constructor <init>(Lcom/folha/reader/ReaderActivity;Ljava/util/List;Landroid/widget/TextView;Landroid/widget/TextView;)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda12;->f$0:Lcom/folha/reader/ReaderActivity;

    iput-object p2, p0, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda12;->f$1:Ljava/util/List;

    iput-object p3, p0, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda12;->f$2:Landroid/widget/TextView;

    iput-object p4, p0, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda12;->f$3:Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .registers 9

    .line 0
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda12;->f$0:Lcom/folha/reader/ReaderActivity;

    iget-object v1, p0, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda12;->f$1:Ljava/util/List;

    iget-object v2, p0, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda12;->f$2:Landroid/widget/TextView;

    iget-object v3, p0, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda12;->f$3:Landroid/widget/TextView;

    move-object v4, p1

    move v5, p2

    invoke-virtual/range {v0 .. v5}, Lcom/folha/reader/ReaderActivity;->lambda$showLanguageDialog$78$com-folha-reader-ReaderActivity(Ljava/util/List;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/content/DialogInterface;I)V

    return-void
.end method
