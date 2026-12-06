package com.jo0sef.netscope;

import android.app.Activity;
import android.content.Context;
import android.content.pm.PackageManager;
import android.net.wifi.WifiInfo;
import android.net.wifi.WifiManager;
import android.os.Build;
import android.widget.TextView;

import java.net.DatagramPacket;
import java.net.DatagramSocket;
import java.net.Inet4Address;
import java.net.InetAddress;
import java.util.Map;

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

    /**
     * Extra verdict in front of the Ping tool: is the address in the ARP table, and does it
     * answer WS-Discovery. A typed IP then tells us whether the host is on this segment at all.
     */
    public static void preCheck(Context ctx, int tool, String host, final TextView out) {
        if (tool != 0 || out == null || host == null) return;
        final String h = host.trim();
        if (h.length() == 0) return;
        try {
            long ip = 0;
            try {
                InetAddress a = InetAddress.getByName(h);
                if (a instanceof Inet4Address) ip = Net.ipLong(a.getHostAddress());
            } catch (Throwable t) {
            }
            if (ip == 0) return;
            // force one ARP resolution first, or a host nobody has talked to yet reads as absent
            try {
                DatagramSocket d = new DatagramSocket();
                d.send(new DatagramPacket(new byte[1], 1, InetAddress.getByName(Net.ipString(ip)), 9));
                d.close();
                Thread.sleep(350);
            } catch (Throwable t) {
            }
            String mac = null;
            try {
                Map<Long, String> arp = Net.readArp();
                if (arp != null) mac = arp.get(Long.valueOf(ip));
            } catch (Throwable t) {
            }
            final String l1 = (mac != null && mac.length() > 0)
                    ? "ARP: present  " + mac
                    : "ARP: no answer - nothing at this address on this network";
            final String l2 = wsd(ip);
            out.post(new Runnable() {
                public void run() {
                    out.append(l1 + "\n" + l2 + "\n\n");
                }
            });
        } catch (Throwable t) {
        }
    }

    /** One unicast WS-Discovery probe, so a typed address gets a straight answer. */
    static String wsd(long ip) {
        DatagramSocket s = null;
        try {
            s = new DatagramSocket();
            s.setSoTimeout(700);
            byte[] p = Scan2.WSD_PROBE.getBytes("UTF-8");
            InetAddress a = InetAddress.getByName(Net.ipString(ip));
            s.send(new DatagramPacket(p, p.length, a, 3702));
            byte[] buf = new byte[2048];
            long end = System.currentTimeMillis() + 700;
            while (System.currentTimeMillis() < end) {
                DatagramPacket r = new DatagramPacket(buf, buf.length);
                s.receive(r);
                if (!a.equals(r.getAddress())) continue;
                String txt = new String(r.getData(), 0, r.getLength(), "UTF-8");
                String host = between(txt, "<d:XAddrs>", "</d:XAddrs>");
                if (host == null) host = between(txt, "<XAddrs>", "</XAddrs>");
                return host != null ? "WS-Discovery: answered  " + host : "WS-Discovery: answered";
            }
            return "WS-Discovery: no answer";
        } catch (java.net.PortUnreachableException pe) {
            return "WS-Discovery: port closed - the host is alive";
        } catch (Throwable t) {
            return "WS-Discovery: no answer";
        } finally {
            if (s != null) {
                try {
                    s.close();
                } catch (Throwable t) {
                }
            }
        }
    }

    static String between(String s, String a, String b) {
        int i = s.indexOf(a);
        if (i < 0) return null;
        i += a.length();
        int j = s.indexOf(b, i);
        if (j < 0) return null;
        String v = s.substring(i, j).trim();
        return v.length() > 0 ? v : null;
    }

    /** A masked MAC is not a MAC: Android hands apps 02:00:00:00:00:00 for other devices. */
    public static String macOrNull(String mac) {
        if (mac == null) return null;
        String m = mac.trim().toUpperCase(java.util.Locale.US);
        if (m.equals("02:00:00:00:00:00") || m.equals("00:00:00:00:00:00")) return null;
        return mac;
    }

    /** Kind for the list: a host that only answered ARP is there, it just blocks every probe. */
    public static String kindOf(Net.Dev d) {
        try {
            String k = d.kind();
            if (k != null && k.equals("Unknown") && d.ports.isEmpty() && d.ping < 0
                    && (d.host == null || d.host.length() == 0)
                    && (d.bonjour == null || d.bonjour.length() == 0)) {
                return Updater.t("Unknown (blocks probes)", "\u063a\u064a\u0631 \u0645\u0639\u0631\u0648\u0641 (\u064a\u0631\u062f \u0639\u0644\u0649 ARP \u0641\u0642\u0637)");
            }
            return k;
        } catch (Throwable t) {
            return "Unknown";
        }
    }
}
