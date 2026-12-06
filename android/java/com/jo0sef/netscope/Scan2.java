package com.jo0sef.netscope;

import android.content.Context;
import android.content.SharedPreferences;
import android.net.ConnectivityManager;
import android.net.LinkProperties;
import android.net.Network;
import android.net.RouteInfo;
import android.net.wifi.WifiManager;

import java.net.DatagramPacket;
import java.net.DatagramSocket;
import java.net.Inet4Address;
import java.net.InetAddress;
import java.net.InetSocketAddress;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.atomic.AtomicInteger;

/**
 * Device discovery that does not depend on a device answering a probe.
 *
 * The old scan only counted hosts that replied to ICMP or to one of four TCP ports, which
 * misses a phone or a PC whose firewall silently drops both. This one also reads the ARP
 * cache (the kernel knows a host is there as soon as it answers ARP, whatever it does with
 * the packet), listens to broadcast responders (NetBIOS, SSDP, mDNS), always adds the
 * gateway, and only then falls back to the ICMP/TCP sweep, which is bounded to 254 hosts
 * around our own address plus the gateway's /24 even when the mask is a /16.
 */
public class Scan2 {

    static final int[] QUICK_PORTS = {445, 139, 135, 3389, 5357, 80, 443, 62078};
    static final int[] FULL_PORTS = {445, 139, 135, 3389, 5357, 80, 443, 62078, 22, 53, 7000, 8008, 8009, 8080, 9100, 631, 554, 548, 5000};

    public static void scan(final Context context, final Net.Bonjour bonjour, final Net.Listener listener) {
        Thread t = new Thread(new Runnable() {
            public void run() {
                try {
                    scanAll(context, bonjour, listener);
                } catch (Throwable th) {
                    // never report an empty network because of an internal error
                    listener.done(lastFound());
                }
            }
        }, "netscope-scan");
        t.start();
    }

    static long maskOf(int prefix) {
        if (prefix <= 0) return 0;
        if (prefix >= 32) return 0xFFFFFFFFL;
        return (0xFFFFFFFFL << (32 - prefix)) & 0xFFFFFFFFL;
    }

    static long ipLong(InetAddress a) {
        byte[] b = a.getAddress();
        if (b == null || b.length != 4) return 0;
        return ((b[0] & 255L) << 24) | ((b[1] & 255L) << 16) | ((b[2] & 255L) << 8) | (b[3] & 255L);
    }

    static volatile ConcurrentHashMap<Long, Net.Dev> current;
    static volatile long scanSelf;
    static volatile long scanMask = 0xFFFFFF00L;

    static List<Net.Dev> lastFound() {
        ConcurrentHashMap<Long, Net.Dev> f = current;
        if (f == null) return new ArrayList<Net.Dev>();
        return new ArrayList<Net.Dev>(f.values());
    }

    /**
     * True only for an address that can be a real device. The network address, the subnet
     * broadcast address, 255.255.255.255, multicast, loopback, link-local and reserved
     * ranges are never devices, even when the ARP table or a probe answers for them.
     */
    static boolean isHost(long ip, long self, long mask) {
        if (ip <= 0 || ip == self) return false;
        if (ip == 0xFFFFFFFFL) return false;
        long hostBits = (~mask) & 0xFFFFFFFFL;
        long host = ip & hostBits;
        if (host == 0 || host == hostBits) return false;
        if ((ip & 0xF0000000L) == 0xE0000000L) return false;
        if ((ip & 0xFF000000L) == 0x7F000000L) return false;
        if ((ip & 0xFFFF0000L) == 0xA9FE0000L) return false;
        if ((ip & 0xF0000000L) == 0xF0000000L) return false;
        if ((ip & 0xFF000000L) == 0) return false;
        return true;
    }

    static boolean badMac(String mac) {
        if (mac == null || mac.length() < 11) return false;
        String m = mac.toUpperCase(java.util.Locale.US);
        return m.equals("FF:FF:FF:FF:FF:FF") || m.startsWith("01:00:5E") || m.startsWith("33:33");
    }

