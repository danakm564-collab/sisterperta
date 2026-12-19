.class Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$3$6;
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

.field final synthetic val$readyFile:Ljava/io/File;


# direct methods
.method constructor <init>(Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$3;Ljava/io/File;)V
    .locals 0

    .line 418
    iput-object p1, p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$3$6;->this$0:Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$3;

    iput-object p2, p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$3$6;->val$readyFile:Ljava/io/File;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 421
    iget-object v0, p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$3$6;->this$0:Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$3;

    iget-object v0, v0, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$3;->val$actRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    .line 422
    invoke-static {v0}, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager;->access$500(Landroid/app/Activity;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 423
    iget-object v1, p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$3$6;->this$0:Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$3;

    iget-object v1, v1, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$3;->val$dialog:Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;

    iget-object v2, p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$3$6;->val$readyFile:Ljava/io/File;

    invoke-static {v0, v1, v2}, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager;->access$1100(Landroid/app/Activity;Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;Ljava/io/File;)V

    :cond_0
    return-void
.end method
