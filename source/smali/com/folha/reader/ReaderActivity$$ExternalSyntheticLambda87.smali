.class public final synthetic Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda87;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/Comparator;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3

    .line 0
    check-cast p1, Ljava/util/Locale;

    check-cast p2, Ljava/util/Locale;

    invoke-static {p1, p2}, Lcom/folha/reader/ReaderActivity;->lambda$engineLocales$88(Ljava/util/Locale;Ljava/util/Locale;)I

    move-result p1

    return p1
.end method
