package com.jo0sef.netscope;

import android.app.Activity;
import android.content.Context;
import android.content.pm.PackageManager;
import android.net.wifi.WifiInfo;
import android.net.wifi.WifiManager;
import android.os.Build;
import android.widget.TextView;

/**
 * Header text for the Devices screen: the Wi-Fi network name next to the device count,
 * and the "my IP / prefix" line under it.
 */
public class Ui2 {

    static TextView onlineLabel;
    static boolean askedNearby;

    public static void setOnlineLabel(TextView v) {
        onlineLabel = v;
    }

    public static String onlineLabel(Context c) {
        return onlineLabelText(ssid(c));
    }

    static String onlineLabelText(String name) {
        String base = I18n.t("devices online");
        if (name != null && name.length() > 0) return base + "  ·  " + name;
        return base;
    }

    public static String netLine(Activity a) {
        String name = ssid(a);
        if (onlineLabel != null) onlineLabel.setText(onlineLabelText(name));
        long[] ln = Net.localNet();
        if (ln == null) return I18n.t("Not connected to Wi-Fi");
        String ip = Net.ipString(ln[0]) + "/" + ((int) ln[1]);
        if (name != null && name.length() > 0) return I18n.t("My IP ") + ip;
        return I18n.t("Wi-Fi") + "  ·  " + I18n.t("My IP ") + ip;
    }

    /** Current Wi-Fi network name, or null when the system will not give it to us. */
    public static String ssid(Context c) {
        try {
            if (Build.VERSION.SDK_INT >= 33 && !askedNearby) {
                askedNearby = true;
                if (c instanceof Activity
                        && c.checkSelfPermission("android.permission.NEARBY_WIFI_DEVICES") != PackageManager.PERMISSION_GRANTED) {
                    ((Activity) c).requestPermissions(new String[]{"android.permission.NEARBY_WIFI_DEVICES"}, 20039);
                }
            }
            if (c.checkSelfPermission("android.permission.ACCESS_FINE_LOCATION") != PackageManager.PERMISSION_GRANTED) return null;
            WifiManager wm = (WifiManager) c.getApplicationContext().getSystemService(Context.WIFI_SERVICE);
            if (wm == null) return null;
            WifiInfo wi = wm.getConnectionInfo();
            if (wi == null) return null;
            String s = wi.getSSID();
            if (s == null) return null;
            s = s.trim();
            if (s.length() >= 2 && s.startsWith("\"") && s.endsWith("\"")) s = s.substring(1, s.length() - 1);
            if (s.length() == 0 || s.equals("<unknown ssid>") || s.equals("0x")) return null;
            return s;
        } catch (Throwable t) {
            return null;
        }
    }
}
