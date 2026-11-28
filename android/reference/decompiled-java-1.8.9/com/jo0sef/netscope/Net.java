package com.jo0sef.netscope;

import android.content.Context;
import android.content.SharedPreferences;
import android.net.DhcpInfo;
import android.net.nsd.NsdManager;
import android.net.nsd.NsdServiceInfo;
import android.net.wifi.WifiManager;
import com.jo0sef.netscope.Net;
import java.io.BufferedReader;
import java.io.ByteArrayOutputStream;
import java.io.FileReader;
import java.io.InputStreamReader;
import java.net.ConnectException;
import java.net.DatagramPacket;
import java.net.DatagramSocket;
import java.net.Inet4Address;
import java.net.InetAddress;
import java.net.InetSocketAddress;
import java.net.InterfaceAddress;
import java.net.NetworkInterface;
import java.net.Socket;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collection;
import java.util.Collections;
import java.util.Comparator;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.LinkedList;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.Callable;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.atomic.AtomicInteger;
/* loaded from: classes.dex */
public class Net {
    static Context appCtx;
    static HashMap<String, String> oui;
    static final int[] PROBE_PORTS = {80, 443, 62078, 22, 53, 445, 139, 7000, 8008, 8009, 8080, 9100, 631, 554, 548, 5000};
    static final Map<Integer, String> PORT_NAMES = new LinkedHashMap();

    /* JADX INFO: Access modifiers changed from: package-private */
    /* loaded from: classes.dex */
    public interface Listener {
        void device(Dev dev);

        void done(List<Dev> list);

        void progress(float f);
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* loaded from: classes.dex */
    public static class Dev {
        String bonjour;
        String host;
        long ip;
        boolean isNew;
        String mac;
        boolean me;
        String vendor;
        Set<String> services = Collections.synchronizedSet(new HashSet());
        List<Integer> ports = new ArrayList();
        double ping = -1.0d;

        Dev() {
        }

        /* JADX INFO: Access modifiers changed from: package-private */
        public String ipStr() {
            return Net.ipString(this.ip);
        }

        boolean hasPort(int i) {
            return this.ports.contains(Integer.valueOf(i));
        }

        boolean hasSvc(String str) {
            synchronized (this.services) {
                for (String str2 : this.services) {
                    if (str2.contains(str)) {
                        return true;
                    }
                }
                return false;
            }
        }

        /* JADX INFO: Access modifiers changed from: package-private */
        public boolean randomMac() {
            try {
                String str = this.mac;
                if (str != null) {
                    return (Integer.parseInt(str.substring(0, 2), 16) & 2) != 0;
                }
                return false;
            } catch (Exception unused) {
                return false;
            }
        }

        /* JADX INFO: Access modifiers changed from: package-private */
        /* JADX WARN: Code restructure failed: missing block: B:162:0x023b, code lost:
            if ((r0 & 255) != 254) goto L139;
         */
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct add '--show-bad-code' argument
        */
        public java.lang.String kind() {
            /*
                Method dump skipped, instructions count: 686
                To view this dump add '--comments-level debug' option
            */
            throw new UnsupportedOperationException("Method not decompiled: com.jo0sef.netscope.Net.Dev.kind():java.lang.String");
        }

        /* JADX INFO: Access modifiers changed from: package-private */
        public String icon() {
            String kind = kind();
            return kind.equals("Router") ? "📡" : (kind.contains("iPad") || kind.contains("phone") || kind.contains("iPhone")) ? "📱" : (kind.equals("Mac") || kind.equals("Windows PC")) ? "💻" : (kind.contains("TV") || kind.contains("Cast")) ? "📺" : kind.contains("speaker") ? "🔊" : kind.equals("Printer") ? "🖨" : kind.contains("camera") ? "📷" : (kind.contains("Server") || kind.contains("NAS")) ? "🖥" : kind.contains("Apple") ? "" : "❓";
        }

