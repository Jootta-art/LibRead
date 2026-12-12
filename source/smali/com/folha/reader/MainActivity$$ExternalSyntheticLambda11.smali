.class public final synthetic Lcom/folha/reader/MainActivity$$ExternalSyntheticLambda11;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/folha/reader/MainActivity;

.field public final synthetic f$1:Lcom/folha/reader/Prefs;


# direct methods
.method public synthetic constructor <init>(Lcom/folha/reader/MainActivity;Lcom/folha/reader/Prefs;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/folha/reader/MainActivity$$ExternalSyntheticLambda11;->f$0:Lcom/folha/reader/MainActivity;

    iput-object p2, p0, Lcom/folha/reader/MainActivity$$ExternalSyntheticLambda11;->f$1:Lcom/folha/reader/Prefs;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/folha/reader/MainActivity$$ExternalSyntheticLambda11;->f$0:Lcom/folha/reader/MainActivity;

    iget-object v1, p0, Lcom/folha/reader/MainActivity$$ExternalSyntheticLambda11;->f$1:Lcom/folha/reader/Prefs;

    invoke-virtual {v0, v1, p1, p2}, Lcom/folha/reader/MainActivity;->lambda$showSettings$28$com-folha-reader-MainActivity(Lcom/folha/reader/Prefs;Landroid/content/DialogInterface;I)V

    return-void
.end method
