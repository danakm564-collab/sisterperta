package androidx.core.content;

import android.content.Context;
import android.net.Uri;
import java.io.File;

/**
 * Compile-only stub matching androidx.core.content.FileProvider already bundled in classes.dex.
 * Excluded from d8/baksmali output so runtime binds directly to the existing APK class.
 */
public class FileProvider {
    public static Uri getUriForFile(Context context, String authority, File file) {
        throw new UnsupportedOperationException("Stub!");
    }
}
