package com.jo0sef.netscope;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.SharedPreferences;
import android.net.Uri;
import android.os.Handler;
import android.os.Looper;
import android.widget.Toast;
import java.io.File;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.Locale;
/* loaded from: classes.dex */
final class Updater {
    static final String API = "https://api.github.com/repos/Jo0sef/NetScope/releases?per_page=30";
    static boolean busy;
    static final Handler main = new Handler(Looper.getMainLooper());

    /* JADX INFO: Access modifiers changed from: package-private */
    /* loaded from: classes.dex */
    public interface CB {
        void on(String str, String str2, String str3);
    }

    Updater() {
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static String t(String str, String str2) {
        return I18n.ar ? str2 : str;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static String myVersion(Activity activity) {
        try {
            return activity.getPackageManager().getPackageInfo(activity.getPackageName(), 0).versionName;
        } catch (Exception unused) {
            return "0";
        }
    }

    static int[] parts(String str) {
        String[] split = str.replaceAll("[^0-9.]", "").split("\\.");
        int[] iArr = new int[3];
        for (int i = 0; i < 3 && i < split.length; i++) {
            try {
                iArr[i] = Integer.parseInt(split[i]);
            } catch (Exception unused) {
            }
        }
        return iArr;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static boolean newer(String str, String str2) {
        int[] parts = parts(str);
        int[] parts2 = parts(str2);
        for (int i = 0; i < 3; i++) {
            int i2 = parts[i];
            int i3 = parts2[i];
            if (i2 != i3) {
                return i2 > i3;
            }
        }
        return false;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static String lastResult(SharedPreferences sharedPreferences) {
        long j = sharedPreferences.getLong("upd_time", 0L);
        if (j == 0) {
            return t("not checked yet", "لسه مفحصش");
        }
        return sharedPreferences.getString("upd_result", "") + "  ·  " + new SimpleDateFormat("MMM d, HH:mm", Locale.US).format(new Date(j));
    }

    static void check(Activity activity, final SharedPreferences sharedPreferences, final CB cb) {
        final String myVersion = myVersion(activity);
        new Thread(new Runnable() { // from class: com.jo0sef.netscope.Updater$$ExternalSyntheticLambda1
            @Override // java.lang.Runnable
            public final void run() {
                Updater.lambda$check$1(myVersion, sharedPreferences, cb);
            }
        }).start();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* JADX WARN: Removed duplicated region for block: B:51:0x0131  */
    /* JADX WARN: Removed duplicated region for block: B:52:0x0134  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static /* synthetic */ void lambda$check$1(java.lang.String r13, android.content.SharedPreferences r14, final com.jo0sef.netscope.Updater.CB r15) {
        /*
            Method dump skipped, instructions count: 329
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.jo0sef.netscope.Updater.lambda$check$1(java.lang.String, android.content.SharedPreferences, com.jo0sef.netscope.Updater$CB):void");
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static void auto(final Activity activity, SharedPreferences sharedPreferences) {
        if (!sharedPreferences.getBoolean("autoupdate", true) || busy) {
            return;
        }
        long currentTimeMillis = System.currentTimeMillis();
        if (currentTimeMillis - sharedPreferences.getLong("upd_last", 0L) < 43200000) {
            return;
        }
        sharedPreferences.edit().putLong("upd_last", currentTimeMillis).apply();
        check(activity, sharedPreferences, new CB() { // from class: com.jo0sef.netscope.Updater$$ExternalSyntheticLambda0
            @Override // com.jo0sef.netscope.Updater.CB
            public final void on(String str, String str2, String str3) {
                Updater.lambda$auto$2(activity, str, str2, str3);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static /* synthetic */ void lambda$auto$2(Activity activity, String str, String str2, String str3) {
        if (str == null || activity.isFinishing()) {
            return;
        }
        prompt(activity, str, str2);
    }

    static void prompt(final Activity activity, String str, final String str2) {
        new AlertDialog.Builder(activity).setTitle(t("Update available", "في تحديث جديد")).setMessage(t("NetScope " + str + " is available. Download it and open the installer now?", "NetScope " + str + " متاح. تحمّله وتفتح المثبّت دلوقتي؟")).setPositiveButton(t("Update", "حدّث"), new DialogInterface.OnClickListener() { // from class: com.jo0sef.netscope.Updater$$ExternalSyntheticLambda5
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                Updater.download(activity, str2);
            }
        }).setNegativeButton(t("Later", "بعدين"), (DialogInterface.OnClickListener) null).show();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static void download(final Activity activity, final String str) {
        if (!activity.getPackageManager().canRequestPackageInstalls()) {
            Toast.makeText(activity, t("Allow installing from NetScope, then tap Update again.", "اسمح بالتثبيت من NetScope وبعدين اضغط حدّث تاني."), 1).show();
            try {
                activity.startActivity(new Intent("android.settings.MANAGE_UNKNOWN_APP_SOURCES", Uri.parse("package:" + activity.getPackageName())));
                return;
            } catch (Exception unused) {
                return;
            }
        }
        busy = true;
        final AlertDialog show = new AlertDialog.Builder(activity).setMessage(t("Downloading the update...", "بنزّل التحديث...")).setCancelable(false).show();
        new Thread(new Runnable() { // from class: com.jo0sef.netscope.Updater$$ExternalSyntheticLambda3
            @Override // java.lang.Runnable
            public final void run() {
                Updater.lambda$download$5(activity, str, show);
            }
        }).start();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static /* synthetic */ void lambda$download$5(final Activity activity, String str, final AlertDialog alertDialog) {
        final String valueOf;
        HttpURLConnection httpURLConnection;
        File file = new File(activity.getCacheDir(), "NetScope-update.apk");
        try {
            httpURLConnection = (HttpURLConnection) new URL(str).openConnection();
            httpURLConnection.setConnectTimeout(15000);
            httpURLConnection.setReadTimeout(30000);
            httpURLConnection.setInstanceFollowRedirects(true);
            httpURLConnection.setRequestProperty("User-Agent", "NetScopeAndroid");
        } catch (Exception e) {
            valueOf = String.valueOf(e.getMessage());
            file.delete();
        }
        if (httpURLConnection.getResponseCode() != 200) {
            throw new Exception("HTTP " + httpURLConnection.getResponseCode());
        }
        InputStream inputStream = httpURLConnection.getInputStream();
        FileOutputStream fileOutputStream = new FileOutputStream(file);
        byte[] bArr = new byte[65536];
        while (true) {
            int read = inputStream.read(bArr);
            if (read <= 0) {
                break;
            }
            fileOutputStream.write(bArr, 0, read);
        }
        fileOutputStream.close();
        if (inputStream != null) {
            inputStream.close();
        }
        valueOf = null;
        main.post(new Runnable() { // from class: com.jo0sef.netscope.Updater$$ExternalSyntheticLambda2
            @Override // java.lang.Runnable
            public final void run() {
                Updater.lambda$download$4(alertDialog, valueOf, activity);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static /* synthetic */ void lambda$download$4(AlertDialog alertDialog, String str, Activity activity) {
        busy = false;
        try {
            alertDialog.dismiss();
        } catch (Exception unused) {
        }
        if (str != null) {
            Toast.makeText(activity, t("Update download failed: ", "فشل تنزيل التحديث: ") + str, 1).show();
            return;
        }
        try {
            Intent intent = new Intent("android.intent.action.VIEW");
            intent.setDataAndType(FileProv.uri(), "application/vnd.android.package-archive");
            intent.addFlags(268435457);
            activity.startActivity(intent);
        } catch (Exception unused2) {
            Toast.makeText(activity, t("Could not open the installer.", "معرفتش أفتح المثبّت."), 1).show();
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static void manual(final Activity activity, SharedPreferences sharedPreferences, final Runnable runnable) {
        final AlertDialog show = new AlertDialog.Builder(activity).setMessage(t("Checking for updates...", "بدوّر على تحديث...")).setCancelable(false).show();
        check(activity, sharedPreferences, new CB() { // from class: com.jo0sef.netscope.Updater$$ExternalSyntheticLambda6
            @Override // com.jo0sef.netscope.Updater.CB
            public final void on(String str, String str2, String str3) {
                Updater.lambda$manual$6(show, activity, runnable, str, str2, str3);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static /* synthetic */ void lambda$manual$6(AlertDialog alertDialog, Activity activity, Runnable runnable, String str, String str2, String str3) {
        try {
            alertDialog.dismiss();
        } catch (Exception unused) {
        }
        if (activity.isFinishing() || activity.isDestroyed()) {
            return;
        }
        if (runnable != null) {
            runnable.run();
        }
        if (str3 != null) {
            Toast.makeText(activity, t("Could not check: ", "معرفتش أتشيّك: ") + str3, 1).show();
        } else if (str == null) {
            Toast.makeText(activity, t("You have the latest version.", "إنت على آخر نسخة."), 1).show();
        } else {
            prompt(activity, str, str2);
        }
    }
}
