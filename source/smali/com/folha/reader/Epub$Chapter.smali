.class public Lcom/folha/reader/Epub$Chapter;
.super Ljava/lang/Object;
.source "Epub.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/folha/reader/Epub;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Chapter"
.end annotation


# instance fields
.field public href:Ljava/lang/String;

.field public title:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    iput-object p1, p0, Lcom/folha/reader/Epub$Chapter;->title:Ljava/lang/String;

    .line 32
    iput-object p2, p0, Lcom/folha/reader/Epub$Chapter;->href:Ljava/lang/String;

    .line 33
    return-void
.end method