    static Net.Dev add(ConcurrentHashMap<Long, Net.Dev> found, Net.Listener listener, long ip) {
        if (!isHost(ip, scanSelf, scanMask)) return null;
        Net.Dev d = new Net.Dev();
        d.ip = ip;
        Net.Dev old = found.putIfAbsent(ip, d);
        if (old != null) return null;
        listener.device(d);
        return d;
    }

    /** Read the neighbour table mid-sweep: under hundreds of resolutions the kernel recycles entries. */
    static void arpSweep(ConcurrentHashMap<Long, Net.Dev> found, Net.Listener listener, long netStart, long mask) {
        try {
            for (Map.Entry<Long, String> e : Net.readArp().entrySet()) {
                long ip = e.getKey().longValue();
                if ((ip & mask) != netStart) continue;
                if (badMac(e.getValue())) continue;
                Net.Dev d = add(found, listener, ip);
                if (d != null) d.mac = Ui2.macOrNull(e.getValue());
            }
        } catch (Throwable t) {
        }
    }

    /**
     * Neighbour state per address, from the kernel: REACHABLE means the host answered ARP just now,
     * FAILED / INCOMPLETE means it did not. This is what tells a departed host from a silent one.
     */
    static Map<Long, String> neighStates() {
        Map<Long, String> out = new java.util.HashMap<Long, String>();
        String[][] cmds = { { "ip", "-4", "neigh", "show" }, { "/system/bin/ip", "neigh" } };
        for (String[] c : cmds) {
            try {
                Process p = new ProcessBuilder(c).redirectErrorStream(true).start();
                java.io.BufferedReader r = new java.io.BufferedReader(new java.io.InputStreamReader(p.getInputStream()));
                String line;
                while ((line = r.readLine()) != null) {
                    String[] t = line.trim().split("\\s+");
                    if (t.length < 3) continue;
                    if (t[0].indexOf('.') <= 0) continue;
                    long ip = Net.ipLong(t[0]);
                    if (ip == 0) continue;
                    String state = "";
                    for (String tok : t) {
                        String u = tok.toUpperCase(java.util.Locale.US);
                        if (u.equals("REACHABLE") || u.equals("STALE") || u.equals("DELAY") || u.equals("PROBE")
                                || u.equals("FAILED") || u.equals("INCOMPLETE") || u.equals("PERMANENT") || u.equals("NOARP")) {
                            state = u;
                            break;
                        }
                    }
                    if (state.length() > 0) out.put(Long.valueOf(ip), state);
                }
                r.close();
                p.waitFor();
                if (!out.isEmpty()) return out;
            } catch (Throwable t) {
            }
        }
        return out;
    }

