.class Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$3$5;
.super Ljava/lang/Object;
.source "OtaUpdateManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$3;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$3;


# direct methods
.method constructor <init>(Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$3;)V
    .locals 0

    .line 405
    iput-object p1, p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$3$5;->this$0:Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$3;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 408
    iget-object v0, p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$3$5;->this$0:Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$3;

    iget-object v0, v0, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$3;->val$dialog:Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;

    const-string v1, "File APK tidak valid atau tidak cocok dengan aplikasi ini."

    invoke-virtual {v0, v1}, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->setErrorState(Ljava/lang/String;)V

    return-void
.end method
