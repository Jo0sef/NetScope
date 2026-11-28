package com.jo0sef.netscope;

import android.os.Handler;
import android.os.Looper;
import java.io.InputStream;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import java.util.concurrent.atomic.AtomicLong;
/* loaded from: classes.dex */
public class Speed {
    static final String[][] DL = {new String[]{"https://speed.cloudflare.com/__down?bytes=25000000", "Cloudflare"}, new String[]{"https://cachefly.cachefly.net/10mb.test", "CacheFly"}, new String[]{"https://ash-speed.hetzner.com/100MB.bin", "Hetzner"}, new String[]{"https://download.thinkbroadband.com/10MB.zip", "ThinkBroadband"}};
    static final String[][] UL = {new String[]{"https://speed.cloudflare.com/__up", "Cloudflare"}, new String[]{"https://httpbin.org/post", "httpbin"}};
    final CB cb;
    volatile String lastErr;
    final Handler main = new Handler(Looper.getMainLooper());
    final Result res = new Result();
    volatile boolean running;

    /* loaded from: classes.dex */
    interface CB {
        void done(Result result);

        void live(double d);

        void phase(String str);
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* loaded from: classes.dex */
    public static class Result {
        String err;
        String server;
        double ping = -1.0d;
        double jitter = 0.0d;
        double down = 0.0d;
        double up = 0.0d;
        long ts = System.currentTimeMillis();