    static void scanAll(Context context, Net.Bonjour bonjour, Net.Listener listener) {
        long[] ln = Net.localNet();
        if (ln == null) {
            listener.done(new ArrayList<Net.Dev>());
            return;
        }
        long self = ln[0];
        int prefix = (int) ln[1];
        long mask = maskOf(prefix);
        long netStart = self & mask;

        ConcurrentHashMap<Long, Net.Dev> found = new ConcurrentHashMap<Long, Net.Dev>();
        current = found;
        scanSelf = self;
        scanMask = mask;
        AtomicInteger counter = new AtomicInteger();
        final Set<Long> answered = Collections.synchronizedSet(new HashSet<Long>());

        Net.Dev me = new Net.Dev();
        me.ip = self;
        me.me = true;
        me.ping = 0.0d;
        found.put(self, me);
        listener.device(me);

        // 1. ARP cache: hosts this phone already resolved, firewalled or not
        try {
            for (Map.Entry<Long, String> e : Net.readArp().entrySet()) {
                long ip = e.getKey().longValue();
                if ((ip & mask) == netStart && !badMac(e.getValue())) {
                    Net.Dev d = add(found, listener, ip);
                    if (d != null) d.mac = Ui2.macOrNull(e.getValue());
                }
            }
        } catch (Throwable t) {
        }

        // 2. the gateway is always on the network, even when it ignores everything
        long gw = gateway(context);
        if (gw != 0) add(found, listener, gw);
        listener.progress(0.10f);

        // 3. one packet each to the whole subnet; whoever answers is a live device
        Set<Long> hits = discover(context, self, mask);
        for (Long ip : hits) {
            if ((ip.longValue() & mask) == netStart) add(found, listener, ip.longValue());
            answered.add(ip);
        }
        listener.progress(0.22f);

        // 4. bounded sweep targets: our own /24 (or the real subnet when it is narrower) + gateway /24
        final List<Long> targets = targets(self, prefix, gw);
        final ConcurrentHashMap<Long, Net.Dev> f = found;

        ExecutorService pool = Executors.newFixedThreadPool(96);
        final AtomicInteger swept = new AtomicInteger();
        for (final Long t : targets) {
            pool.submit(new Runnable() {
                public void run() {
                    long ip = t.longValue();
                    if (f.containsKey(Long.valueOf(ip))) return;
                    boolean alive = false;
                    List<Integer> open = new ArrayList<Integer>();
                    for (int p : QUICK_PORTS) {
                        int r = Net.tcp(ip, p, 180);
                        if (r == 1) {
                            open.add(Integer.valueOf(p));
                            alive = true;
                        } else if (r == 0) {
                            alive = true; // connection refused: the host is there
                        }
                        if (alive) break; // one answer is enough; skip the rest of the port list
                    }
                    if (!alive) {
                        if (Net.ping(Net.ipString(ip), 1) >= 0) alive = true;
                    }
                    if (alive) {
                        Net.Dev d = add(f, listener, ip);
                        if (d != null && open.size() > 0) d.ports = open;
                        answered.add(Long.valueOf(ip));
                    }
                    // the kernel drops old neighbours under this many resolutions; read it as we go
                    if (swept.incrementAndGet() % 100 == 0) arpSweep(f, listener, netStart, mask);
                }
            });
        }
        pool.shutdown();
        try {
            pool.awaitTermination(20, TimeUnit.SECONDS);
        } catch (Throwable t) {
        }
        listener.progress(0.55f);

        // 5. second ARP read: every live host we probed has now answered ARP
        try {
            for (Map.Entry<Long, String> e : Net.readArp().entrySet()) {
                long ip = e.getKey().longValue();
                if ((ip & mask) == netStart && !badMac(e.getValue())) {
                    Net.Dev d = add(found, listener, ip);
                    if (d != null) d.mac = Ui2.macOrNull(e.getValue());
                }
            }
        } catch (Throwable t) {
        }

        // 6. deeper TCP pass for whatever still has not answered anything
        List<Long> left = new ArrayList<Long>();
        for (Long t : targets) {
            if (!found.containsKey(t)) left.add(t);
        }
        ExecutorService pool2 = Executors.newFixedThreadPool(96);
        for (final Long t : left) {
            pool2.submit(new Runnable() {
                public void run() {
                    long ip = t.longValue();
                    if (f.containsKey(Long.valueOf(ip))) return;
                    List<Integer> open = new ArrayList<Integer>();
                    for (int p : FULL_PORTS) {
                        int r = Net.tcp(ip, p, 200);
                        if (r == 1) open.add(Integer.valueOf(p));
                        if (r == 0 || r == 1) {
                            Net.Dev d = add(f, listener, ip);
                            if (d != null) d.ports = open;
                            answered.add(Long.valueOf(ip));
                            return;
                        }
                    }
                }
            });
        }
        pool2.shutdown();
        try {
            pool2.awaitTermination(12, TimeUnit.SECONDS);
        } catch (Throwable t) {
        }
        listener.progress(0.85f);

        // 7. names, vendor and latency for what we found
        List<Net.Dev> list = new ArrayList<Net.Dev>(found.values());
        if (bonjour != null) {
            for (Net.Dev d : list) {
                try {
                    String bn = bonjour.names.get(Long.valueOf(d.ip));
                    if (bn != null && bn.length() > 0) d.bonjour = bn;
                    Set<String> types = bonjour.types.get(Long.valueOf(d.ip));
                    if (types != null) d.services.addAll(types);
                    if (d.mac == null) {
                        String bm = bonjour.macs.get(Long.valueOf(d.ip));
                        if (bm != null) d.mac = bm;
                    }
                } catch (Throwable t) {
                }
            }
        }
        ExecutorService pool3 = Executors.newFixedThreadPool(16);
        for (final Net.Dev d : list) {
            if (d.me) continue;
            pool3.submit(new Runnable() {
                public void run() {
                    try {
                        if (d.host == null) d.host = Net.reverseDns(d.ip);
                        if (d.host == null) d.host = Net.mdnsName(d.ip);
                        String[] nb = Net.nbnsInfo(d.ip);
                        if (d.host == null && nb != null) d.host = nb[0];
                        if (d.mac == null && nb != null && nb.length > 1) d.mac = nb[1];
                        if (d.mac != null) d.vendor = Net.vendor(Net.appCtx, d.mac);
                        double best = -1.0d;
                        for (int i = 0; i < 2; i++) {
                            double p = Net.ping(Net.ipString(d.ip), 1);
                            if (p >= 0 && (best < 0 || p < best)) best = p;
                        }
                        if (best >= 0) {
                            d.ping = best;
                            answered.add(Long.valueOf(d.ip));
                        }
                    } catch (Throwable t) {
                    }
                }
            });
        }
        pool3.shutdown();
        try {
            pool3.awaitTermination(8, TimeUnit.SECONDS);
        } catch (Throwable t) {
        }

        // A host that proved nothing this round has left - unless it still answers ARP. Force one packet
        // at every silent address, wait for the kernel's neighbour probes to settle, then read the state:
        // REACHABLE means it is there (a Windows PC on a Public profile answers ARP and nothing else),
        // FAILED or INCOMPLETE means it has gone.
        Map<Long, String> states = null;
        try {
            List<Net.Dev> silent = new ArrayList<Net.Dev>();
            for (Net.Dev d : list) {
                if (!d.me && !answered.contains(Long.valueOf(d.ip))) silent.add(d);
            }
            if (!silent.isEmpty()) {
                DatagramSocket kick = new DatagramSocket();
                for (Net.Dev d : silent) {
                    try {
                        kick.send(new DatagramPacket(new byte[1], 1, InetAddress.getByName(d.ipStr()), 9));
                    } catch (Throwable t) {
                    }
                }
                kick.close();
                Thread.sleep(5000);
                Map<Long, String> st = neighStates();
                if (!st.isEmpty()) states = st;
            }
        } catch (Throwable t) {
        }

        try {
            SharedPreferences prefs = context.getSharedPreferences("netscope2", 0);
            Map<String, ?> everMap = prefs.getAll();
            long now = System.currentTimeMillis();
            SharedPreferences.Editor ed = prefs.edit();
            List<Net.Dev> kept = new ArrayList<Net.Dev>();
            for (Net.Dev d : list) {
                if (d.me) {
                    kept.add(d);
                    continue;
                }
                boolean up = answered.contains(Long.valueOf(d.ip));
                Object last = everMap.get("up_" + d.ipStr());
                long lastTs = last instanceof Long ? ((Long) last).longValue() : 0L;
                if (up) {
                    ed.putLong("up_" + d.ipStr(), now);
                    kept.add(d);
                } else if (states != null) {
                    String st = states.get(Long.valueOf(d.ip));
                    boolean alive = st != null && !st.equals("FAILED") && !st.equals("INCOMPLETE");
                    if (alive) kept.add(d);
                } else if (lastTs == 0L || now - lastTs > 30L * 86400000L) {
                    // no neighbour table to ask: fall back to "has it ever answered a probe"
                    kept.add(d);
                }
            }
            for (String k : everMap.keySet()) {
                if (!k.startsWith("up_")) continue;
                Object v = everMap.get(k);
                if (v instanceof Long && now - ((Long) v).longValue() > 90L * 86400000L) ed.remove(k);
            }
            ed.apply();
            list = kept;
        } catch (Throwable t) {
        }

        Collections.sort(list, new Comparator<Net.Dev>() {
            public int compare(Net.Dev a, Net.Dev b) {
                return a.ip < b.ip ? -1 : (a.ip == b.ip ? 0 : 1);
            }
        });
        listener.progress(1.0f);
        listener.done(list);
    }

