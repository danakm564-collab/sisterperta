.class Lcom/unej/sisterforstudent/config/util/AutoPresensi$Result;
.super Ljava/lang/Object;
.source "AutoPresensi.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/unej/sisterforstudent/config/util/AutoPresensi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Result"
.end annotation


# instance fields
.field message:Ljava/lang/String;

.field ok:Z


# direct methods
.method constructor <init>(ZLjava/lang/String;)V
    .locals 0

    .line 440
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 441
    iput-boolean p1, p0, Lcom/unej/sisterforstudent/config/util/AutoPresensi$Result;->ok:Z

    .line 442
    iput-object p2, p0, Lcom/unej/sisterforstudent/config/util/AutoPresensi$Result;->message:Ljava/lang/String;

    .line 443
    return-void
.end method
