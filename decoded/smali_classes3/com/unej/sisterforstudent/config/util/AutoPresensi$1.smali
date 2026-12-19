.class Lcom/unej/sisterforstudent/config/util/AutoPresensi$1;
.super Ljava/lang/Object;
.source "AutoPresensi.java"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/unej/sisterforstudent/config/util/AutoPresensi;->init(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$act:Landroid/app/Activity;

.field final synthetic val$app:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;Landroid/app/Activity;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 178
    iput-object p1, p0, Lcom/unej/sisterforstudent/config/util/AutoPresensi$1;->val$app:Landroid/content/Context;

    iput-object p2, p0, Lcom/unej/sisterforstudent/config/util/AutoPresensi$1;->val$act:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 1

    .line 180
    iget-object p1, p0, Lcom/unej/sisterforstudent/config/util/AutoPresensi$1;->val$app:Landroid/content/Context;

    invoke-static {p1, p2}, Lcom/unej/sisterforstudent/config/util/AutoPresensi;->setEnabled(Landroid/content/Context;Z)V

    .line 181
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "toggle auto presensi = "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "AutoPresensi"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 182
    iget-object p1, p0, Lcom/unej/sisterforstudent/config/util/AutoPresensi$1;->val$app:Landroid/content/Context;

    invoke-static {p1}, Lcom/unej/sisterforstudent/config/util/AutoPresensi;->scheduleNext(Landroid/content/Context;)V

    .line 183
    if-eqz p2, :cond_0

    .line 184
    iget-object p1, p0, Lcom/unej/sisterforstudent/config/util/AutoPresensi$1;->val$act:Landroid/app/Activity;

    invoke-static {p1}, Lcom/unej/sisterforstudent/config/util/AutoPresensi;->access$000(Landroid/app/Activity;)V

    .line 185
    iget-object p1, p0, Lcom/unej/sisterforstudent/config/util/AutoPresensi$1;->val$app:Landroid/content/Context;

    invoke-static {p1}, Lcom/unej/sisterforstudent/config/util/AutoPresensi;->access$100(Landroid/content/Context;)V

    .line 186
    iget-object p1, p0, Lcom/unej/sisterforstudent/config/util/AutoPresensi$1;->val$app:Landroid/content/Context;

    invoke-static {p1}, Lcom/unej/sisterforstudent/config/util/AutoPresensi;->runCheckAsync(Landroid/content/Context;)V

    .line 188
    :cond_0
    return-void
.end method