    static long gateway(Context context) {
        try {
            ConnectivityManager cm = (ConnectivityManager) context.getSystemService(Context.CONNECTIVITY_SERVICE);
            if (cm == null) return 0;
            Network n = cm.getActiveNetwork();
            if (n == null) return 0;
            LinkProperties lp = cm.getLinkProperties(n);
            if (lp == null) return 0;
            for (RouteInfo r : lp.getRoutes()) {
                if (r.isDefaultRoute() && r.getGateway() instanceof Inet4Address) return ipLong(r.getGateway());
            }
        } catch (Throwable t) {
        }
        return 0;
    }

    static List<Long> targets(long self, int prefix, long gw) {
        List<Long> out = new ArrayList<Long>();
        long base;
        long count;
        if (prefix >= 24 && prefix <= 30) {
            long m = maskOf(prefix);
            base = self & m;
            count = (~m) & 0xFFFFFFFFL;
        } else {
            base = self & 0xFFFFFF00L;
            count = 255;
        }
        for (long i = 1; i < count && out.size() < 512; i++) {
            long ip = base + i;
            if (ip != self) out.add(Long.valueOf(ip));
        }
        if (gw != 0) {
            long gbase = gw & 0xFFFFFF00L;
            if (gbase != base) {
                for (long i = 1; i < 255 && out.size() < 512; i++) out.add(Long.valueOf(gbase + i));
            } else if (!out.contains(Long.valueOf(gw))) {
                out.add(Long.valueOf(gw));
            }
        }
        return out;
    }

