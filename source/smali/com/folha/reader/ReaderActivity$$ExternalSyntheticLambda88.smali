.class public final synthetic Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda88;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/folha/reader/ReaderActivity;

.field public final synthetic f$1:Landroid/widget/EditText;

.field public final synthetic f$2:Landroid/widget/TextView;

.field public final synthetic f$3:Landroid/widget/EditText;


# direct methods
.method public synthetic constructor <init>(Lcom/folha/reader/ReaderActivity;Landroid/widget/EditText;Landroid/widget/TextView;Landroid/widget/EditText;)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda88;->f$0:Lcom/folha/reader/ReaderActivity;

    iput-object p2, p0, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda88;->f$1:Landroid/widget/EditText;

    iput-object p3, p0, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda88;->f$2:Landroid/widget/TextView;

    iput-object p4, p0, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda88;->f$3:Landroid/widget/EditText;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda88;->f$0:Lcom/folha/reader/ReaderActivity;

    iget-object v1, p0, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda88;->f$1:Landroid/widget/EditText;

    iget-object v2, p0, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda88;->f$2:Landroid/widget/TextView;

    iget-object v3, p0, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda88;->f$3:Landroid/widget/EditText;

    invoke-virtual {v0, v1, v2, v3}, Lcom/folha/reader/ReaderActivity;->lambda$showCustomThemeDialog$27$com-folha-reader-ReaderActivity(Landroid/widget/EditText;Landroid/widget/TextView;Landroid/widget/EditText;)V

    return-void
.end method
