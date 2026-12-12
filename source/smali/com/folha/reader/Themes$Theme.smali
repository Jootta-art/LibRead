.class public Lcom/folha/reader/Themes$Theme;
.super Ljava/lang/Object;
.source "Themes.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/folha/reader/Themes;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Theme"
.end annotation


# instance fields
.field public final accent:I

.field public final bg:I

.field public final custom:Z

.field public final dark:Z

.field public final fg:I

.field public final name:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;IIIZ)V
    .registers 13

    .line 21
    const/4 v6, 0x0

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    invoke-direct/range {v0 .. v6}, Lcom/folha/reader/Themes$Theme;-><init>(Ljava/lang/String;IIIZZ)V

    .line 22
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;IIIZZ)V
    .registers 7

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 25
    iput-object p1, p0, Lcom/folha/reader/Themes$Theme;->name:Ljava/lang/String;

    .line 26
    iput p2, p0, Lcom/folha/reader/Themes$Theme;->bg:I

    .line 27
    iput p3, p0, Lcom/folha/reader/Themes$Theme;->fg:I

    .line 28
    iput p4, p0, Lcom/folha/reader/Themes$Theme;->accent:I

    .line 29
    iput-boolean p5, p0, Lcom/folha/reader/Themes$Theme;->dark:Z

    .line 30
    iput-boolean p6, p0, Lcom/folha/reader/Themes$Theme;->custom:Z

    .line 31
    return-void
.end method