    static void send(DatagramSocket s, byte[] data, InetAddress to, int port) {
        try {
            s.send(new DatagramPacket(data, data.length, to, port));
        } catch (Throwable t) {
        }
    }

    static byte[] mdnsQuery(String name) {
        byte[] q = new byte[256];
        int n = 12;
        q[5] = 1;
        for (String part : name.split("\\.")) {
            if (part.length() == 0) continue;
            q[n++] = (byte) part.length();
            for (int i = 0; i < part.length() && n < 240; i++) q[n++] = (byte) part.charAt(i);
        }
        q[n++] = 0;
        q[n++] = 0;
        q[n++] = 12;
        q[n++] = 0;
        q[n++] = 1;
        byte[] out = new byte[n];
        System.arraycopy(q, 0, out, 0, n);
        return out;
    }


    static final String WSD_PROBE =
        "<?xml version=\"1.0\" encoding=\"UTF-8\"?>"
        + "<soap:Envelope xmlns:soap=\"http://www.w3.org/2003/05/soap-envelope\""
        + " xmlns:wsa=\"http://schemas.xmlsoap.org/ws/2004/08/addressing\""
        + " xmlns:wsd=\"http://schemas.xmlsoap.org/ws/2005/04/discovery\"><soap:Header>"
        + "<wsa:To>urn:schemas-xmlsoap-org:ws:2005:04:discovery</wsa:To>"
        + "<wsa:Action>http://schemas.xmlsoap.org/ws/2005/04/discovery/Probe</wsa:Action>"
        + "<wsa:MessageID>urn:uuid:6b3f9d21-0f6c-4b6a-9d3e-6a1f2c8e77b1</wsa:MessageID>"
        + "</soap:Header><soap:Body><wsd:Probe/></soap:Body></soap:Envelope>";

    static int skipName(byte[] b, int pos, int len) {
        while (pos < len) {
            int l = b[pos] & 255;
            if (l == 0) return pos + 1;
            if ((l & 0xC0) == 0xC0) return pos + 2;
            pos += l + 1;
        }
        return len;
    }