        /* JADX INFO: Access modifiers changed from: package-private */
        public String title(Context context) {
            SharedPreferences sharedPreferences = context.getSharedPreferences("p", 0);
            String string = sharedPreferences.getString("nick_" + ipStr(), null);
            if (string == null || string.length() <= 0) {
                if (this.me) {
                    return I18n.t("This phone");
                }
                String str = this.bonjour;
                if (str == null || str.length() <= 0) {
                    String str2 = this.host;
                    return (str2 == null || str2.length() <= 0) ? (this.vendor == null || randomMac()) ? I18n.t(kind()) : this.vendor : this.host;
                }
                return this.bonjour;
            }
            return string;
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static String ipString(long j) {
        return ((j >> 24) & 255) + "." + ((j >> 16) & 255) + "." + ((j >> 8) & 255) + "." + (j & 255);
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static long ipLong(String str) {
        try {
            byte[] address = InetAddress.getByName(str).getAddress();
            return ((address[0] & 255) << 24) | ((address[1] & 255) << 16) | ((address[2] & 255) << 8) | (255 & address[3]);
        } catch (Exception unused) {
            return 0L;
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static long[] localNet() {
        long[] netFromConnectivity = netFromConnectivity();
        if (netFromConnectivity == null) {
            netFromConnectivity = netFromWifiManager();
        }
        return netFromConnectivity == null ? netFromInterfaces() : netFromConnectivity;
    }

    /* JADX WARN: Removed duplicated region for block: B:21:0x004c A[Catch: all -> 0x0091, TryCatch #0 {all -> 0x0091, blocks: (B:3:0x0001, B:5:0x0005, B:7:0x0019, B:11:0x0028, B:13:0x002f, B:18:0x003a, B:19:0x0046, B:21:0x004c, B:23:0x005a, B:26:0x0065, B:31:0x0084), top: B:38:0x0001 }] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    static long[] netFromConnectivity() {
        /*
            r0 = 0
            android.content.Context r1 = com.jo0sef.netscope.Net.appCtx     // Catch: java.lang.Throwable -> L91
            if (r1 == 0) goto L91
            android.content.Context r1 = com.jo0sef.netscope.Net.appCtx     // Catch: java.lang.Throwable -> L91
            java.lang.String r2 = "connectivity"
            java.lang.Object r1 = r1.getSystemService(r2)     // Catch: java.lang.Throwable -> L91
            android.net.ConnectivityManager r1 = (android.net.ConnectivityManager) r1     // Catch: java.lang.Throwable -> L91
            android.net.Network[] r2 = r1.getAllNetworks()     // Catch: java.lang.Throwable -> L91
            int r3 = r2.length     // Catch: java.lang.Throwable -> L91
            r4 = 0
            r6 = r0
            r5 = r4
        L17:
            if (r5 >= r3) goto L90
            r7 = r2[r5]     // Catch: java.lang.Throwable -> L91
            android.net.NetworkCapabilities r8 = r1.getNetworkCapabilities(r7)     // Catch: java.lang.Throwable -> L91
            android.net.LinkProperties r7 = r1.getLinkProperties(r7)     // Catch: java.lang.Throwable -> L91
            if (r8 == 0) goto L8d
            if (r7 != 0) goto L28
            goto L8d
        L28:
            r9 = 1
            boolean r10 = r8.hasTransport(r9)     // Catch: java.lang.Throwable -> L91
            if (r10 != 0) goto L39
            r10 = 3
            boolean r10 = r8.hasTransport(r10)     // Catch: java.lang.Throwable -> L91
            if (r10 == 0) goto L37
            goto L39
        L37:
            r10 = r4
            goto L3a
        L39:
            r10 = r9
        L3a:
            boolean r11 = r8.hasTransport(r4)     // Catch: java.lang.Throwable -> L91
            java.util.List r7 = r7.getLinkAddresses()     // Catch: java.lang.Throwable -> L91
            java.util.Iterator r7 = r7.iterator()     // Catch: java.lang.Throwable -> L91
        L46:
            boolean r12 = r7.hasNext()     // Catch: java.lang.Throwable -> L91
            if (r12 == 0) goto L8d
            java.lang.Object r12 = r7.next()     // Catch: java.lang.Throwable -> L91
            android.net.LinkAddress r12 = (android.net.LinkAddress) r12     // Catch: java.lang.Throwable -> L91
            java.net.InetAddress r13 = r12.getAddress()     // Catch: java.lang.Throwable -> L91
            boolean r13 = r13 instanceof java.net.Inet4Address     // Catch: java.lang.Throwable -> L91
            if (r13 == 0) goto L46
            java.net.InetAddress r13 = r12.getAddress()     // Catch: java.lang.Throwable -> L91
            boolean r13 = r13.isSiteLocalAddress()     // Catch: java.lang.Throwable -> L91
            if (r13 != 0) goto L65
            goto L46
        L65:
            r13 = 2
            long[] r13 = new long[r13]     // Catch: java.lang.Throwable -> L91
            java.net.InetAddress r14 = r12.getAddress()     // Catch: java.lang.Throwable -> L91
            java.lang.String r14 = r14.getHostAddress()     // Catch: java.lang.Throwable -> L91
            long r14 = ipLong(r14)     // Catch: java.lang.Throwable -> L91
            r13[r4] = r14     // Catch: java.lang.Throwable -> L91
            int r12 = r12.getPrefixLength()     // Catch: java.lang.Throwable -> L91
            long r14 = (long) r12     // Catch: java.lang.Throwable -> L91
            r13[r9] = r14     // Catch: java.lang.Throwable -> L91
            if (r10 == 0) goto L80
            return r13
        L80:
            if (r11 != 0) goto L46
            if (r6 != 0) goto L46
            r12 = 4
            boolean r12 = r8.hasTransport(r12)     // Catch: java.lang.Throwable -> L91
            if (r12 != 0) goto L46
            r6 = r13
            goto L46
        L8d:
            int r5 = r5 + 1
            goto L17
        L90:
            return r6
        L91:
            return r0
        */
        throw new UnsupportedOperationException("Method not decompiled: com.jo0sef.netscope.Net.netFromConnectivity():long[]");
    }

    static long[] netFromWifiManager() {
        DhcpInfo dhcpInfo;
        try {
            Context context = appCtx;
            if (context != null && (dhcpInfo = ((WifiManager) context.getApplicationContext().getSystemService("wifi")).getDhcpInfo()) != null && dhcpInfo.ipAddress != 0) {
                int i = 24;
                long j = ((dhcpInfo.ipAddress & 255) << 24) | (((dhcpInfo.ipAddress >> 8) & 255) << 16) | (((dhcpInfo.ipAddress >> 16) & 255) << 8) | ((dhcpInfo.ipAddress >> 24) & 255);
                long j2 = (255 & (dhcpInfo.netmask >> 24)) | (((dhcpInfo.netmask >> 16) & 255) << 8) | ((dhcpInfo.netmask & 255) << 24) | (((dhcpInfo.netmask >> 8) & 255) << 16);
                if (j2 != 0) {
                    i = Long.bitCount(j2);
                }
                return new long[]{j, i};
            }
        } catch (Throwable unused) {
        }
        return null;
    }

    static long[] netFromInterfaces() {
        try {
            Iterator it = Collections.list(NetworkInterface.getNetworkInterfaces()).iterator();
            long[] jArr = null;
            while (it.hasNext()) {
                NetworkInterface networkInterface = (NetworkInterface) it.next();
                if (networkInterface.isUp() && !networkInterface.isLoopback()) {
                    String name = networkInterface.getName();
                    for (InterfaceAddress interfaceAddress : networkInterface.getInterfaceAddresses()) {
                        if ((interfaceAddress.getAddress() instanceof Inet4Address) && interfaceAddress.getAddress().isSiteLocalAddress()) {
                            long[] jArr2 = {ipLong(interfaceAddress.getAddress().getHostAddress()), interfaceAddress.getNetworkPrefixLength()};
                            if (!name.startsWith("wlan") && !name.startsWith("ap") && !name.startsWith("eth")) {
                                if (jArr == null && !name.startsWith("rmnet") && !name.startsWith("ccmni")) {
                                    jArr = jArr2;
                                }
                            }
                            return jArr2;
                        }
                    }
                    continue;
                }
            }
            return jArr;
        } catch (Exception unused) {
            return null;
        }
    }

    static synchronized String vendor(Context context, String str) {
        synchronized (Net.class) {
            if (str != null) {
                if (str.length() >= 8) {
                    try {
                        if (oui == null) {
                            oui = new HashMap<>(50000);
                            BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(context.getAssets().open("oui.txt"), "UTF-8"));
                            while (true) {
                                String readLine = bufferedReader.readLine();
                                if (readLine == null) {
                                    break;
                                } else if (readLine.length() > 6) {
                                    oui.put(readLine.substring(0, 6), readLine.substring(6));
                                }
                            }
                            bufferedReader.close();
                        }
                        return oui.get(str.replace(":", "").toUpperCase(Locale.US).substring(0, 6));
                    } catch (Exception unused) {
                        return null;
                    }
                }
            }
            return null;
        }
    }

    static Map<Long, String> readArp() {
        HashMap hashMap = new HashMap();
        try {
            BufferedReader bufferedReader = new BufferedReader(new FileReader("/proc/net/arp"));
            bufferedReader.readLine();
            while (true) {
                String readLine = bufferedReader.readLine();
                if (readLine == null) {
                    break;
                }
                String[] split = readLine.trim().split("\\s+");
                if (split.length >= 4 && !split[3].equals("00:00:00:00:00:00") && !split[2].equals("0x0")) {
                    hashMap.put(Long.valueOf(ipLong(split[0])), split[3].toUpperCase(Locale.US));
                }
            }
            bufferedReader.close();
        } catch (Exception unused) {
        }
        String[][] strArr = {new String[]{"ip", "-4", "neigh", "show"}, new String[]{"/system/bin/ip", "neigh"}};
        for (int i = 0; i < 2; i++) {
            try {
                Process start = new ProcessBuilder(strArr[i]).redirectErrorStream(true).start();
                BufferedReader bufferedReader2 = new BufferedReader(new InputStreamReader(start.getInputStream()));
                while (true) {
                    String readLine2 = bufferedReader2.readLine();
                    if (readLine2 == null) {
                        break;
                    }
                    int indexOf = readLine2.indexOf("lladdr ");
                    if (indexOf >= 0) {
                        String upperCase = readLine2.substring(indexOf + 7).trim().split("\\s+")[0].toUpperCase(Locale.US);
                        String str = readLine2.trim().split("\\s+")[0];
                        if (validMac(upperCase) && str.indexOf(46) > 0 && !hashMap.containsKey(Long.valueOf(ipLong(str)))) {
                            hashMap.put(Long.valueOf(ipLong(str)), upperCase);
                        }
                    }
                }
                start.waitFor();
                bufferedReader2.close();
            } catch (Exception unused2) {
            }
        }
        return hashMap;
    }

    static boolean validMac(String str) {
        return (str == null || !str.matches("([0-9A-F]{2}:){5}[0-9A-F]{2}") || str.equals("00:00:00:00:00:00") || str.equals("FF:FF:FF:FF:FF:FF") || str.equals("02:00:00:00:00:00")) ? false : true;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static double ping(String str, int i) {
        try {
            Process start = new ProcessBuilder("ping", "-c", "1", "-W", String.valueOf(i), str).redirectErrorStream(true).start();
            BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(start.getInputStream()));
            double d = -1.0d;
            while (true) {
                String readLine = bufferedReader.readLine();
                if (readLine != null) {
                    int indexOf = readLine.indexOf("time=");
                    if (indexOf >= 0) {
                        try {
                            d = Double.parseDouble(readLine.substring(indexOf + 5).trim().split(" ")[0]);
                        } catch (Exception unused) {
                        }
                    }
                } else {
                    start.waitFor();
                    return d;
                }
            }
        } catch (Exception unused2) {
            return -1.0d;
        }
    }

    static int tcp(long j, int i, int i2) {
        Socket socket = new Socket();
        int i3 = -1;
        try {
            try {
                try {
                    socket.connect(new InetSocketAddress(ipString(j), i), i2);
                    try {
                        socket.close();
                        return 1;
                    } catch (Exception unused) {
                        return 1;
                    }
                } catch (Exception unused2) {
                    return -1;
                }
            } catch (Throwable th) {
                try {
                    socket.close();
                } catch (Exception unused3) {
                }
                throw th;
            }
        } catch (ConnectException e) {
            String valueOf = String.valueOf(e.getMessage());
            i3 = (valueOf.contains("refused") || valueOf.contains("ECONNREFUSED")) ? 0 : 0;
            try {
                socket.close();
            } catch (Exception unused4) {
            }
            return i3;
        } catch (Exception unused5) {
            socket.close();
            return -1;
        }
    }

    static {
        Object[] objArr = {21, "FTP", 22, "SSH", 23, "Telnet", 25, "SMTP", 53, "DNS", 80, "HTTP", 110, "POP3", 135, "MS-RPC", 139, "NetBIOS", 143, "IMAP", 443, "HTTPS", 445, "SMB", 515, "LPD", 548, "AFP", 554, "RTSP", 631, "IPP", 1883, "MQTT", 1900, "UPnP", 3000, "Dev", 3389, "RDP", 5000, "UPnP/NAS", 5900, "VNC", 7000, "AirPlay", 8000, "HTTP-alt", 8008, "Cast", 8009, "Cast", 8080, "HTTP-alt", 8443, "HTTPS-alt", 8888, "HTTP-alt", 9100, "Printer", 32400, "Plex", 62078, "iOS device"};
        for (int i = 0; i < 64; i += 2) {
            PORT_NAMES.put((Integer) objArr[i], (String) objArr[i + 1]);
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static List<Integer> portScan(final long j, Collection<Integer> collection, final int i) {
        final List synchronizedList = Collections.synchronizedList(new ArrayList());
        ExecutorService newFixedThreadPool = Executors.newFixedThreadPool(24);
        for (Integer num : collection) {
            final int intValue = num.intValue();
            newFixedThreadPool.submit(new Runnable() { // from class: com.jo0sef.netscope.Net$$ExternalSyntheticLambda4
                @Override // java.lang.Runnable
                public final void run() {
                    Net.lambda$portScan$0(j, intValue, i, synchronizedList);
                }
            });
        }
        newFixedThreadPool.shutdown();
        try {
            newFixedThreadPool.awaitTermination(15L, TimeUnit.SECONDS);
        } catch (Exception unused) {
        }
        ArrayList arrayList = new ArrayList(synchronizedList);
        Collections.sort(arrayList);
        return arrayList;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static /* synthetic */ void lambda$portScan$0(long j, int i, int i2, List list) {
        if (tcp(j, i, i2) == 1) {
            list.add(Integer.valueOf(i));
        }
    }

    static String dnsName(byte[] bArr, int i, int i2) {
        int i3;
        StringBuilder sb = new StringBuilder();
        int i4 = 0;
        while (i2 < i) {
            int i5 = i4 + 1;
            if (i4 >= 20 || (i3 = bArr[i2] & 255) == 0) {
                break;
            } else if ((i3 & 192) == 192) {
                int i6 = i2 + 1;
                if (i6 >= i) {
                    break;
                }
                i2 = (bArr[i6] & 255) | ((i3 & 63) << 8);
                i4 = i5;
            } else {
                int i7 = i2 + 1;
                if (i7 + i3 > i) {
                    break;
                }
                if (sb.length() > 0) {
                    sb.append('.');
                }
                sb.append(new String(bArr, i7, i3));
                i2 += i3 + 1;
                i4 = i5;
            }
        }
        return sb.toString();
    }

    static byte[] udp(long j, int i, byte[] bArr, int i2) {
        DatagramSocket datagramSocket;
        DatagramSocket datagramSocket2 = null;
        try {
            datagramSocket = new DatagramSocket();
            try {
                datagramSocket.setSoTimeout(i2);
                datagramSocket.send(new DatagramPacket(bArr, bArr.length, InetAddress.getByName(ipString(j)), i));
                byte[] bArr2 = new byte[1024];
                DatagramPacket datagramPacket = new DatagramPacket(bArr2, 1024);
                datagramSocket.receive(datagramPacket);
                byte[] copyOf = Arrays.copyOf(bArr2, datagramPacket.getLength());
                datagramSocket.close();
                return copyOf;
            } catch (Exception unused) {
                if (datagramSocket != null) {
                    datagramSocket.close();
                }
                return null;
            } catch (Throwable th) {
                th = th;
                datagramSocket2 = datagramSocket;
                if (datagramSocket2 != null) {
                    datagramSocket2.close();
                }
                throw th;
            }
        } catch (Exception unused2) {
            datagramSocket = null;
        } catch (Throwable th2) {
            th = th2;
        }
    }

    static String mdnsName(long j) {
        byte b;
        byte b2;
        try {
            ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
            byteArrayOutputStream.write(new byte[]{0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0});
            String[] split = ((j & 255) + "." + ((j >> 8) & 255) + "." + ((j >> 16) & 255) + "." + (255 & (j >> 24)) + ".in-addr.arpa").split("\\.");
            int length = split.length;
            for (int i = 0; i < length; i++) {
                String str = split[i];
                byteArrayOutputStream.write(str.length());
                byteArrayOutputStream.write(str.getBytes());
            }
            byteArrayOutputStream.write(new byte[]{0, 0, 12, Byte.MIN_VALUE, 1});
            byte[] udp = udp(j, 5353, byteArrayOutputStream.toByteArray(), 600);
            if (udp == null || udp.length < 12) {
                return null;
            }
            if ((udp[6] & 255) == 0 && (udp[7] & 255) == 0) {
                return null;
            }
            int i2 = ((udp[4] & 255) << 8) | (udp[5] & 255);
            int i3 = 12;
            for (int i4 = 0; i4 < i2; i4++) {
                while (true) {
                    if (i3 < udp.length && (b2 = udp[i3]) != 0) {
                        if ((b2 & 192) == 192) {
                            i3++;
                            break;
                        }
                        i3 += (b2 & 255) + 1;
                    }
                }
                i3 += 5;
            }
            while (true) {
                if (i3 >= udp.length || (b = udp[i3]) == 0) {
                    break;
                } else if ((b & 192) == 192) {
                    i3++;
                    break;
                } else {
                    i3 += (b & 255) + 1;
                }
            }
            int i5 = i3 + 1;
            int i6 = i5 + 10;
            if (i6 <= udp.length && (((udp[i5] & 255) << 8) | (udp[i5 + 1] & 255)) == 12) {
                String str2 = dnsName(udp, udp.length, i6).split("\\.")[0];
                if (str2.length() > 0) {
                    return str2;
                }
                return null;
            }
            return null;
        } catch (Exception unused) {
            return null;
        }
    }

    static String nbnsName(long j) {
        String[] nbnsInfo = nbnsInfo(j);
        if (nbnsInfo == null) {
            return null;
        }
        return nbnsInfo[0];
    }

    /* JADX WARN: Removed duplicated region for block: B:34:0x00bf  */
    /* JADX WARN: Removed duplicated region for block: B:35:0x00c0  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    static java.lang.String[] nbnsInfo(long r10) {
        /*
            Method dump skipped, instructions count: 199
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.jo0sef.netscope.Net.nbnsInfo(long):java.lang.String[]");
    }

    static String reverseDns(final long j) {
        ExecutorService newSingleThreadExecutor = Executors.newSingleThreadExecutor();
        try {
            String str = (String) newSingleThreadExecutor.submit(new Callable() { // from class: com.jo0sef.netscope.Net$$ExternalSyntheticLambda5
                @Override // java.util.concurrent.Callable
                public final Object call() {
                    return Net.lambda$reverseDns$1(j);
                }
            }).get(1500L, TimeUnit.MILLISECONDS);
            newSingleThreadExecutor.shutdownNow();
            return str;
        } catch (Exception unused) {
            newSingleThreadExecutor.shutdownNow();
            return null;
        } catch (Throwable th) {
            newSingleThreadExecutor.shutdownNow();
            throw th;
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static /* synthetic */ String lambda$reverseDns$1(long j) throws Exception {
        String ipString = ipString(j);
        String canonicalHostName = InetAddress.getByName(ipString).getCanonicalHostName();
        if (canonicalHostName == null || canonicalHostName.equals(ipString)) {
            return null;
        }
        return canonicalHostName.split("\\.")[0];
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* loaded from: classes.dex */
    public static class Bonjour {
        WifiManager.MulticastLock lock;
        NsdManager nsd;
        boolean resolving;
        boolean stopped;
        final List<NsdManager.DiscoveryListener> listeners = new ArrayList();
        final LinkedList<NsdServiceInfo> queue = new LinkedList<>();
        final Map<Long, String> names = new ConcurrentHashMap();
        final Map<Long, Set<String>> types = new ConcurrentHashMap();
        final Map<Long, String> macs = new ConcurrentHashMap();

        /* JADX INFO: Access modifiers changed from: package-private */
        public void start(Context context) {
            try {
                WifiManager.MulticastLock createMulticastLock = ((WifiManager) context.getApplicationContext().getSystemService("wifi")).createMulticastLock("netscope");
                this.lock = createMulticastLock;
                createMulticastLock.setReferenceCounted(false);
                this.lock.acquire();
                this.nsd = (NsdManager) context.getSystemService("servicediscovery");
                String[] strArr = {"_http._tcp", "_airplay._tcp", "_raop._tcp", "_googlecast._tcp", "_ipp._tcp", "_printer._tcp", "_smb._tcp", "_device-info._tcp", "_companion-link._tcp", "_workstation._tcp", "_hap._tcp", "_spotify-connect._tcp", "_ssh._tcp", "_androidtvremote2._tcp", "_adb._tcp"};
                for (int i = 0; i < 15; i++) {
                    String str = strArr[i];
                    NsdManager.DiscoveryListener discoveryListener = new NsdManager.DiscoveryListener() { // from class: com.jo0sef.netscope.Net.Bonjour.1
                        @Override // android.net.nsd.NsdManager.DiscoveryListener
                        public void onDiscoveryStarted(String str2) {
                        }

                        @Override // android.net.nsd.NsdManager.DiscoveryListener
                        public void onDiscoveryStopped(String str2) {
                        }

                        @Override // android.net.nsd.NsdManager.DiscoveryListener
                        public void onServiceLost(NsdServiceInfo nsdServiceInfo) {
                        }

                        @Override // android.net.nsd.NsdManager.DiscoveryListener
                        public void onStartDiscoveryFailed(String str2, int i2) {
                        }

                        @Override // android.net.nsd.NsdManager.DiscoveryListener
                        public void onStopDiscoveryFailed(String str2, int i2) {
                        }

                        @Override // android.net.nsd.NsdManager.DiscoveryListener
                        public void onServiceFound(NsdServiceInfo nsdServiceInfo) {
                            synchronized (Bonjour.this.queue) {
                                Bonjour.this.queue.add(nsdServiceInfo);
                            }
                            Bonjour.this.pump();
                        }
                    };
                    this.listeners.add(discoveryListener);
                    try {
                        this.nsd.discoverServices(str, 1, discoveryListener);
                    } catch (Exception unused) {
                    }
                }
            } catch (Exception unused2) {
            }
        }

        void pump() {
            synchronized (this.queue) {
                if (!this.resolving && !this.stopped && !this.queue.isEmpty()) {
                    NsdServiceInfo poll = this.queue.poll();
                    this.resolving = true;
                    try {
                        this.nsd.resolveService(poll, new NsdManager.ResolveListener() { // from class: com.jo0sef.netscope.Net.Bonjour.2
                            @Override // android.net.nsd.NsdManager.ResolveListener
                            public void onResolveFailed(NsdServiceInfo nsdServiceInfo, int i) {
                                synchronized (Bonjour.this.queue) {
                                    Bonjour.this.resolving = false;
                                }
                                Bonjour.this.pump();
                            }

                            @Override // android.net.nsd.NsdManager.ResolveListener
                            public void onServiceResolved(NsdServiceInfo nsdServiceInfo) {
                                try {
                                    InetAddress host = nsdServiceInfo.getHost();
                                    if (host instanceof Inet4Address) {
                                        long ipLong = Net.ipLong(host.getHostAddress());
                                        String serviceType = nsdServiceInfo.getServiceType() == null ? "" : nsdServiceInfo.getServiceType();
                                        Bonjour.this.names.put(Long.valueOf(ipLong), nsdServiceInfo.getServiceName() == null ? "" : nsdServiceInfo.getServiceName());
                                        Set<String> set = Bonjour.this.types.get(Long.valueOf(ipLong));
                                        if (set == null) {
                                            set = Collections.synchronizedSet(new HashSet());
                                            Bonjour.this.types.put(Long.valueOf(ipLong), set);
                                        }
                                        set.add(serviceType);
                                        if (nsdServiceInfo.getAttributes() != null) {
                                            for (Map.Entry<String, byte[]> entry : nsdServiceInfo.getAttributes().entrySet()) {
                                                String lowerCase = entry.getKey() == null ? "" : entry.getKey().toLowerCase(Locale.US);
                                                if (entry.getValue() != null && (lowerCase.equals("deviceid") || lowerCase.equals("mac") || lowerCase.equals("macaddress"))) {
                                                    String replace = new String(entry.getValue(), "UTF-8").trim().toUpperCase(Locale.US).replace('-', ':');
                                                    if (Net.validMac(replace)) {
                                                        Bonjour.this.macs.put(Long.valueOf(ipLong), replace);
                                                    }
                                                }
                                            }
                                        }
                                    }
                                } catch (Throwable unused) {
                                }
                                synchronized (Bonjour.this.queue) {
                                    Bonjour.this.resolving = false;
                                }
                                Bonjour.this.pump();
                            }
                        });
                    } catch (Exception unused) {
                        synchronized (this.queue) {
                            this.resolving = false;
                        }
                    }
                }
            }
        }

        /* JADX INFO: Access modifiers changed from: package-private */
        public void stop() {
            this.stopped = true;
            for (NsdManager.DiscoveryListener discoveryListener : this.listeners) {
                try {
                    this.nsd.stopServiceDiscovery(discoveryListener);
                } catch (Exception unused) {
                }
            }
            try {
                WifiManager.MulticastLock multicastLock = this.lock;
                if (multicastLock == null || !multicastLock.isHeld()) {
                    return;
                }
                this.lock.release();
            } catch (Exception unused2) {
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static void scan(final Context context, final Bonjour bonjour, final Listener listener) {
        new Thread(new Runnable() { // from class: com.jo0sef.netscope.Net$$ExternalSyntheticLambda3
            @Override // java.lang.Runnable
            public final void run() {
                Net.lambda$scan$5(Net.Listener.this, bonjour, context);
            }
        }).start();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static /* synthetic */ void lambda$scan$5(final Listener listener, final Bonjour bonjour, final Context context) {
        ConcurrentHashMap concurrentHashMap;
        ConcurrentHashMap concurrentHashMap2;
        ExecutorService executorService;
        long[] localNet = localNet();
        if (localNet == null) {
            listener.done(new ArrayList());
            return;
        }
        int i = (int) localNet[1];
        long j = (4294967295 << (32 - ((i < 22 || i > 30) ? 24 : 24))) & 4294967295L;
        long j2 = localNet[0];
        long j3 = j2 & j;
        final long j4 = (~j) & 4294967295L;
        ConcurrentHashMap concurrentHashMap3 = new ConcurrentHashMap();
        final AtomicInteger atomicInteger = new AtomicInteger();
        Dev dev = new Dev();
        dev.ip = j2;
        dev.me = true;
        dev.ping = 0.0d;
        concurrentHashMap3.put(Long.valueOf(j2), dev);
        listener.device(dev);
        ExecutorService newFixedThreadPool = Executors.newFixedThreadPool(20);
        long j5 = 1;
        while (j5 < j4) {
            final long j6 = j3 + j5;
            if (j6 == j2) {
                atomicInteger.incrementAndGet();
                concurrentHashMap2 = concurrentHashMap3;
                executorService = newFixedThreadPool;
            } else {
                final ConcurrentHashMap concurrentHashMap4 = concurrentHashMap3;
                concurrentHashMap2 = concurrentHashMap3;
                executorService = newFixedThreadPool;
                executorService.submit(new Runnable() { // from class: com.jo0sef.netscope.Net$$ExternalSyntheticLambda0
                    @Override // java.lang.Runnable
                    public final void run() {
                        Net.lambda$scan$2(j6, concurrentHashMap4, listener, atomicInteger, j4);
                    }
                });
            }
            j5++;
            newFixedThreadPool = executorService;
            concurrentHashMap3 = concurrentHashMap2;
        }
        ConcurrentHashMap concurrentHashMap5 = concurrentHashMap3;
        ExecutorService executorService2 = newFixedThreadPool;
        executorService2.shutdown();
        try {
            executorService2.awaitTermination(60L, TimeUnit.SECONDS);
        } catch (Exception unused) {
        }
        for (Map.Entry<Long, String> entry : readArp().entrySet()) {
            long longValue = entry.getKey().longValue();
            if ((longValue & j) == j3 && longValue != j2) {
                ConcurrentHashMap concurrentHashMap6 = concurrentHashMap5;
                Dev dev2 = (Dev) concurrentHashMap6.get(Long.valueOf(longValue));
                if (dev2 == null) {
                    dev2 = new Dev();
                    dev2.ip = longValue;
                    concurrentHashMap6.put(Long.valueOf(longValue), dev2);
                    concurrentHashMap = concurrentHashMap6;
                    listener.device(dev2);
                } else {
                    concurrentHashMap = concurrentHashMap6;
                }
                dev2.mac = entry.getValue();
                concurrentHashMap5 = concurrentHashMap;
            }
        }
        ConcurrentHashMap concurrentHashMap7 = concurrentHashMap5;
        ExecutorService newFixedThreadPool2 = Executors.newFixedThreadPool(8);
        for (final Dev dev3 : concurrentHashMap7.values()) {
            if (!dev3.me) {
                newFixedThreadPool2.submit(new Runnable() { // from class: com.jo0sef.netscope.Net$$ExternalSyntheticLambda1
                    @Override // java.lang.Runnable
                    public final void run() {
                        Net.lambda$scan$3(Net.Dev.this, bonjour, context);
                    }
                });
            }
        }
        newFixedThreadPool2.shutdown();
        try {
            newFixedThreadPool2.awaitTermination(30L, TimeUnit.SECONDS);
        } catch (Exception unused2) {
        }
        if (bonjour != null) {
            for (Dev dev4 : concurrentHashMap7.values()) {
                String str = bonjour.names.get(Long.valueOf(dev4.ip));
                if (str != null && str.length() > 0) {
                    dev4.bonjour = str;
                }
                Set<String> set = bonjour.types.get(Long.valueOf(dev4.ip));
                if (set != null) {
                    dev4.services.addAll(set);
                }
            }
        }
        ArrayList arrayList = new ArrayList(concurrentHashMap7.values());
        Collections.sort(arrayList, new Comparator() { // from class: com.jo0sef.netscope.Net$$ExternalSyntheticLambda2
            @Override // java.util.Comparator
            public final int compare(Object obj, Object obj2) {
                int compare;
                compare = Long.compare(((Net.Dev) obj).ip, ((Net.Dev) obj2).ip);
                return compare;
            }
        });
        listener.progress(1.0f);
        listener.done(arrayList);
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static /* synthetic */ void lambda$scan$2(long j, Map map, Listener listener, AtomicInteger atomicInteger, long j2) {
        int[] iArr;
        try {
            double ping = ping(ipString(j), 1);
            boolean z = ping >= 0.0d;
            ArrayList arrayList = new ArrayList();
            for (int i : z ? PROBE_PORTS : new int[]{80, 443, 62078, 445}) {
                int tcp = tcp(j, i, z ? 250 : 200);
                if (tcp >= 0) {
                    z = true;
                }
                if (tcp == 1) {
                    arrayList.add(Integer.valueOf(i));
                }
            }
            if (z) {
                Dev dev = new Dev();
                dev.ip = j;
                dev.ping = ping;
                dev.ports = arrayList;
                if (map.putIfAbsent(Long.valueOf(j), dev) == null) {
                    listener.device(dev);
                }
            }
        } finally {
            int incrementAndGet = atomicInteger.incrementAndGet();
            if (incrementAndGet % 8 == 0) {
                listener.progress((incrementAndGet * 0.9f) / ((float) j2));
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static /* synthetic */ void lambda$scan$3(Dev dev, Bonjour bonjour, Context context) {
        String str;
        String reverseDns = reverseDns(dev.ip);
        if (reverseDns == null) {
            reverseDns = mdnsName(dev.ip);
        }
        String[] nbnsInfo = nbnsInfo(dev.ip);
        if (reverseDns == null && nbnsInfo != null) {
            reverseDns = nbnsInfo[0];
        }
        if (dev.mac == null && nbnsInfo != null && (str = nbnsInfo[1]) != null) {
            dev.mac = str;
        }
        if (dev.mac == null) {
            String str2 = bonjour == null ? null : bonjour.macs.get(Long.valueOf(dev.ip));
            if (str2 != null) {
                dev.mac = str2;
            }
        }
        if (reverseDns != null) {
            dev.host = reverseDns;
        }
        if (dev.mac != null) {
            dev.vendor = vendor(context, dev.mac);
        }
        double d = -1.0d;
        for (int i = 0; i < 2; i++) {
            double ping = ping(ipString(dev.ip), 1);
            if (ping >= 0.0d && (d < 0.0d || ping < d)) {
                d = ping;
            }
        }
        dev.ping = d;
    }
}
