.class public final Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$ReleaseInfo;
.super Ljava/lang/Object;
.source "OtaUpdateManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/unej/sisterforstudent/config/util/OtaUpdateManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "ReleaseInfo"
.end annotation


# instance fields
.field public final apkSize:J

.field public final apkUrl:Ljava/lang/String;

.field public final changelog:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public final fallbackApkUrls:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public final forceUpdate:Z

.field public final sha256:Ljava/lang/String;

.field public final versionCode:J

.field public final versionName:Ljava/lang/String;


# direct methods
.method public constructor <init>(JLjava/lang/String;Ljava/lang/String;Ljava/util/List;JLjava/lang/String;ZLjava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;J",
            "Ljava/lang/String;",
            "Z",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 98
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 99
    iput-wide p1, p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$ReleaseInfo;->versionCode:J

    .line 100
    iput-object p3, p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$ReleaseInfo;->versionName:Ljava/lang/String;

    .line 101
    iput-object p4, p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$ReleaseInfo;->apkUrl:Ljava/lang/String;

    .line 102
    iput-object p5, p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$ReleaseInfo;->fallbackApkUrls:Ljava/util/List;

    .line 103
    iput-wide p6, p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$ReleaseInfo;->apkSize:J

    .line 104
    iput-object p8, p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$ReleaseInfo;->sha256:Ljava/lang/String;

    .line 105
    iput-boolean p9, p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$ReleaseInfo;->forceUpdate:Z

    .line 106
    iput-object p10, p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$ReleaseInfo;->changelog:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public formatChangelog()Ljava/lang/String;
    .locals 4

    .line 110
    iget-object v0, p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$ReleaseInfo;->changelog:Ljava/util/List;

    if-eqz v0, :cond_7

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_3

    .line 113
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    .line 114
    :goto_0
    iget-object v2, p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$ReleaseInfo;->changelog:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_5

    .line 115
    iget-object v2, p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$ReleaseInfo;->changelog:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    if-nez v2, :cond_1

    goto :goto_1

    .line 117
    :cond_1
    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    .line 118
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_2

    goto :goto_1

    .line 119
    :cond_2
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    if-lez v3, :cond_3

    const/16 v3, 0xa

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 120
    :cond_3
    const-string v3, "\u2022"

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_4

    const-string v3, "-"

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_4

    .line 121
    const-string v3, "\u2022 "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 123
    :cond_4
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 125
    :cond_5
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-lez v1, :cond_6

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_2

    :cond_6
    const-string v0, "\u2022 Pembaruan versi terbaru tersedia."

    :goto_2
    return-object v0

    .line 111
    :cond_7
    :goto_3
    const-string v0, "\u2022 Peningkatan performa, stabilitas, dan pembaruan tampilan."

    return-object v0
.end method