        Result() {
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* loaded from: classes.dex */
    public static class Run {
        final AtomicLong bytes = new AtomicLong();
        volatile boolean cancelled;

        Run() {
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public Speed(CB cb) {
        this.cb = cb;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public void start() {
        if (this.running) {
            return;
        }
        this.running = true;
        new Thread(new Runnable() { // from class: com.jo0sef.netscope.Speed$$ExternalSyntheticLambda1
            @Override // java.lang.Runnable
            public final void run() {
                Speed.this.run();
            }
        }).start();
    }

    void post(Runnable runnable) {
        this.main.post(runnable);
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$run$0$com-jo0sef-netscope-Speed  reason: not valid java name */
    public /* synthetic */ void m34lambda$run$0$comjo0sefnetscopeSpeed() {
        this.cb.phase("Ping");
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public void run() {
        try {
            post(new Runnable() { // from class: com.jo0sef.netscope.Speed$$ExternalSyntheticLambda2
                @Override // java.lang.Runnable
                public final void run() {
                    Speed.this.m34lambda$run$0$comjo0sefnetscopeSpeed();
                }
            });
            pingStage();
            this.res.down = 0.0d;
            String str = null;
            int i = 0;
            String str2 = null;
            while (true) {
                String[][] strArr = DL;
                String str3 = "no server reachable";
                if (i >= strArr.length) {
                    break;
                }
                post(new Runnable() { // from class: com.jo0sef.netscope.Speed$$ExternalSyntheticLambda3
                    @Override // java.lang.Runnable
                    public final void run() {
                        Speed.this.m35lambda$run$1$comjo0sefnetscopeSpeed();
                    }
                });
                this.lastErr = null;
                double measure = measure(false, strArr[i][0], 9.0d);
                if (measure >= 0.0d) {
                    this.res.down = measure;
                    this.res.server = strArr[i][1];
                    str2 = null;
                    break;
                }
                StringBuilder sb = new StringBuilder();
                sb.append("Download failed: ");
                if (this.lastErr != null) {
                    str3 = this.lastErr;
                }
                sb.append(str3);
                str2 = sb.toString();
                i++;
            }
            int i2 = 0;
            String str4 = null;
            while (true) {
                String[][] strArr2 = UL;
                if (i2 >= strArr2.length) {
                    str = str4;
                    break;
                }
                post(new Runnable() { // from class: com.jo0sef.netscope.Speed$$ExternalSyntheticLambda4
                    @Override // java.lang.Runnable
                    public final void run() {
                        Speed.this.m36lambda$run$2$comjo0sefnetscopeSpeed();
                    }
                });
                this.lastErr = null;
                double measure2 = measure(true, strArr2[i2][0], 8.0d);
                if (measure2 >= 0.0d) {
                    this.res.up = measure2;
                    break;
                }
                StringBuilder sb2 = new StringBuilder();
                sb2.append("Upload failed: ");
                sb2.append(this.lastErr != null ? this.lastErr : "no server reachable");
                str4 = sb2.toString();
                i2++;
            }
            Result result = this.res;
            if (str2 == null) {
                str2 = str;
            }
            result.err = str2;
        } catch (Throwable th) {
            this.res.err = String.valueOf(th.getMessage());
        }
        this.running = false;
        post(new Runnable() { // from class: com.jo0sef.netscope.Speed$$ExternalSyntheticLambda5
            @Override // java.lang.Runnable
            public final void run() {
                Speed.this.m37lambda$run$3$comjo0sefnetscopeSpeed();
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$run$1$com-jo0sef-netscope-Speed  reason: not valid java name */
    public /* synthetic */ void m35lambda$run$1$comjo0sefnetscopeSpeed() {
        this.cb.phase("Download");
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$run$2$com-jo0sef-netscope-Speed  reason: not valid java name */
    public /* synthetic */ void m36lambda$run$2$comjo0sefnetscopeSpeed() {
        this.cb.phase("Upload");
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$run$3$com-jo0sef-netscope-Speed  reason: not valid java name */
    public /* synthetic */ void m37lambda$run$3$comjo0sefnetscopeSpeed() {
        this.cb.done(this.res);
    }

    void pingStage() {
        ArrayList<Double> arrayList;
        final List synchronizedList = Collections.synchronizedList(new ArrayList());
        Thread thread = new Thread(new Runnable() { // from class: com.jo0sef.netscope.Speed$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                Speed.lambda$pingStage$4(synchronizedList);
            }
        });
        thread.start();
        try {
            thread.join(10000L);
        } catch (Exception unused) {
        }
        synchronized (synchronizedList) {
            arrayList = new ArrayList(synchronizedList);
        }
        if (arrayList.isEmpty()) {
            return;
        }
        double d = 1.0E9d;
        for (Double d2 : arrayList) {
            d = Math.min(d, d2.doubleValue());
        }
        double d3 = 0.0d;
        for (int i = 1; i < arrayList.size(); i++) {
            d3 += Math.abs(((Double) arrayList.get(i)).doubleValue() - ((Double) arrayList.get(i - 1)).doubleValue());
        }
        this.res.ping = d;
        this.res.jitter = arrayList.size() > 1 ? d3 / (arrayList.size() - 1) : 0.0d;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static /* synthetic */ void lambda$pingStage$4(List list) {
        String[] strArr = {"1.1.1.1", "8.8.8.8"};
        for (int i = 0; i < 2; i++) {
            String str = strArr[i];
            int i2 = 0;
            for (int i3 = 0; i3 < 6 && i2 < 2; i3++) {
                double ping = Net.ping(str, 1);
                if (ping >= 0.0d) {
                    list.add(Double.valueOf(ping));
                } else {
                    i2++;
                }
                try {
                    Thread.sleep(120L);
                } catch (Exception unused) {
                }
            }
            if (list.size() >= 3) {
                return;
            }
        }
        if (list.isEmpty()) {
            String[] strArr2 = {"https://www.gstatic.com/generate_204", "https://speed.cloudflare.com/__down?bytes=0"};
            for (int i4 = 0; i4 < 2; i4++) {
                String str2 = strArr2[i4];
                int i5 = 0;
                for (int i6 = 0; i6 < 6 && i5 < 2; i6++) {
                    long nanoTime = System.nanoTime();
                    try {
                        StringBuilder sb = new StringBuilder();
                        sb.append(str2);
                        sb.append(str2.contains("?") ? "&" : "?");
                        sb.append("r=");
                        sb.append(System.nanoTime());
                        HttpURLConnection httpURLConnection = (HttpURLConnection) new URL(sb.toString()).openConnection();
                        httpURLConnection.setConnectTimeout(2500);
                        httpURLConnection.setReadTimeout(2500);
                        httpURLConnection.setUseCaches(false);
                        httpURLConnection.getResponseCode();
                        httpURLConnection.disconnect();
                        if (i6 > 0) {
                            list.add(Double.valueOf((System.nanoTime() - nanoTime) / 1000000.0d));
                        }
                    } catch (Exception unused2) {
                        i5++;
                    }
                }
                if (!list.isEmpty()) {
                    return;
                }
            }
        }
    }

    double measure(final boolean z, final String str, double d) {
        long j;
        double max;
        final Run run = new Run();
        ArrayList arrayList = new ArrayList();
        boolean z2 = false;
        for (int i = 0; i < 4; i++) {
            Thread thread = new Thread(new Runnable() { // from class: com.jo0sef.netscope.Speed$$ExternalSyntheticLambda6
                @Override // java.lang.Runnable
                public final void run() {
                    Speed.this.m32lambda$measure$5$comjo0sefnetscopeSpeed(run, z, str);
                }
            });
            thread.setDaemon(true);
            thread.start();
            arrayList.add(thread);
        }
        long nanoTime = System.nanoTime();
        long j2 = nanoTime;
        long j3 = 0;
        long j4 = 0;
        long j5 = 0;
        while (true) {
            try {
                Thread.sleep(200L);
            } catch (Exception unused) {
            }
            long nanoTime2 = System.nanoTime();
            long j6 = run.bytes.get();
            long j7 = j3;
            double d2 = nanoTime2 - nanoTime;
            double d3 = d2 / 1000000.0d;
            if (j6 == 0) {
                j = nanoTime;
                if (d3 > (z ? 10000 : 4000)) {
                    run.cancelled = true;
                    return -1.0d;
                }
            } else {
                j = nanoTime;
            }
            final double max2 = (((j6 - j4) * 8.0d) / 1000000.0d) / Math.max(0.05d, (nanoTime2 - j2) / 1.0E9d);
            post(new Runnable() { // from class: com.jo0sef.netscope.Speed$$ExternalSyntheticLambda7
                @Override // java.lang.Runnable
                public final void run() {
                    Speed.this.m33lambda$measure$6$comjo0sefnetscopeSpeed(max2);
                }
            });
            if (!z2 && d3 > 1500.0d) {
                j5 = j6;
                j7 = nanoTime2;
                z2 = true;
            }
            if (d3 >= 1000.0d * d) {
                if (z2) {
                    double d4 = nanoTime2 - j7;
                    if (d4 > 5.0E8d) {
                        max = (((j6 - j5) * 8.0d) / 1000000.0d) / (d4 / 1.0E9d);
                        run.cancelled = true;
                        return max;
                    }
                }
                max = ((j6 * 8.0d) / 1000000.0d) / Math.max(0.1d, d2 / 1.0E9d);
                run.cancelled = true;
                return max;
            }
            j4 = j6;
            j2 = nanoTime2;
            j3 = j7;
            nanoTime = j;
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$measure$6$com-jo0sef-netscope-Speed  reason: not valid java name */
    public /* synthetic */ void m33lambda$measure$6$comjo0sefnetscopeSpeed(double d) {
        this.cb.live(d);
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: worker */
    public void m32lambda$measure$5$comjo0sefnetscopeSpeed(Run run, boolean z, String str) {
        String sb;
        HttpURLConnection httpURLConnection;
        int read;
        Speed speed = this;
        byte[] bArr = new byte[65536];
        while (!run.cancelled) {
            HttpURLConnection httpURLConnection2 = null;
            try {
                try {
                    StringBuilder sb2 = new StringBuilder();
                    sb2.append(str);
                    if (z) {
                        sb = "";
                    } else {
                        StringBuilder sb3 = new StringBuilder();
                        sb3.append(str.contains("?") ? "&" : "?");
                        sb3.append("r=");
                        sb3.append(System.nanoTime());
                        sb = sb3.toString();
                    }
                    sb2.append(sb);
                    httpURLConnection = (HttpURLConnection) new URL(sb2.toString()).openConnection();
                    try {
                        httpURLConnection.setConnectTimeout(6000);
                        httpURLConnection.setReadTimeout(z ? 15000 : 5000);
                        httpURLConnection.setUseCaches(false);
                    } catch (Exception e) {
                        e = e;
                    } catch (Throwable th) {
                        th = th;
                    }
                } catch (Exception e2) {
                    e = e2;
                }
                if (z) {
                    httpURLConnection.setRequestMethod("POST");
                    httpURLConnection.setDoOutput(true);
                    httpURLConnection.setFixedLengthStreamingMode(262144L);
                    httpURLConnection.setRequestProperty("Content-Type", "application/octet-stream");
                    OutputStream outputStream = httpURLConnection.getOutputStream();
                    long j = 0;
                    while (j < 262144) {
                        try {
                            if (run.cancelled) {
                                break;
                            }
                            int min = (int) Math.min(65536, 262144 - j);
                            outputStream.write(bArr, 0, min);
                            j += min;
                        } catch (Exception e3) {
                            e = e3;
                            speed = this;
                            httpURLConnection2 = httpURLConnection;
                            if (!run.cancelled) {
                                speed.lastErr = e.getMessage() != null ? e.getMessage() : e.getClass().getSimpleName();
                                try {
                                    Thread.sleep(400L);
                                } catch (Exception unused) {
                                }
                            }
                            if (httpURLConnection2 != null) {
                                httpURLConnection2.disconnect();
                            }
                        } catch (Throwable th2) {
                            th = th2;
                            httpURLConnection2 = httpURLConnection;
                            if (httpURLConnection2 != null) {
                                httpURLConnection2.disconnect();
                            }
                            throw th;
                        }
                    }
                    if (run.cancelled) {
                        if (httpURLConnection != null) {
                            httpURLConnection.disconnect();
                            return;
                        }
                        return;
                    }
                    outputStream.flush();
                    int responseCode = httpURLConnection.getResponseCode();
                    if (responseCode < 200 || responseCode >= 300) {
                        speed = this;
                        speed.lastErr = "Server error " + responseCode;
                        Thread.sleep(500L);
                    } else {
                        run.bytes.addAndGet(262144L);
                        speed = this;
                    }
                } else {
                    int responseCode2 = httpURLConnection.getResponseCode();
                    if (responseCode2 >= 200 && responseCode2 < 300) {
                        InputStream inputStream = httpURLConnection.getInputStream();
                        while (!run.cancelled && (read = inputStream.read(bArr)) > 0) {
                            run.bytes.addAndGet(read);
                        }
                    }
                    speed.lastErr = "Server error " + responseCode2;
                    Thread.sleep(500L);
                    if (httpURLConnection != null) {
                        httpURLConnection.disconnect();
                    }
                }
                if (httpURLConnection != null) {
                    httpURLConnection.disconnect();
                }
            } catch (Throwable th3) {
                th = th3;
            }
        }
    }
}
