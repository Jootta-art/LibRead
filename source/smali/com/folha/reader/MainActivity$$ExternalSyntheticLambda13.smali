.class public final synthetic Lcom/folha/reader/MainActivity$$ExternalSyntheticLambda13;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/folha/reader/MainActivity$ValueSink;


# instance fields
.field public final synthetic f$0:Lcom/folha/reader/Prefs;


# direct methods
.method public synthetic constructor <init>(Lcom/folha/reader/Prefs;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/folha/reader/MainActivity$$ExternalSyntheticLambda13;->f$0:Lcom/folha/reader/Prefs;

    return-void
.end method


# virtual methods
.method public final on(I)V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/folha/reader/MainActivity$$ExternalSyntheticLambda13;->f$0:Lcom/folha/reader/Prefs;

    invoke-static {v0, p1}, Lcom/folha/reader/MainActivity;->lambda$showSettings$19(Lcom/folha/reader/Prefs;I)V

    return-void
.end method