    /** IPv4 addresses carried in mDNS A records (a device that only answers over IPv6 still tells us its v4). */
    static void mdnsARecords(Set<Long> out, byte[] b, int len) {
        try {
            if (len < 12) return;
            int qd = ((b[4] & 255) << 8) | (b[5] & 255);
            int an = ((b[6] & 255) << 8) | (b[7] & 255);
            int pos = 12;
            for (int i = 0; i < qd && pos < len; i++) {
                pos = skipName(b, pos, len);
                pos += 4;
            }
            for (int i = 0; i < an && pos + 10 <= len; i++) {
                pos = skipName(b, pos, len);
                if (pos + 10 > len) return;
                int type = ((b[pos] & 255) << 8) | (b[pos + 1] & 255);
                int rdlen = ((b[pos + 8] & 255) << 8) | (b[pos + 9] & 255);
                pos += 10;
                if (pos + rdlen > len) return;
                if (type == 1 && rdlen == 4) {
                    long ip = ((b[pos] & 255L) << 24) | ((b[pos + 1] & 255L) << 16) | ((b[pos + 2] & 255L) << 8) | (b[pos + 3] & 255L);
                    if (ip != 0) out.add(Long.valueOf(ip));
                }
                pos += rdlen;
            }
        } catch (Throwable t) {
        }
    }

    /** IPv4 addresses written as text in a reply (WS-Discovery XAddrs, SSDP LOCATION). */
    static void textIpv4(Set<Long> out, byte[] b, int len) {
        try {
            String s = new String(b, 0, len, "ISO-8859-1");
            java.util.regex.Matcher m = java.util.regex.Pattern
                    .compile("(\\d{1,3})\\.(\\d{1,3})\\.(\\d{1,3})\\.(\\d{1,3})").matcher(s);
            while (m.find()) {
                long ip = 0;
                boolean ok = true;
                for (int g = 1; g <= 4; g++) {
                    int v = Integer.parseInt(m.group(g));
                    if (v > 255) { ok = false; break; }
                    ip = (ip << 8) | v;
                }
                if (ok && ip != 0) out.add(Long.valueOf(ip));
            }
        } catch (Throwable t) {
        }
    }

    static int wifiIfIndex() {
        try {
            java.util.Enumeration<java.net.NetworkInterface> en = java.net.NetworkInterface.getNetworkInterfaces();
            while (en.hasMoreElements()) {
                java.net.NetworkInterface ni = en.nextElement();
                if (!ni.isUp()) continue;
                String n = ni.getName();
                if (n == null) continue;
                if (!(n.startsWith("wlan") || n.startsWith("ap") || n.startsWith("eth") || n.startsWith("en"))) continue;
                for (java.net.InterfaceAddress ia : ni.getInterfaceAddresses()) {
                    if (ia.getAddress() instanceof java.net.Inet6Address) return ni.getIndex();
                }
            }
        } catch (Throwable t) {
        }
        return -1;
    }

    static void send6(DatagramSocket s6, byte[] data, String group, int port, int idx) {
        try {
            java.net.Inet6Address a = java.net.Inet6Address.getByAddress(null, InetAddress.getByName(group).getAddress(), idx);
            s6.send(new DatagramPacket(data, data.length, a, port));
        } catch (Throwable t) {
        }
    }

