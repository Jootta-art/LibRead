.class public final synthetic Lcom/folha/reader/MainActivity$$ExternalSyntheticLambda15;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/folha/reader/Prefs;

.field public final synthetic f$1:Landroid/widget/TextView;


# direct methods
.method public synthetic constructor <init>(Lcom/folha/reader/Prefs;Landroid/widget/TextView;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/folha/reader/MainActivity$$ExternalSyntheticLambda15;->f$0:Lcom/folha/reader/Prefs;

    iput-object p2, p0, Lcom/folha/reader/MainActivity$$ExternalSyntheticLambda15;->f$1:Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/folha/reader/MainActivity$$ExternalSyntheticLambda15;->f$0:Lcom/folha/reader/Prefs;

    iget-object v1, p0, Lcom/folha/reader/MainActivity$$ExternalSyntheticLambda15;->f$1:Landroid/widget/TextView;

    invoke-static {v0, v1, p1}, Lcom/folha/reader/MainActivity;->lambda$showSettings$21(Lcom/folha/reader/Prefs;Landroid/widget/TextView;Landroid/view/View;)V

    return-void
.end method
