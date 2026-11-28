package com.jo0sef.netscope;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.SharedPreferences;
import android.net.Uri;

/* One-time notice: the old package (com.jo0sef.netscope) is still installed next to this one. */
public class OldNotice {
    static final String OLD = "com.jo0sef.netscope";

    public static void check(final Activity act) {
        try {
            SharedPreferences sp = act.getSharedPreferences("p", 0);
            if (act.isFinishing() || sp.getBoolean("old_notice_done", false)) return;
            boolean there;
            try {
                act.getPackageManager().getPackageInfo(OLD, 0);
                there = true;
            } catch (Exception e) {
                there = false;
            }
            if (!there) return;
            sp.edit().putBoolean("old_notice_done", true).apply();
            boolean ar = I18n.ar;
            AlertDialog.Builder b = new AlertDialog.Builder(act)
                .setTitle(ar ? "\u0627\u0645\u0633\u062d \u0627\u0644\u0646\u0633\u062e\u0629 \u0627\u0644\u0642\u062f\u064a\u0645\u0629" : "Uninstall the old app")
                .setMessage(ar
                    ? "\u062f\u064a \u0627\u0644\u0646\u0633\u062e\u0629 \u0627\u0644\u062c\u062f\u064a\u062f\u0629 \u0645\u0646 NetScope \u0648\u0628\u062a\u062a\u062d\u062f\u0651\u062b \u0644\u0648\u062d\u062f\u0647\u0627 \u0645\u0646 \u0647\u0646\u0627 \u0648\u0631\u0627\u064a\u062d. \u0627\u0644\u0646\u0633\u062e\u0629 \u0627\u0644\u0642\u062f\u064a\u0645\u0629 \u0644\u0633\u0647 \u0645\u062a\u0633\u0637\u0651\u0628\u0629 \u0639\u0644\u0649 \u0645\u0648\u0628\u0627\u064a\u0644\u0643 \u0648\u0645\u0634 \u0647\u062a\u062a\u062d\u062f\u0651\u062b \u062a\u0627\u0646\u064a\u060c \u0641\u0627\u0645\u0633\u062d\u0647\u0627 \u0639\u0634\u0627\u0646 \u0645\u0627 \u064a\u0628\u0642\u0627\u0634 \u0639\u0646\u062f\u0643 \u0627\u062a\u0646\u064a\u0646."
                    : "This is the new NetScope. It updates itself from here on. The old NetScope is still installed on your phone and will not get updates, so uninstall it to avoid having two copies.");
            b.setPositiveButton(ar ? "\u0627\u0645\u0633\u062d \u0627\u0644\u0642\u062f\u064a\u0645\u0629" : "Uninstall old", new DialogInterface.OnClickListener() {
                @Override
                public void onClick(DialogInterface d, int i) {
                    try {
                        act.startActivity(new Intent(Intent.ACTION_DELETE, Uri.parse("package:" + OLD)));
                    } catch (Exception e) {
                    }
                }
            });
            b.setNegativeButton(ar ? "\u0628\u0639\u062f\u064a\u0646" : "Later", null);
            b.create().show();
        } catch (Throwable t) {
        }
    }
}