    static Set<Long> discover(Context context, long self, long mask) {
        Set<Long> out = Collections.synchronizedSet(new HashSet<Long>());
        WifiManager.MulticastLock lock = null;
        DatagramSocket sock = null;
        DatagramSocket sock6 = null;
        try {
            WifiManager wm = (WifiManager) context.getApplicationContext().getSystemService(Context.WIFI_SERVICE);
            if (wm != null) {
                lock = wm.createMulticastLock("netscope-scan2");
                lock.setReferenceCounted(false);
                lock.acquire();
            }
        } catch (Throwable t) {
        }
        try {
            sock = new DatagramSocket();
            sock.setBroadcast(true);
            sock.setSoTimeout(150);

            byte[] nb = new byte[50];
            nb[0] = 0x4E;
            nb[1] = 0x42;
            nb[5] = 1;
            nb[12] = 0x20;
            nb[13] = 'C';
            nb[14] = 'K';
            for (int i = 0; i < 30; i++) nb[15 + i] = 'A';
            nb[47] = 0x21;
            nb[49] = 1;
            send(sock, nb, InetAddress.getByName("255.255.255.255"), 137);
            long bcast = (self | ((~mask) & 0xFFFFFFFFL)) & 0xFFFFFFFFL;
            send(sock, nb, InetAddress.getByName(Net.ipString(bcast)), 137);

            byte[] ssdp = "M-SEARCH * HTTP/1.1\r\nHOST: 239.255.255.250:1900\r\nMAN: \"ssdp:discover\"\r\nMX: 1\r\nST: ssdp:all\r\n\r\n".getBytes("UTF-8");
            send(sock, ssdp, InetAddress.getByName("239.255.255.250"), 1900);
            // WS-Discovery: how Windows finds other PCs, answers even when file sharing is off
            byte[] wsd = WSD_PROBE.getBytes("UTF-8");
            send(sock, wsd, InetAddress.getByName("239.255.255.250"), 3702);

            String[] svcs = {"_services._dns-sd._udp.local", "_device-info._tcp.local", "_airplay._tcp.local",
                    "_googlecast._tcp.local", "_ipp._tcp.local", "_raop._tcp.local",
                    "_smb._tcp.local", "_workstation._tcp.local"};
            InetAddress mdns = InetAddress.getByName("224.0.0.251");
            for (String svc : svcs) send(sock, mdnsQuery(svc), mdns, 5353);

            // same three protocols over IPv6 multicast: reaches hosts that filter IPv4 probes
            int idx = wifiIfIndex();
            if (idx >= 0) {
                DatagramSocket s6 = null;
                try {
                    s6 = new DatagramSocket(null);
                    s6.bind(new InetSocketAddress(InetAddress.getByName("::"), 0));
                    s6.setSoTimeout(120);
                    send6(s6, ssdp, "ff02::c", 1900, idx);
                    send6(s6, wsd, "ff02::c", 3702, idx);
                    for (String svc : svcs) send6(s6, mdnsQuery(svc), "ff02::fb", 5353, idx);
                } catch (Throwable t) {
                    if (s6 != null) { try { s6.close(); } catch (Throwable t2) { } }
                    s6 = null;
                }
                if (s6 != null) sock6 = s6;
            }

            long end = System.currentTimeMillis() + 1500;
            byte[] buf = new byte[2048];
            while (System.currentTimeMillis() < end) {
                DatagramPacket p = new DatagramPacket(buf, buf.length);
                try {
                    sock.receive(p);
                } catch (java.net.SocketTimeoutException te) {
                    if (sock6 != null) {
                        try {
                            DatagramPacket q = new DatagramPacket(buf, buf.length);
                            sock6.receive(q);
                            mdnsARecords(out, q.getData(), q.getLength());
                            textIpv4(out, q.getData(), q.getLength());
                        } catch (Throwable t2) {
                        }
                    }
                    continue;
                }
                InetAddress a = p.getAddress();
                if (a instanceof Inet4Address) {
                    long ip = ipLong(a);
                    if (ip != 0) out.add(Long.valueOf(ip));
                }
                mdnsARecords(out, p.getData(), p.getLength());
                textIpv4(out, p.getData(), p.getLength());
            }
        } catch (Throwable t) {
        } finally {
            if (sock != null) {
                try {
                    sock.close();
                } catch (Throwable t) {
                }
            }
            if (sock6 != null) {
                try {
                    sock6.close();
                } catch (Throwable t) {
                }
            }
            if (lock != null) {
                try {
                    lock.release();
                } catch (Throwable t) {
                }
            }
        }
        return out;
    }
}
