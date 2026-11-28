package com.jo0sef.netscope;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.ClipData;
import android.content.ClipboardManager;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.SharedPreferences;
import android.graphics.PorterDuff;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.net.Uri;
import android.net.wifi.WifiInfo;
import android.net.wifi.WifiManager;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.view.View;
import android.view.Window;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ProgressBar;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;
import com.jo0sef.netscope.MainActivity;
import com.jo0sef.netscope.Net;
import com.jo0sef.netscope.Speed;
import com.jo0sef.netscope.UI;
import java.io.BufferedReader;
import java.io.InputStreamReader;
import java.net.HttpURLConnection;
import java.net.Inet4Address;
import java.net.InetAddress;
import java.net.URL;
import java.net.UnknownHostException;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.Date;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.Set;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import org.json.JSONArray;
import org.json.JSONObject;
/* loaded from: classes.dex */
public class MainActivity extends Activity {
    Net.Bonjour bonjour;
    FrameLayout content;
    TextView devCount;
    LinearLayout devList;
    TextView devNet;
    UI.Seg filter;
    UI.Gauge gauge;
    TextView hist;
    long lastRebuild;
    boolean permDialog;
    SharedPreferences prefs;
    ProgressBar prog;
    FrameLayout root;
    TextView sDl;
    TextView sJit;
    TextView sPing;
    TextView sUl;
    TextView scanBtn;
    boolean scanning;
    Speed speed;
    TextView speedBtn;
    LinearLayout tabBar;
    TextView updSubV;
    TextView updTitleV;
    final Handler main = new Handler(Looper.getMainLooper());
    View[] pages = new View[4];
    TextView[] tabViews = new TextView[4];
    ImageView[] tabIcons = new ImageView[4];
    int curTab = 0;
    final ArrayList<View> stack = new ArrayList<>();
    final ArrayList<Net.Dev> devices = new ArrayList<>();

    @Override // android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        Net.appCtx = getApplicationContext();
        this.prefs = getSharedPreferences("p", 0);
        UI.dens = getResources().getDisplayMetrics().density;
        I18n.ar = this.prefs.getBoolean("arabic", false);
        boolean z = true;
        UI.accent = UI.ACCENTS[Math.max(0, Math.min(UI.ACCENTS.length - 1, this.prefs.getInt("accent", 0)))];
        int i = this.prefs.getInt("appearance", 2);
        if (i != 2 && (i != 0 || (getResources().getConfiguration().uiMode & 48) != 32)) {
            z = false;
        }
        UI.dark = z;
        build(this.prefs.getInt("tab", 0));
        try {
            Updater.auto(this, this.prefs);
        } catch (Exception unused) {
        }
    }

    void build(int i) {
        Window window = getWindow();
        window.setStatusBarColor(UI.bg());
        window.setNavigationBarColor(UI.bg());
        window.getDecorView().setSystemUiVisibility(UI.dark ? 0 : 16 | 8192);
        FrameLayout frameLayout = new FrameLayout(this);
        this.root = frameLayout;
        frameLayout.setBackgroundColor(UI.bg());
        this.root.setLayoutDirection(I18n.ar ? 1 : 0);
        LinearLayout linearLayout = new LinearLayout(this);
        linearLayout.setOrientation(1);
        FrameLayout frameLayout2 = new FrameLayout(this);
        this.content = frameLayout2;
        linearLayout.addView(frameLayout2, new LinearLayout.LayoutParams(-1, 0, 1.0f));
        LinearLayout linearLayout2 = new LinearLayout(this);
        this.tabBar = linearLayout2;
        linearLayout2.setOrientation(0);
        this.tabBar.setBackgroundColor(UI.dark ? -16053492 : -723722);
        String[] strArr = {"Devices", "Speed", "Tools", "Settings"};
        int[] iArr = {R_ic_wifi(), R_ic_speed(), R_ic_tools(), R_ic_gear()};
        for (final int i2 = 0; i2 < 4; i2++) {
            LinearLayout linearLayout3 = new LinearLayout(this);
            linearLayout3.setOrientation(1);
            linearLayout3.setGravity(17);
            linearLayout3.setPadding(0, UI.dp(8.0f), 0, UI.dp(6.0f));
            ImageView imageView = new ImageView(this);
            imageView.setImageResource(iArr[i2]);
            linearLayout3.addView(imageView, new LinearLayout.LayoutParams(UI.dp(26.0f), UI.dp(26.0f)));
            TextView textView = new TextView(this);
            textView.setGravity(17);
            textView.setText(I18n.t(strArr[i2]));
            textView.setTextSize(11.0f);
            textView.setSingleLine(true);
            linearLayout3.addView(textView, UI.lp(-2, -2, 0, 2, 0, 0));
            linearLayout3.setOnClickListener(new View.OnClickListener() { // from class: com.jo0sef.netscope.MainActivity$$ExternalSyntheticLambda14
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    MainActivity.this.m0lambda$build$0$comjo0sefnetscopeMainActivity(i2, view);
                }
            });
            this.tabBar.addView(linearLayout3, new LinearLayout.LayoutParams(0, -2, 1.0f));
            this.tabViews[i2] = textView;
            this.tabIcons[i2] = imageView;
        }
        linearLayout.addView(this.tabBar, new LinearLayout.LayoutParams(-1, -2));
        this.root.addView(linearLayout, new FrameLayout.LayoutParams(-1, -1));
        setContentView(this.root);
        this.pages[0] = devicesPage();
        this.pages[1] = speedPage();
        this.pages[2] = toolsPage();
        this.pages[3] = settingsPage();
        for (View view : this.pages) {
            this.content.addView(view, new FrameLayout.LayoutParams(-1, -1));
        }
        this.stack.clear();
        selectTab(i);
        requestLocationOnce();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$build$0$com-jo0sef-netscope-MainActivity  reason: not valid java name */
    public /* synthetic */ void m0lambda$build$0$comjo0sefnetscopeMainActivity(int i, View view) {
        selectTab(i);
    }

    int R_ic_wifi() {
        return getResources().getIdentifier("ic_wifi", "drawable", getPackageName());
    }

    int R_ic_speed() {
        return getResources().getIdentifier("ic_speed", "drawable", getPackageName());
    }

    int R_ic_tools() {
        return getResources().getIdentifier("ic_tools", "drawable", getPackageName());
    }

    int R_ic_gear() {
        return getResources().getIdentifier("ic_gear", "drawable", getPackageName());
    }

    void selectTab(int i) {
        this.curTab = i;
        this.prefs.edit().putInt("tab", i).apply();
        while (!this.stack.isEmpty()) {
            popPage();
        }
        int i2 = 0;
        while (i2 < 4) {
            this.pages[i2].setVisibility(i2 == i ? 0 : 8);
            this.tabViews[i2].setTextColor(i2 == i ? UI.accent : UI.fg2());
            this.tabIcons[i2].setColorFilter(i2 == i ? UI.accent : UI.fg2(), PorterDuff.Mode.SRC_IN);
            i2++;
        }
        if (i == 0 && this.devices.isEmpty() && !this.scanning) {
            startScan();
        }
    }

    void pushPage(View view) {
        this.stack.add(view);
        this.content.addView(view, new FrameLayout.LayoutParams(-1, -1));
        view.setBackgroundColor(UI.bg());
    }

    void popPage() {
        if (this.stack.isEmpty()) {
            return;
        }
        ArrayList<View> arrayList = this.stack;
        this.content.removeView(arrayList.remove(arrayList.size() - 1));
    }

    @Override // android.app.Activity
    public void onBackPressed() {
        if (this.stack.isEmpty()) {
            super.onBackPressed();
        } else {
            popPage();
        }
    }

    ScrollView scroll(LinearLayout linearLayout) {
        ScrollView scrollView = new ScrollView(this);
        scrollView.setFillViewport(false);
        linearLayout.setPadding(UI.dp(16.0f), UI.dp(12.0f), UI.dp(16.0f), UI.dp(24.0f));
        scrollView.addView(linearLayout, new FrameLayout.LayoutParams(-1, -2));
        return scrollView;
    }

    LinearLayout col() {
        LinearLayout linearLayout = new LinearLayout(this);
        linearLayout.setOrientation(1);
        return linearLayout;
    }

    TextView title(String str) {
        TextView text = UI.text(this, str, 32.0f, true, UI.fg());
        text.setPadding(UI.dp(4.0f), UI.dp(10.0f), 0, UI.dp(10.0f));
        return text;
    }

    void toast(String str) {
        Toast.makeText(this, I18n.t(str), 0).show();
    }

    void share(String str) {
        Intent intent = new Intent("android.intent.action.SEND");
        intent.setType("text/plain");
        intent.putExtra("android.intent.extra.TEXT", str);
        startActivity(Intent.createChooser(intent, I18n.t("Share")));
    }

    void copy(String str) {
        ((ClipboardManager) getSystemService("clipboard")).setPrimaryClip(ClipData.newPlainText("netscope", str));
    }

    boolean hasLoc() {
        return checkSelfPermission("android.permission.ACCESS_FINE_LOCATION") == 0;
    }

    void requestLocationOnce() {
        if (hasLoc() || this.permDialog || isFinishing()) {
            return;
        }
        boolean z = this.prefs.getBoolean("askedLoc", false) && !shouldShowRequestPermissionRationale("android.permission.ACCESS_FINE_LOCATION");
        this.permDialog = true;
        AlertDialog.Builder message = new AlertDialog.Builder(this).setCancelable(false).setTitle(Updater.t("Permission needed", "محتاج إذن")).setMessage(Updater.t("NetScope needs the Location permission to see which Wi-Fi network you are on and to find the devices on it. Android requires this for Wi-Fi details. Your location is not stored or sent anywhere.", "NetScope محتاج إذن الموقع عشان يعرف إنت على أنهي شبكة واي فاي ويدوّر على الأجهزة اللي عليها. أندرويد بيطلب الإذن ده لتفاصيل الواي فاي. موقعك مش بيتخزن ولا بيتبعت لأي حد."));
        if (z) {
            message.setPositiveButton(Updater.t("Open settings", "افتح الإعدادات"), new DialogInterface.OnClickListener() { // from class: com.jo0sef.netscope.MainActivity$$ExternalSyntheticLambda5
                @Override // android.content.DialogInterface.OnClickListener
                public final void onClick(DialogInterface dialogInterface, int i) {
                    MainActivity.this.m13lambda$requestLocationOnce$1$comjo0sefnetscopeMainActivity(dialogInterface, i);
                }
            });
            message.setNegativeButton(Updater.t("Later", "بعدين"), new DialogInterface.OnClickListener() { // from class: com.jo0sef.netscope.MainActivity$$ExternalSyntheticLambda6
                @Override // android.content.DialogInterface.OnClickListener
                public final void onClick(DialogInterface dialogInterface, int i) {
                    MainActivity.this.m14lambda$requestLocationOnce$2$comjo0sefnetscopeMainActivity(dialogInterface, i);
                }
            });
        } else {
            message.setPositiveButton(Updater.t("Allow", "اسمح"), new DialogInterface.OnClickListener() { // from class: com.jo0sef.netscope.MainActivity$$ExternalSyntheticLambda7
                @Override // android.content.DialogInterface.OnClickListener
                public final void onClick(DialogInterface dialogInterface, int i) {
                    MainActivity.this.m15lambda$requestLocationOnce$3$comjo0sefnetscopeMainActivity(dialogInterface, i);
                }
            });
        }
        message.show();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$requestLocationOnce$1$com-jo0sef-netscope-MainActivity  reason: not valid java name */
    public /* synthetic */ void m13lambda$requestLocationOnce$1$comjo0sefnetscopeMainActivity(DialogInterface dialogInterface, int i) {
        this.permDialog = false;
        try {
            startActivity(new Intent("android.settings.APPLICATION_DETAILS_SETTINGS", Uri.parse("package:" + getPackageName())));
        } catch (Throwable unused) {
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$requestLocationOnce$2$com-jo0sef-netscope-MainActivity  reason: not valid java name */
    public /* synthetic */ void m14lambda$requestLocationOnce$2$comjo0sefnetscopeMainActivity(DialogInterface dialogInterface, int i) {
        this.permDialog = false;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$requestLocationOnce$3$com-jo0sef-netscope-MainActivity  reason: not valid java name */
    public /* synthetic */ void m15lambda$requestLocationOnce$3$comjo0sefnetscopeMainActivity(DialogInterface dialogInterface, int i) {
        this.permDialog = false;
        this.prefs.edit().putBoolean("askedLoc", true).apply();
        requestPermissions(new String[]{"android.permission.ACCESS_FINE_LOCATION"}, 1);
    }

    @Override // android.app.Activity
    protected void onResume() {
        super.onResume();
        try {
            updateNet();
        } catch (Throwable unused) {
        }
        try {
            if (hasLoc()) {
                return;
            }
            requestLocationOnce();
        } catch (Throwable unused2) {
        }
    }

    @Override // android.app.Activity
    public void onRequestPermissionsResult(int i, String[] strArr, int[] iArr) {
        updateNet();
        if (hasLoc()) {
            return;
        }
        try {
            requestLocationOnce();
        } catch (Throwable unused) {
        }
    }

    String ssid() {
        try {
            if (checkSelfPermission("android.permission.ACCESS_FINE_LOCATION") != 0) {
                return null;
            }
            WifiInfo connectionInfo = ((WifiManager) getApplicationContext().getSystemService("wifi")).getConnectionInfo();
            String ssid = connectionInfo == null ? null : connectionInfo.getSSID();
            if (ssid != null && !ssid.equals("<unknown ssid>")) {
                return ssid.replace("\"", "");
            }
            return null;
        } catch (Exception unused) {
            return null;
        }
    }

    View devicesPage() {
        FrameLayout frameLayout = new FrameLayout(this);
        LinearLayout col = col();
        col.addView(title("Devices"));
        LinearLayout card = UI.card(this);
        this.devCount = UI.text(this, "0", 44.0f, true, UI.accent);
        TextView text = UI.text(this, "devices online", 13.0f, false, UI.fg2());
        this.devNet = UI.text(this, "", 14.0f, false, UI.fg());
        this.scanBtn = UI.button(this, "Scan network", new View.OnClickListener() { // from class: com.jo0sef.netscope.MainActivity$$ExternalSyntheticLambda2
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MainActivity.this.m2lambda$devicesPage$4$comjo0sefnetscopeMainActivity(view);
            }
        });
        ProgressBar progressBar = new ProgressBar(this, null, 16842872);
        this.prog = progressBar;
        progressBar.setMax(100);
        this.prog.setVisibility(4);
        this.prog.getProgressDrawable().setColorFilter(UI.accent, PorterDuff.Mode.SRC_IN);
        LinearLayout linearLayout = new LinearLayout(this);
        linearLayout.setOrientation(0);
        linearLayout.setGravity(80);
        linearLayout.addView(this.devCount);
        linearLayout.addView(text, UI.lp(-2, -2, 8, 0, 8, 8));
        card.addView(linearLayout);
        card.addView(this.devNet, UI.lp(-1, -2, 0, 2, 0, 0));
        card.addView(this.scanBtn, UI.lp(-1, UI.dp(48.0f) / ((int) UI.dens) > 0 ? UI.dp(48.0f) : 140, 0, 12, 0, 0));
        card.addView(this.prog, UI.lp(-1, UI.dp(6.0f), 0, 8, 0, 0));
        col.addView(card);
        UI.Seg seg = new UI.Seg(this, new String[]{"All", "New", "Slow"}, 0, true, new UI.Seg.OnSel() { // from class: com.jo0sef.netscope.MainActivity$$ExternalSyntheticLambda3
            @Override // com.jo0sef.netscope.UI.Seg.OnSel
            public final void sel(int i) {
                MainActivity.this.m3lambda$devicesPage$5$comjo0sefnetscopeMainActivity(i);
            }
        });
        this.filter = seg;
        col.addView(seg, UI.lp(-1, -2, 0, 12, 0, 6));
        LinearLayout col2 = col();
        this.devList = col2;
        col.addView(col2);
        frameLayout.addView(scroll(col));
        TextView text2 = UI.text(this, "⇪", 22.0f, true, UI.accent);
        text2.setPadding(UI.dp(14.0f), UI.dp(10.0f), UI.dp(14.0f), UI.dp(10.0f));
        text2.setOnClickListener(new View.OnClickListener() { // from class: com.jo0sef.netscope.MainActivity$$ExternalSyntheticLambda4
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MainActivity.this.m4lambda$devicesPage$6$comjo0sefnetscopeMainActivity(view);
            }
        });
        FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(-2, -2, 8388661);
        layoutParams.topMargin = UI.dp(10.0f);
        layoutParams.setMarginEnd(UI.dp(8.0f));
        frameLayout.addView(text2, layoutParams);
        updateNet();
        return frameLayout;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$devicesPage$4$com-jo0sef-netscope-MainActivity  reason: not valid java name */
    public /* synthetic */ void m2lambda$devicesPage$4$comjo0sefnetscopeMainActivity(View view) {
        startScan();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$devicesPage$5$com-jo0sef-netscope-MainActivity  reason: not valid java name */
    public /* synthetic */ void m3lambda$devicesPage$5$comjo0sefnetscopeMainActivity(int i) {
        rebuildList();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$devicesPage$6$com-jo0sef-netscope-MainActivity  reason: not valid java name */
    public /* synthetic */ void m4lambda$devicesPage$6$comjo0sefnetscopeMainActivity(View view) {
        shareDevices();
    }

    void updateNet() {
        String str;
        if (this.devNet == null) {
            return;
        }
        long[] localNet = Net.localNet();
        String ssid = ssid();
        if (localNet == null) {
            this.devNet.setText(I18n.t("Not connected to Wi-Fi"));
            return;
        }
        TextView textView = this.devNet;
        StringBuilder sb = new StringBuilder();
        sb.append(I18n.t("Wi-Fi"));
        if (ssid != null) {
            str = " " + ssid;
        } else {
            str = "";
        }
        sb.append(str);
        sb.append("  ·  ");
        sb.append(I18n.t("My IP "));
        sb.append(Net.ipString(localNet[0]));
        sb.append("/");
        sb.append(localNet[1]);
        textView.setText(sb.toString());
    }

    void shareDevices() {
        String str;
        StringBuilder sb = new StringBuilder("NetScope scan: " + this.devices.size() + " devices\n\n");
        Iterator<Net.Dev> it = this.devices.iterator();
        while (it.hasNext()) {
            Net.Dev next = it.next();
            sb.append(next.ipStr());
            sb.append("  |  ");
            sb.append(next.title(this));
            sb.append("  |  ");
            sb.append(I18n.t(next.kind()));
            String str2 = "";
            if (next.mac != null) {
                str = "  |  " + next.mac;
            } else {
                str = "";
            }
            sb.append(str);
            if (next.ping >= 0.0d) {
                str2 = "  |  " + Math.round(next.ping) + " ms";
            }
            sb.append(str2);
            sb.append("\n");
        }
        share(sb.toString());
    }

    void startScan() {
        if (this.scanning) {
            return;
        }
        updateNet();
        this.scanning = true;
        this.devices.clear();
        rebuildList();
        this.devCount.setText("0");
        this.scanBtn.setText(I18n.t("Scanning…"));
        this.scanBtn.setAlpha(0.6f);
        this.prog.setProgress(0);
        this.prog.setVisibility(0);
        Net.Bonjour bonjour = this.bonjour;
        if (bonjour != null) {
            bonjour.stop();
        }
        Net.Bonjour bonjour2 = new Net.Bonjour();
        this.bonjour = bonjour2;
        bonjour2.start(this);
        Net.scan(this, this.bonjour, new AnonymousClass1(new HashSet(this.prefs.getStringSet("knownIPs", new HashSet()))));
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: com.jo0sef.netscope.MainActivity$1  reason: invalid class name */
    /* loaded from: classes.dex */
    public class AnonymousClass1 implements Net.Listener {
        final /* synthetic */ Set val$known;

        AnonymousClass1(Set set) {
            this.val$known = set;
        }

        /* JADX INFO: Access modifiers changed from: package-private */
        /* renamed from: lambda$progress$0$com-jo0sef-netscope-MainActivity$1  reason: not valid java name */
        public /* synthetic */ void m31lambda$progress$0$comjo0sefnetscopeMainActivity$1(float f) {
            MainActivity.this.prog.setProgress((int) (f * 100.0f));
        }

        @Override // com.jo0sef.netscope.Net.Listener
        public void progress(final float f) {
            MainActivity.this.main.post(new Runnable() { // from class: com.jo0sef.netscope.MainActivity$1$$ExternalSyntheticLambda0
                @Override // java.lang.Runnable
                public final void run() {
                    MainActivity.AnonymousClass1.this.m31lambda$progress$0$comjo0sefnetscopeMainActivity$1(f);
                }
            });
        }

        @Override // com.jo0sef.netscope.Net.Listener
        public void device(final Net.Dev dev) {
            Handler handler = MainActivity.this.main;
            final Set set = this.val$known;
            handler.post(new Runnable() { // from class: com.jo0sef.netscope.MainActivity$1$$ExternalSyntheticLambda1
                @Override // java.lang.Runnable
                public final void run() {
                    MainActivity.AnonymousClass1.this.m29lambda$device$2$comjo0sefnetscopeMainActivity$1(dev, set);
                }
            });
        }

        /* JADX INFO: Access modifiers changed from: package-private */
        /* renamed from: lambda$device$2$com-jo0sef-netscope-MainActivity$1  reason: not valid java name */
        public /* synthetic */ void m29lambda$device$2$comjo0sefnetscopeMainActivity$1(Net.Dev dev, Set set) {
            dev.isNew = (set.isEmpty() || set.contains(dev.ipStr()) || dev.me) ? false : true;
            MainActivity.this.devices.add(dev);
            Collections.sort(MainActivity.this.devices, new Comparator() { // from class: com.jo0sef.netscope.MainActivity$1$$ExternalSyntheticLambda2
                @Override // java.util.Comparator
                public final int compare(Object obj, Object obj2) {
                    int compare;
                    compare = Long.compare(((Net.Dev) obj).ip, ((Net.Dev) obj2).ip);
                    return compare;
                }
            });
            MainActivity.this.devCount.setText(String.valueOf(MainActivity.this.devices.size()));
            long uptimeMillis = SystemClock.uptimeMillis();
            if (uptimeMillis - MainActivity.this.lastRebuild > 400) {
                MainActivity.this.lastRebuild = uptimeMillis;
                MainActivity.this.rebuildList();
            }
        }

        @Override // com.jo0sef.netscope.Net.Listener
        public void done(final List<Net.Dev> list) {
            MainActivity.this.main.post(new Runnable() { // from class: com.jo0sef.netscope.MainActivity$1$$ExternalSyntheticLambda3
                @Override // java.lang.Runnable
                public final void run() {
                    MainActivity.AnonymousClass1.this.m30lambda$done$3$comjo0sefnetscopeMainActivity$1(list);
                }
            });
        }

        /* JADX INFO: Access modifiers changed from: package-private */
        /* renamed from: lambda$done$3$com-jo0sef-netscope-MainActivity$1  reason: not valid java name */
        public /* synthetic */ void m30lambda$done$3$comjo0sefnetscopeMainActivity$1(List list) {
            HashMap hashMap = new HashMap();
            Iterator<Net.Dev> it = MainActivity.this.devices.iterator();
            while (it.hasNext()) {
                Net.Dev next = it.next();
                hashMap.put(Long.valueOf(next.ip), Boolean.valueOf(next.isNew));
            }
            MainActivity.this.devices.clear();
            MainActivity.this.devices.addAll(list);
            HashSet hashSet = new HashSet();
            Iterator<Net.Dev> it2 = MainActivity.this.devices.iterator();
            while (true) {
                boolean z = false;
                if (!it2.hasNext()) {
                    break;
                }
                Net.Dev next2 = it2.next();
                Boolean bool = (Boolean) hashMap.get(Long.valueOf(next2.ip));
                if (bool != null && bool.booleanValue()) {
                    z = true;
                }
                next2.isNew = z;
                hashSet.add(next2.ipStr());
            }
            MainActivity.this.prefs.edit().putStringSet("knownIPs", hashSet).apply();
            MainActivity.this.devCount.setText(String.valueOf(MainActivity.this.devices.size()));
            if (MainActivity.this.bonjour != null) {
                MainActivity.this.bonjour.stop();
                MainActivity.this.bonjour = null;
            }
            MainActivity.this.scanning = false;
            MainActivity.this.scanBtn.setText(I18n.t("Scan again"));
            MainActivity.this.scanBtn.setAlpha(1.0f);
            MainActivity.this.prog.setVisibility(4);
            MainActivity.this.rebuildList();
            try {
                MainActivity.this.devList.performHapticFeedback(16);
            } catch (Throwable unused) {
            }
        }
    }

    void rebuildList() {
        LinearLayout linearLayout = this.devList;
        if (linearLayout == null) {
            return;
        }
        linearLayout.removeAllViews();
        Iterator<Net.Dev> it = this.devices.iterator();
        while (it.hasNext()) {
            Net.Dev next = it.next();
            if (this.filter.sel != 1 || next.isNew) {
                if (this.filter.sel != 2 || next.ping > 100.0d) {
                    this.devList.addView(deviceRow(next), UI.lp(-1, -2, 0, 5, 0, 5));
                }
            }
        }
    }

    View deviceRow(final Net.Dev dev) {
        String t;
        String str;
        String str2;
        LinearLayout card = UI.card(this);
        card.setOrientation(0);
        card.setGravity(16);
        card.addView(UI.text(this, dev.icon().length() == 0 ? "📱" : dev.icon(), 26.0f, false, UI.accent), UI.lp(UI.dp(36.0f) / 1, -2, 0, 0, 12, 0));
        LinearLayout col = col();
        col.addView(UI.text(this, dev.title(this), 17.0f, true, UI.fg()));
        String str3 = dev.ipStr() + "  ·  " + I18n.t(dev.kind());
        if (dev.vendor != null && !dev.randomMac() && !dev.title(this).equals(dev.vendor)) {
            str3 = str3 + "  ·  " + dev.vendor;
        }
        col.addView(UI.text(this, str3, 13.0f, false, UI.fg2()));
        if (dev.mac != null) {
            t = "MAC: " + dev.mac;
        } else {
            t = Updater.t("MAC: unavailable", "MAC: غير متاح");
        }
        col.addView(UI.text(this, t, 12.0f, false, dev.mac != null ? UI.fg() : UI.fg3()));
        card.addView(col, new LinearLayout.LayoutParams(0, -2, 1.0f));
        LinearLayout col2 = col();
        col2.setGravity(8388613);
        if (dev.ping >= 0.0d) {
            str = Math.round(dev.ping) + " ms";
        } else {
            str = "";
        }
        col2.addView(UI.text(this, str, 13.0f, false, UI.fg2()));
        int i = UI.accent;
        if (dev.me) {
            str2 = "YOU";
        } else if (dev.kind().equals("Router")) {
            str2 = "ROUTER";
            i = -24822;
        } else if (dev.isNew) {
            str2 = "NEW";
            i = -13577896;
        } else {
            str2 = null;
        }
        if (str2 != null) {
            TextView text = UI.text(this, str2, 10.0f, true, -1);
            text.setBackground(UI.round(i, 0, 8.0f));
            text.setPadding(UI.dp(8.0f), UI.dp(2.0f), UI.dp(8.0f), UI.dp(2.0f));
            col2.addView(text, UI.lp(-2, -2, 0, 4, 0, 0));
        }
        card.addView(col2);
        card.setOnClickListener(new View.OnClickListener() { // from class: com.jo0sef.netscope.MainActivity$$ExternalSyntheticLambda11
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MainActivity.this.m1lambda$deviceRow$7$comjo0sefnetscopeMainActivity(dev, view);
            }
        });
        return card;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$deviceRow$7$com-jo0sef-netscope-MainActivity  reason: not valid java name */
    public /* synthetic */ void m1lambda$deviceRow$7$comjo0sefnetscopeMainActivity(Net.Dev dev, View view) {
        openDevice(dev);
    }

    void openDevice(final Net.Dev dev) {
        LinearLayout col = col();
        TextView text = UI.text(this, "‹ " + I18n.t("Back"), 17.0f, true, UI.accent);
        text.setPadding(UI.dp(4.0f), UI.dp(8.0f), UI.dp(8.0f), UI.dp(8.0f));
        text.setOnClickListener(new View.OnClickListener() { // from class: com.jo0sef.netscope.MainActivity$$ExternalSyntheticLambda15
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MainActivity.this.m9lambda$openDevice$8$comjo0sefnetscopeMainActivity(view);
            }
        });
        col.addView(text);
        col.addView(title(dev.title(this)));
        LinearLayout card = UI.card(this);
        card.addView(UI.text(this, dev.icon() + "  " + I18n.t(dev.kind()), 20.0f, true, UI.fg()));
        card.addView(UI.text(this, dev.ipStr(), 15.0f, false, UI.fg2()));
        if (dev.mac != null) {
            card.addView(UI.text(this, I18n.t("MAC: ") + dev.mac, 14.0f, false, UI.fg()), UI.lp(-2, -2, 0, 8, 0, 0));
            if (dev.randomMac()) {
                card.addView(UI.text(this, "Private (random) MAC", 13.0f, false, UI.fg2()));
            } else if (dev.vendor != null) {
                card.addView(UI.text(this, I18n.t("Vendor: ") + dev.vendor, 14.0f, false, UI.fg()));
            }
        } else if (!dev.me) {
            card.addView(UI.text(this, Updater.t("MAC: unavailable. Android 10 and newer hides other devices' MAC addresses from apps.", "MAC: غير متاح. أندرويد 10 وأحدث بيمنع التطبيقات من قراءة MAC الأجهزة التانية."), 12.0f, false, UI.fg3()), UI.lp(-2, -2, 0, 8, 0, 0));
        }
        StringBuilder sb = new StringBuilder();
        for (Integer num : dev.ports) {
            int intValue = num.intValue();
            if (sb.length() > 0) {
                sb.append(", ");
            }
            sb.append(intValue);
            sb.append(" (");
            sb.append(Net.PORT_NAMES.containsKey(Integer.valueOf(intValue)) ? Net.PORT_NAMES.get(Integer.valueOf(intValue)) : "?");
            sb.append(")");
        }
        card.addView(UI.text(this, sb.length() > 0 ? I18n.t("Open ports: ") + ((Object) sb) : I18n.t("No open ports found in quick scan"), 13.0f, false, UI.fg2()), UI.lp(-2, -2, 0, 8, 0, 0));
        col.addView(card);
        final TextView text2 = UI.text(this, I18n.t("Tap Ping or Port scan."), 13.0f, false, UI.fg());
        text2.setTypeface(Typeface.MONOSPACE);
        text2.setLayoutDirection(0);
        text2.setTextAlignment(5);
        LinearLayout linearLayout = new LinearLayout(this);
        LinearLayout linearLayout2 = new LinearLayout(this);
        TextView button = UI.button(this, "Ping", new View.OnClickListener() { // from class: com.jo0sef.netscope.MainActivity$$ExternalSyntheticLambda16
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MainActivity.this.m10lambda$openDevice$9$comjo0sefnetscopeMainActivity(text2, dev, view);
            }
        });
        TextView button2 = UI.button(this, "Port scan", new View.OnClickListener() { // from class: com.jo0sef.netscope.MainActivity$$ExternalSyntheticLambda17
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MainActivity.this.m6lambda$openDevice$12$comjo0sefnetscopeMainActivity(text2, dev, view);
            }
        });
        TextView button3 = UI.button(this, "Rename", new View.OnClickListener() { // from class: com.jo0sef.netscope.MainActivity$$ExternalSyntheticLambda18
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MainActivity.this.m7lambda$openDevice$13$comjo0sefnetscopeMainActivity(dev, view);
            }
        });
        TextView button4 = UI.button(this, "Copy IP", new View.OnClickListener() { // from class: com.jo0sef.netscope.MainActivity$$ExternalSyntheticLambda19
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MainActivity.this.m8lambda$openDevice$14$comjo0sefnetscopeMainActivity(dev, view);
            }
        });
        linearLayout.addView(button, UI.lp(0, UI.dp(46.0f), 0, 0, 5, 0));
        ((LinearLayout.LayoutParams) button.getLayoutParams()).weight = 1.0f;
        linearLayout.addView(button2, UI.lp(0, UI.dp(46.0f), 5, 0, 0, 0));
        ((LinearLayout.LayoutParams) button2.getLayoutParams()).weight = 1.0f;
        linearLayout2.addView(button3, UI.lp(0, UI.dp(46.0f), 0, 0, 5, 0));
        ((LinearLayout.LayoutParams) button3.getLayoutParams()).weight = 1.0f;
        linearLayout2.addView(button4, UI.lp(0, UI.dp(46.0f), 5, 0, 0, 0));
        ((LinearLayout.LayoutParams) button4.getLayoutParams()).weight = 1.0f;
        col.addView(linearLayout, UI.lp(-1, -2, 0, 12, 0, 0));
        col.addView(linearLayout2, UI.lp(-1, -2, 0, 10, 0, 0));
        LinearLayout card2 = UI.card(this);
        card2.addView(text2);
        col.addView(card2, UI.lp(-1, -2, 0, 12, 0, 0));
        pushPage(scroll(col));
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$openDevice$8$com-jo0sef-netscope-MainActivity  reason: not valid java name */
    public /* synthetic */ void m9lambda$openDevice$8$comjo0sefnetscopeMainActivity(View view) {
        popPage();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$openDevice$9$com-jo0sef-netscope-MainActivity  reason: not valid java name */
    public /* synthetic */ void m10lambda$openDevice$9$comjo0sefnetscopeMainActivity(TextView textView, Net.Dev dev, View view) {
        textView.setText("PING " + dev.ipStr() + "\n");
        streamPing(dev.ipStr(), 8, textView);
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$openDevice$12$com-jo0sef-netscope-MainActivity  reason: not valid java name */
    public /* synthetic */ void m6lambda$openDevice$12$comjo0sefnetscopeMainActivity(final TextView textView, final Net.Dev dev, View view) {
        textView.setText(I18n.t("Scanning common ports…") + "\n");
        new Thread(new Runnable() { // from class: com.jo0sef.netscope.MainActivity$$ExternalSyntheticLambda12
            @Override // java.lang.Runnable
            public final void run() {
                MainActivity.this.m5lambda$openDevice$11$comjo0sefnetscopeMainActivity(dev, textView);
            }
        }).start();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$openDevice$11$com-jo0sef-netscope-MainActivity  reason: not valid java name */
    public /* synthetic */ void m5lambda$openDevice$11$comjo0sefnetscopeMainActivity(final Net.Dev dev, final TextView textView) {
        final List<Integer> portScan = Net.portScan(dev.ip, Net.PORT_NAMES.keySet(), 1500);
        this.main.post(new Runnable() { // from class: com.jo0sef.netscope.MainActivity$$ExternalSyntheticLambda31
            @Override // java.lang.Runnable
            public final void run() {
                MainActivity.lambda$openDevice$10(portScan, textView, dev);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static /* synthetic */ void lambda$openDevice$10(List list, TextView textView, Net.Dev dev) {
        StringBuilder sb = new StringBuilder();
        Iterator it = list.iterator();
        while (it.hasNext()) {
            int intValue = ((Integer) it.next()).intValue();
            sb.append(String.format(Locale.US, "%-6d open   %s\n", Integer.valueOf(intValue), Net.PORT_NAMES.get(Integer.valueOf(intValue))));
        }
        textView.setText(list.isEmpty() ? I18n.t("No open ports found.") : sb.toString());
        dev.ports = list;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$openDevice$13$com-jo0sef-netscope-MainActivity  reason: not valid java name */
    public /* synthetic */ void m7lambda$openDevice$13$comjo0sefnetscopeMainActivity(Net.Dev dev, View view) {
        rename(dev);
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$openDevice$14$com-jo0sef-netscope-MainActivity  reason: not valid java name */
    public /* synthetic */ void m8lambda$openDevice$14$comjo0sefnetscopeMainActivity(Net.Dev dev, View view) {
        copy(dev.ipStr());
        toast("IP copied.");
    }

    void rename(final Net.Dev dev) {
        final EditText editText = new EditText(this);
        SharedPreferences sharedPreferences = this.prefs;
        editText.setText(sharedPreferences.getString("nick_" + dev.ipStr(), ""));
        editText.setHint(dev.title(this));
        new AlertDialog.Builder(this).setTitle(I18n.t("Rename device")).setView(editText).setNegativeButton(I18n.t("Cancel"), (DialogInterface.OnClickListener) null).setPositiveButton(I18n.t("Save"), new DialogInterface.OnClickListener() { // from class: com.jo0sef.netscope.MainActivity$$ExternalSyntheticLambda21
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                MainActivity.this.m12lambda$rename$15$comjo0sefnetscopeMainActivity(editText, dev, dialogInterface, i);
            }
        }).show();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$rename$15$com-jo0sef-netscope-MainActivity  reason: not valid java name */
    public /* synthetic */ void m12lambda$rename$15$comjo0sefnetscopeMainActivity(EditText editText, Net.Dev dev, DialogInterface dialogInterface, int i) {
        String trim = editText.getText().toString().trim();
        SharedPreferences.Editor edit = this.prefs.edit();
        if (trim.length() > 0) {
            edit.putString("nick_" + dev.ipStr(), trim);
        } else {
            edit.remove("nick_" + dev.ipStr());
        }
        edit.apply();
        rebuildList();
    }

    void streamPing(final String str, final int i, final TextView textView) {
        new Thread(new Runnable() { // from class: com.jo0sef.netscope.MainActivity$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                MainActivity.this.m25lambda$streamPing$18$comjo0sefnetscopeMainActivity(i, str, textView);
            }
        }).start();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$streamPing$18$com-jo0sef-netscope-MainActivity  reason: not valid java name */
    public /* synthetic */ void m25lambda$streamPing$18$comjo0sefnetscopeMainActivity(int i, String str, final TextView textView) {
        try {
            Process start = new ProcessBuilder("ping", "-c", String.valueOf(i), "-W", "2", str).redirectErrorStream(true).start();
            BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(start.getInputStream()));
            while (true) {
                final String readLine = bufferedReader.readLine();
                if (readLine == null) {
                    start.waitFor();
                    return;
                }
                this.main.post(new Runnable() { // from class: com.jo0sef.netscope.MainActivity$$ExternalSyntheticLambda34
                    @Override // java.lang.Runnable
                    public final void run() {
                        textView.append(readLine + "\n");
                    }
                });
            }
        } catch (Exception e) {
            this.main.post(new Runnable() { // from class: com.jo0sef.netscope.MainActivity$$ExternalSyntheticLambda35
                @Override // java.lang.Runnable
                public final void run() {
                    TextView textView2 = textView;
                    Exception exc = e;
                    textView2.append(String.valueOf(exc.getMessage()) + "\n");
                }
            });
        }
    }

    View speedPage() {
        FrameLayout frameLayout = new FrameLayout(this);
        LinearLayout col = col();
        col.addView(title("Speed Test"));
        LinearLayout card = UI.card(this);
        UI.Gauge gauge = new UI.Gauge(this);
        this.gauge = gauge;
        gauge.set(0.0d, "Ready");
        card.addView(this.gauge, new LinearLayout.LayoutParams(-1, UI.dp(250.0f)));
        col.addView(card);
        TextView button = UI.button(this, "Start test", new View.OnClickListener() { // from class: com.jo0sef.netscope.MainActivity$$ExternalSyntheticLambda32
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MainActivity.this.m23lambda$speedPage$19$comjo0sefnetscopeMainActivity(view);
            }
        });
        this.speedBtn = button;
        col.addView(button, UI.lp(-1, UI.dp(50.0f), 0, 14, 0, 0));
        this.sPing = stat();
        this.sJit = stat();
        this.sDl = stat();
        this.sUl = stat();
        col.addView(statRow("PING (ms)", this.sPing, "JITTER (ms)", this.sJit), UI.lp(-1, -2, 0, 14, 0, 0));
        col.addView(statRow("DOWNLOAD (Mbps)", this.sDl, "UPLOAD (Mbps)", this.sUl), UI.lp(-1, -2, 0, 12, 0, 0));
        LinearLayout card2 = UI.card(this);
        card2.addView(UI.text(this, "History", 16.0f, true, UI.fg()));
        TextView text = UI.text(this, "", 13.0f, false, UI.fg2());
        this.hist = text;
        card2.addView(text, UI.lp(-1, -2, 0, 8, 0, 0));
        col.addView(card2, UI.lp(-1, -2, 0, 12, 0, 0));
        showHistory();
        frameLayout.addView(scroll(col));
        TextView text2 = UI.text(this, "⇪", 22.0f, true, UI.accent);
        text2.setPadding(UI.dp(14.0f), UI.dp(10.0f), UI.dp(14.0f), UI.dp(10.0f));
        text2.setOnClickListener(new View.OnClickListener() { // from class: com.jo0sef.netscope.MainActivity$$ExternalSyntheticLambda33
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MainActivity.this.m24lambda$speedPage$20$comjo0sefnetscopeMainActivity(view);
            }
        });
        FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(-2, -2, 8388661);
        layoutParams.topMargin = UI.dp(10.0f);
        layoutParams.setMarginEnd(UI.dp(8.0f));
        frameLayout.addView(text2, layoutParams);
        return frameLayout;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$speedPage$19$com-jo0sef-netscope-MainActivity  reason: not valid java name */
    public /* synthetic */ void m23lambda$speedPage$19$comjo0sefnetscopeMainActivity(View view) {
        startSpeed();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$speedPage$20$com-jo0sef-netscope-MainActivity  reason: not valid java name */
    public /* synthetic */ void m24lambda$speedPage$20$comjo0sefnetscopeMainActivity(View view) {
        shareResult();
    }

    TextView stat() {
        return UI.text(this, "—", 22.0f, true, UI.fg());
    }

    View statRow(String str, TextView textView, String str2, TextView textView2) {
        LinearLayout linearLayout = new LinearLayout(this);
        int i = 0;
        while (i < 2) {
            LinearLayout card = UI.card(this);
            card.addView(UI.text(this, i == 0 ? str : str2, 12.0f, true, UI.fg2()));
            card.addView(i == 0 ? textView : textView2);
            linearLayout.addView(card, UI.lp(0, -2, i == 0 ? 0 : 6, 0, i == 0 ? 6 : 0, 0));
            ((LinearLayout.LayoutParams) card.getLayoutParams()).weight = 1.0f;
            i++;
        }
        return linearLayout;
    }

    void startSpeed() {
        Speed speed = this.speed;
        if (speed == null || !speed.running) {
            this.sPing.setText("—");
            this.sJit.setText("—");
            this.sDl.setText("—");
            this.sUl.setText("—");
            this.gauge.set(0.0d, "Ready");
            this.speedBtn.setText(I18n.t("Testing…"));
            this.speedBtn.setAlpha(0.5f);
            getWindow().addFlags(128);
            final String[] strArr = {"Ping"};
            Speed speed2 = new Speed(new Speed.CB() { // from class: com.jo0sef.netscope.MainActivity.2
                @Override // com.jo0sef.netscope.Speed.CB
                public void phase(String str) {
                    strArr[0] = str;
                    MainActivity.this.gauge.set(0.0d, str.equals("Ping") ? "Measuring latency…" : str.equals("Download") ? "Download  Mbps" : "Upload  Mbps");
                    if (str.equals("Download") && MainActivity.this.speed.res.ping >= 0.0d) {
                        MainActivity.this.sPing.setText(String.valueOf(Math.round(MainActivity.this.speed.res.ping)));
                        MainActivity.this.sJit.setText(String.format(Locale.US, "%.1f", Double.valueOf(MainActivity.this.speed.res.jitter)));
                    }
                    if (!str.equals("Upload") || MainActivity.this.speed.res.down <= 0.0d) {
                        return;
                    }
                    MainActivity.this.sDl.setText(String.format(Locale.US, "%.1f", Double.valueOf(MainActivity.this.speed.res.down)));
                }

                @Override // com.jo0sef.netscope.Speed.CB
                public void live(double d) {
                    if (strArr[0].equals("Ping")) {
                        return;
                    }
                    MainActivity.this.gauge.set(d, strArr[0].equals("Download") ? "Download  Mbps" : "Upload  Mbps");
                }

                @Override // com.jo0sef.netscope.Speed.CB
                public void done(Speed.Result result) {
                    String str;
                    MainActivity.this.getWindow().clearFlags(128);
                    if (result.ping >= 0.0d) {
                        MainActivity.this.sPing.setText(String.valueOf(Math.round(result.ping)));
                        MainActivity.this.sJit.setText(String.format(Locale.US, "%.1f", Double.valueOf(result.jitter)));
                    }
                    MainActivity.this.sDl.setText(result.down > 0.0d ? String.format(Locale.US, "%.1f", Double.valueOf(result.down)) : "—");
                    MainActivity.this.sUl.setText(result.up > 0.0d ? String.format(Locale.US, "%.1f", Double.valueOf(result.up)) : "—");
                    UI.Gauge gauge = MainActivity.this.gauge;
                    double d = result.down;
                    if (result.err != null) {
                        str = MainActivity.this.tr(result.err);
                    } else if (result.server != null) {
                        str = I18n.t("Done") + " · " + result.server;
                    } else {
                        str = "Done";
                    }
                    gauge.set(d, str);
                    MainActivity.this.speedBtn.setText(I18n.t("Test again"));
                    MainActivity.this.speedBtn.setAlpha(1.0f);
                    try {
                        JSONArray jSONArray = new JSONArray(MainActivity.this.prefs.getString("speedHistory", "[]"));
                        JSONObject jSONObject = new JSONObject();
                        jSONObject.put("ts", result.ts);
                        jSONObject.put("down", result.down);
                        jSONObject.put("up", result.up);
                        jSONObject.put("ping", result.ping);
                        jSONObject.put("jitter", result.jitter);
                        JSONArray jSONArray2 = new JSONArray();
                        jSONArray2.put(jSONObject);
                        for (int i = 0; i < Math.min(7, jSONArray.length()); i++) {
                            jSONArray2.put(jSONArray.get(i));
                        }
                        MainActivity.this.prefs.edit().putString("speedHistory", jSONArray2.toString()).apply();
                    } catch (Exception unused) {
                    }
                    MainActivity.this.showHistory();
                }
            });
            this.speed = speed2;
            speed2.start();
        }
    }

    String tr(String str) {
        if (I18n.ar) {
            String[] strArr = {"Download failed: ", "Upload failed: ", "no server reachable"};
            for (int i = 0; i < 3; i++) {
                String str2 = strArr[i];
                str = str.replace(str2, I18n.t(str2));
            }
            return str;
        }
        return str;
    }

    void showHistory() {
        try {
            JSONArray jSONArray = new JSONArray(this.prefs.getString("speedHistory", "[]"));
            if (jSONArray.length() == 0) {
                this.hist.setText(I18n.t("No tests yet."));
                return;
            }
            SimpleDateFormat simpleDateFormat = new SimpleDateFormat("d MMM HH:mm", Locale.US);
            StringBuilder sb = new StringBuilder();
            for (int i = 0; i < jSONArray.length(); i++) {
                JSONObject jSONObject = jSONArray.getJSONObject(i);
                sb.append(String.format(Locale.US, "%s   ↓ %.1f   ↑ %.1f   %.0f ms\n", simpleDateFormat.format(new Date(jSONObject.getLong("ts"))), Double.valueOf(jSONObject.getDouble("down")), Double.valueOf(jSONObject.getDouble("up")), Double.valueOf(jSONObject.getDouble("ping"))));
            }
            this.hist.setText(sb.toString().trim());
            this.hist.setLayoutDirection(0);
        } catch (Exception unused) {
            this.hist.setText(I18n.t("No tests yet."));
        }
    }

    void shareResult() {
        try {
            JSONArray jSONArray = new JSONArray(this.prefs.getString("speedHistory", "[]"));
            if (jSONArray.length() == 0) {
                return;
            }
            JSONObject jSONObject = jSONArray.getJSONObject(0);
            share(String.format(Locale.US, "NetScope speed test\nDownload: %.1f Mbps\nUpload: %.1f Mbps\nPing: %.0f ms  Jitter: %.1f ms", Double.valueOf(jSONObject.getDouble("down")), Double.valueOf(jSONObject.getDouble("up")), Double.valueOf(jSONObject.getDouble("ping")), Double.valueOf(jSONObject.getDouble("jitter"))));
        } catch (Exception unused) {
        }
    }

    View toolsPage() {
        LinearLayout col = col();
        col.addView(title("Tools"));
        LinearLayout card = UI.card(this);
        final EditText editText = new EditText(this);
        editText.setHint(I18n.t("Host or IP  (e.g. google.com)"));
        editText.setHintTextColor(UI.fg3());
        editText.setTextColor(UI.fg());
        editText.setSingleLine(true);
        editText.setInputType(17);
        editText.setLayoutDirection(0);
        editText.setBackground(null);
        card.addView(editText);
        col.addView(card);
        final TextView text = UI.text(this, "Network tools. Enter a host, then pick a tool.", 13.0f, false, UI.fg());
        text.setTypeface(Typeface.MONOSPACE);
        text.setLayoutDirection(0);
        text.setTextAlignment(5);
        LinearLayout linearLayout = new LinearLayout(this);
        String[] strArr = {"Ping", "DNS", "Ports", "Trace"};
        final int i = 0;
        while (i < 4) {
            TextView button = UI.button(this, strArr[i], new View.OnClickListener() { // from class: com.jo0sef.netscope.MainActivity$$ExternalSyntheticLambda8
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    MainActivity.this.m27lambda$toolsPage$21$comjo0sefnetscopeMainActivity(i, editText, text, view);
                }
            });
            linearLayout.addView(button, UI.lp(0, UI.dp(46.0f), i == 0 ? 0 : 4, 0, i == 3 ? 0 : 4, 0));
            ((LinearLayout.LayoutParams) button.getLayoutParams()).weight = 1.0f;
            button.setTextSize(14.0f);
            i++;
        }
        col.addView(linearLayout, UI.lp(-1, -2, 0, 12, 0, 0));
        col.addView(UI.button(this, "My public IP", new View.OnClickListener() { // from class: com.jo0sef.netscope.MainActivity$$ExternalSyntheticLambda9
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MainActivity.this.m28lambda$toolsPage$22$comjo0sefnetscopeMainActivity(text, view);
            }
        }), UI.lp(-1, UI.dp(46.0f), 0, 10, 0, 0));
        LinearLayout card2 = UI.card(this);
        card2.addView(text);
        col.addView(card2, UI.lp(-1, -2, 0, 12, 0, 0));
        return scroll(col);
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$toolsPage$21$com-jo0sef-netscope-MainActivity  reason: not valid java name */
    public /* synthetic */ void m27lambda$toolsPage$21$comjo0sefnetscopeMainActivity(int i, EditText editText, TextView textView, View view) {
        tool(i, editText.getText().toString().trim(), textView);
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$toolsPage$22$com-jo0sef-netscope-MainActivity  reason: not valid java name */
    public /* synthetic */ void m28lambda$toolsPage$22$comjo0sefnetscopeMainActivity(TextView textView, View view) {
        publicIp(textView);
    }

    void tool(final int i, final String str, final TextView textView) {
        if (str.isEmpty()) {
            textView.setText(I18n.t("Enter a host first."));
            return;
        }
        textView.setText("");
        new Thread(new Runnable() { // from class: com.jo0sef.netscope.MainActivity$$ExternalSyntheticLambda10
            @Override // java.lang.Runnable
            public final void run() {
                MainActivity.this.m26lambda$tool$23$comjo0sefnetscopeMainActivity(i, str, textView);
            }
        }).start();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$tool$23$com-jo0sef-netscope-MainActivity  reason: not valid java name */
    public /* synthetic */ void m26lambda$tool$23$comjo0sefnetscopeMainActivity(int i, String str, TextView textView) {
        InetAddress inetAddress;
        char c;
        String format;
        try {
            if (i == 0) {
                InetAddress byName = InetAddress.getByName(str);
                post(textView, "PING " + str + " (" + byName.getHostAddress() + ")\n");
                streamPingSync(byName.getHostAddress(), 6, textView);
                return;
            }
            char c2 = 2;
            if (i == 1) {
                long nanoTime = System.nanoTime();
                InetAddress[] allByName = InetAddress.getAllByName(str);
                post(textView, String.format(Locale.US, "DNS lookup %s  (%.0f ms)\n", str, Double.valueOf((System.nanoTime() - nanoTime) / 1000000.0d)));
                for (InetAddress inetAddress2 : allByName) {
                    StringBuilder sb = new StringBuilder();
                    sb.append("  ");
                    sb.append(inetAddress2 instanceof Inet4Address ? "A     " : "AAAA  ");
                    sb.append(inetAddress2.getHostAddress());
                    sb.append("\n");
                    post(textView, sb.toString());
                }
                return;
            }
            InetAddress[] allByName2 = InetAddress.getAllByName(str);
            int length = allByName2.length;
            int i2 = 0;
            while (true) {
                if (i2 >= length) {
                    inetAddress = null;
                    break;
                }
                inetAddress = allByName2[i2];
                if (inetAddress instanceof Inet4Address) {
                    break;
                }
                i2++;
            }
            if (inetAddress == null) {
                post(textView, I18n.t("Could not resolve host.") + "\n");
                return;
            }
            long ipLong = Net.ipLong(inetAddress.getHostAddress());
            if (i == 2) {
                post(textView, I18n.t("Scanning common ports…") + "\n");
                List<Integer> portScan = Net.portScan(ipLong, Net.PORT_NAMES.keySet(), 2000);
                post(textView, str + " (" + inetAddress.getHostAddress() + ")\n");
                for (Integer num : portScan) {
                    int intValue = num.intValue();
                    post(textView, String.format(Locale.US, "%-6d open   %s\n", Integer.valueOf(intValue), Net.PORT_NAMES.get(Integer.valueOf(intValue))));
                }
                if (portScan.isEmpty()) {
                    post(textView, I18n.t("No open ports found.") + "\n");
                    return;
                }
                return;
            }
            post(textView, "Traceroute to " + str + " (" + inetAddress.getHostAddress() + "), max 20 hops\n");
            int i3 = 1;
            while (i3 <= 20) {
                String[] strArr = new String[8];
                strArr[0] = "ping";
                strArr[1] = "-c";
                strArr[c2] = "1";
                strArr[3] = "-t";
                strArr[4] = String.valueOf(i3);
                strArr[5] = "-W";
                strArr[6] = "2";
                strArr[7] = inetAddress.getHostAddress();
                Process start = new ProcessBuilder(strArr).redirectErrorStream(true).start();
                BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(start.getInputStream()));
                double d = -1.0d;
                boolean z = false;
                String str2 = null;
                while (true) {
                    String readLine = bufferedReader.readLine();
                    if (readLine == null) {
                        break;
                    }
                    Matcher matcher = Pattern.compile("(?:[Ff]rom|bytes from)\\s+([0-9.]+)").matcher(readLine);
                    if (matcher.find()) {
                        str2 = matcher.group(1);
                    }
                    if (readLine.contains("bytes from")) {
                        z = true;
                    }
                    int indexOf = readLine.indexOf("time=");
                    if (indexOf >= 0) {
                        try {
                            d = Double.parseDouble(readLine.substring(indexOf + 5).trim().split(" ")[0]);
                        } catch (Exception unused) {
                        }
                    }
                }
                start.waitFor();
                if (str2 != null) {
                    Locale locale = Locale.US;
                    Object[] objArr = new Object[3];
                    objArr[0] = Integer.valueOf(i3);
                    objArr[1] = str2;
                    c = 2;
                    objArr[2] = d >= 0.0d ? Math.round(d) + " ms" : "";
                    format = String.format(locale, "%2d  %-16s %s\n", objArr);
                } else {
                    c = 2;
                    format = String.format(Locale.US, "%2d  *\n", Integer.valueOf(i3));
                }
                post(textView, format);
                if (z) {
                    break;
                }
                i3++;
                c2 = c;
            }
            post(textView, "\nDone.\n");
        } catch (UnknownHostException unused2) {
            post(textView, I18n.t("Could not resolve host.") + "\n");
        } catch (Exception e) {
            post(textView, String.valueOf(e.getMessage()) + "\n");
        }
    }

    void post(final TextView textView, final String str) {
        this.main.post(new Runnable() { // from class: com.jo0sef.netscope.MainActivity$$ExternalSyntheticLambda20
            @Override // java.lang.Runnable
            public final void run() {
                textView.append(str);
            }
        });
    }

    void streamPingSync(String str, int i, TextView textView) throws Exception {
        Process start = new ProcessBuilder("ping", "-c", String.valueOf(i), "-W", "2", str).redirectErrorStream(true).start();
        BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(start.getInputStream()));
        while (true) {
            String readLine = bufferedReader.readLine();
            if (readLine == null) {
                start.waitFor();
                return;
            }
            post(textView, readLine + "\n");
        }
    }

    void publicIp(final TextView textView) {
        textView.setText(I18n.t("Checking…") + "\n");
        new Thread(new Runnable() { // from class: com.jo0sef.netscope.MainActivity$$ExternalSyntheticLambda1
            @Override // java.lang.Runnable
            public final void run() {
                MainActivity.this.m11lambda$publicIp$27$comjo0sefnetscopeMainActivity(textView);
            }
        }).start();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$publicIp$27$com-jo0sef-netscope-MainActivity  reason: not valid java name */
    public /* synthetic */ void m11lambda$publicIp$27$comjo0sefnetscopeMainActivity(final TextView textView) {
        try {
            HttpURLConnection httpURLConnection = (HttpURLConnection) new URL("https://www.cloudflare.com/cdn-cgi/trace").openConnection();
            httpURLConnection.setConnectTimeout(5000);
            httpURLConnection.setReadTimeout(5000);
            BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(httpURLConnection.getInputStream()));
            StringBuilder sb = new StringBuilder();
            while (true) {
                String readLine = bufferedReader.readLine();
                if (readLine != null) {
                    if (readLine.startsWith("ip=")) {
                        sb.append("Public IP : ");
                        sb.append(readLine.substring(3));
                        sb.append("\n");
                    }
                    if (readLine.startsWith("loc=")) {
                        sb.append("Country   : ");
                        sb.append(readLine.substring(4));
                        sb.append("\n");
                    }
                    if (readLine.startsWith("colo=")) {
                        sb.append("Edge      : ");
                        sb.append(readLine.substring(5));
                        sb.append("\n");
                    }
                } else {
                    final String sb2 = sb.toString();
                    this.main.post(new Runnable() { // from class: com.jo0sef.netscope.MainActivity$$ExternalSyntheticLambda29
                        @Override // java.lang.Runnable
                        public final void run() {
                            textView.setText(sb2);
                        }
                    });
                    return;
                }
            }
        } catch (Exception unused) {
            this.main.post(new Runnable() { // from class: com.jo0sef.netscope.MainActivity$$ExternalSyntheticLambda30
                @Override // java.lang.Runnable
                public final void run() {
                    textView.setText(I18n.t("No internet connection.") + "\n");
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public void refreshUpdCard() {
        String t;
        if (this.updTitleV == null || this.updSubV == null) {
            return;
        }
        String string = this.prefs.getString("upd_new", "");
        boolean z = string.length() > 0 && Updater.newer(string, Updater.myVersion(this));
        TextView textView = this.updTitleV;
        if (z) {
            t = Updater.t("Update available: ", "تحديث متاح: ") + string;
        } else {
            t = Updater.t("App updates", "تحديثات التطبيق");
        }
        textView.setText(t);
        this.updTitleV.setTextColor(z ? UI.accent : UI.fg());
        this.updSubV.setText(Updater.t("Last check: ", "آخر فحص: ") + Updater.lastResult(this.prefs));
    }

    View settingsPage() {
        String t;
        String str;
        String str2;
        LinearLayout col = col();
        col.addView(title("Settings"));
        LinearLayout card = UI.card(this);
        card.addView(UI.text(this, "Appearance", 16.0f, true, UI.fg()));
        card.addView(new UI.Seg(this, new String[]{"Automatic", "Light", "Black"}, this.prefs.getInt("appearance", 2), true, new UI.Seg.OnSel() { // from class: com.jo0sef.netscope.MainActivity$$ExternalSyntheticLambda22
            @Override // com.jo0sef.netscope.UI.Seg.OnSel
            public final void sel(int i) {
                MainActivity.this.m16lambda$settingsPage$28$comjo0sefnetscopeMainActivity(i);
            }
        }), UI.lp(-1, -2, 0, 10, 0, 0));
        card.addView(UI.text(this, "Color theme", 16.0f, true, UI.fg()), UI.lp(-2, -2, 0, 20, 0, 0));
        LinearLayout linearLayout = new LinearLayout(this);
        linearLayout.setGravity(16);
        int i = this.prefs.getInt("accent", 0);
        final int i2 = 0;
        while (i2 < UI.ACCENTS.length) {
            View view = new View(this);
            GradientDrawable round = UI.round(UI.ACCENTS[i2], i2 == i ? UI.fg() : 0, 16.0f);
            round.setShape(1);
            round.setStroke(i2 == i ? UI.dp(3.0f) : 0, UI.fg());
            view.setBackground(round);
            view.setOnClickListener(new View.OnClickListener() { // from class: com.jo0sef.netscope.MainActivity$$ExternalSyntheticLambda23
                @Override // android.view.View.OnClickListener
                public final void onClick(View view2) {
                    MainActivity.this.m17lambda$settingsPage$29$comjo0sefnetscopeMainActivity(i2, view2);
                }
            });
            linearLayout.addView(view, UI.lp(0, UI.dp(30.0f), 0, 0, 0, 0));
            LinearLayout.LayoutParams layoutParams = (LinearLayout.LayoutParams) view.getLayoutParams();
            layoutParams.weight = 1.0f;
            layoutParams.setMargins(UI.dp(3.0f), 0, UI.dp(3.0f), 0);
            i2++;
        }
        card.addView(linearLayout, UI.lp(-1, UI.dp(34.0f), 0, 10, 0, 0));
        card.addView(UI.text(this, "Language", 16.0f, true, UI.fg()), UI.lp(-2, -2, 0, 20, 0, 0));
        card.addView(new UI.Seg(this, new String[]{"English", "العربية"}, I18n.ar ? 1 : 0, false, new UI.Seg.OnSel() { // from class: com.jo0sef.netscope.MainActivity$$ExternalSyntheticLambda24
            @Override // com.jo0sef.netscope.UI.Seg.OnSel
            public final void sel(int i3) {
                MainActivity.this.m18lambda$settingsPage$30$comjo0sefnetscopeMainActivity(i3);
            }
        }), UI.lp(-1, -2, 0, 10, 0, 0));
        col.addView(card, UI.lp(-1, -2, 0, 0, 0, 12));
        LinearLayout card2 = UI.card(this);
        card2.addView(UI.text(this, "NetScope Android " + Updater.myVersion(this), 15.0f, true, UI.fg()));
        card2.addView(UI.text(this, "NetScope finds devices on your Wi-Fi using ping, TCP probes, ARP and Bonjour, and measures speed against public servers. Everything runs on your phone, nothing is uploaded.", 13.0f, false, UI.fg2()), UI.lp(-1, -2, 0, 6, 0, 0));
        col.addView(card2, UI.lp(-1, -2, 0, 0, 0, 12));
        LinearLayout card3 = UI.card(this);
        String string = this.prefs.getString("upd_new", "");
        Object[] objArr = (string.length() <= 0 || !Updater.newer(string, Updater.myVersion(this))) ? null : 1;
        if (objArr != null) {
            t = Updater.t("Update available: ", "تحديث متاح: ") + string;
        } else {
            t = Updater.t("App updates", "تحديثات التطبيق");
        }
        TextView text = UI.text(this, t, 16.0f, true, objArr != null ? UI.accent : UI.fg());
        this.updTitleV = text;
        card3.addView(text);
        TextView text2 = UI.text(this, Updater.t("Last check: ", "آخر فحص: ") + Updater.lastResult(this.prefs), 12.0f, false, UI.fg2());
        this.updSubV = text2;
        card3.addView(text2, UI.lp(-1, -2, 0, 4, 0, 0));
        card3.addView(UI.button(this, Updater.t("Check for app update", "دوّر على تحديث للتطبيق"), new View.OnClickListener() { // from class: com.jo0sef.netscope.MainActivity$$ExternalSyntheticLambda25
            @Override // android.view.View.OnClickListener
            public final void onClick(View view2) {
                MainActivity.this.m19lambda$settingsPage$31$comjo0sefnetscopeMainActivity(view2);
            }
        }), UI.lp(-1, UI.dp(46.0f), 0, 12, 0, 0));
        final boolean z = this.prefs.getBoolean("autoupdate", true);
        StringBuilder sb = new StringBuilder();
        sb.append(Updater.t("Notify me of new versions: ", "نبّهني بالإصدارات الجديدة: "));
        if (z) {
            str = "On";
            str2 = "شغال";
        } else {
            str = "Off";
            str2 = "مقفول";
        }
        sb.append(Updater.t(str, str2));
        TextView button = UI.button(this, sb.toString(), new View.OnClickListener() { // from class: com.jo0sef.netscope.MainActivity$$ExternalSyntheticLambda26
            @Override // android.view.View.OnClickListener
            public final void onClick(View view2) {
                MainActivity.this.m20lambda$settingsPage$32$comjo0sefnetscopeMainActivity(z, view2);
            }
        });
        button.setBackground(UI.round(UI.dark ? 872415231 : 570425344, 0, 16.0f));
        button.setTextColor(UI.fg());
        card3.addView(button, UI.lp(-1, UI.dp(46.0f), 0, 8, 0, 0));
        col.addView(card3, UI.lp(-1, -2, 0, 0, 0, 12));
        LinearLayout card4 = UI.card(this);
        card4.addView(UI.text(this, "Developer", 12.0f, false, UI.fg2()));
        card4.addView(UI.text(this, "Youssef elbaheriy", 20.0f, true, UI.fg()));
        LinearLayout linearLayout2 = new LinearLayout(this);
        String[] strArr = {"Facebook", "Instagram", "WhatsApp"};
        final int i3 = 0;
        while (i3 < 3) {
            TextView button2 = UI.button(this, strArr[i3], new View.OnClickListener() { // from class: com.jo0sef.netscope.MainActivity$$ExternalSyntheticLambda27
                @Override // android.view.View.OnClickListener
                public final void onClick(View view2) {
                    MainActivity.this.m21lambda$settingsPage$33$comjo0sefnetscopeMainActivity(i3, view2);
                }
            });
            button2.setTextSize(14.0f);
            linearLayout2.addView(button2, UI.lp(0, UI.dp(44.0f), i3 == 0 ? 0 : 4, 0, i3 == 2 ? 0 : 4, 0));
            ((LinearLayout.LayoutParams) button2.getLayoutParams()).weight = 1.0f;
            i3++;
        }
        card4.addView(linearLayout2, UI.lp(-1, -2, 0, 12, 0, 0));
        col.addView(card4, UI.lp(-1, -2, 0, 0, 0, 12));
        TextView button3 = UI.button(this, "Clear history and names", new View.OnClickListener() { // from class: com.jo0sef.netscope.MainActivity$$ExternalSyntheticLambda28
            @Override // android.view.View.OnClickListener
            public final void onClick(View view2) {
                MainActivity.this.m22lambda$settingsPage$34$comjo0sefnetscopeMainActivity(view2);
            }
        });
        button3.setBackground(UI.round(-47814, 0, 16.0f));
        col.addView(button3, UI.lp(-1, UI.dp(48.0f), 0, 0, 0, 0));
        return scroll(col);
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$settingsPage$28$com-jo0sef-netscope-MainActivity  reason: not valid java name */
    public /* synthetic */ void m16lambda$settingsPage$28$comjo0sefnetscopeMainActivity(int i) {
        this.prefs.edit().putInt("appearance", i).apply();
        recreate();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$settingsPage$29$com-jo0sef-netscope-MainActivity  reason: not valid java name */
    public /* synthetic */ void m17lambda$settingsPage$29$comjo0sefnetscopeMainActivity(int i, View view) {
        this.prefs.edit().putInt("accent", i).apply();
        recreate();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$settingsPage$30$com-jo0sef-netscope-MainActivity  reason: not valid java name */
    public /* synthetic */ void m18lambda$settingsPage$30$comjo0sefnetscopeMainActivity(int i) {
        this.prefs.edit().putBoolean("arabic", i == 1).putInt("tab", 3).apply();
        recreate();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$settingsPage$31$com-jo0sef-netscope-MainActivity  reason: not valid java name */
    public /* synthetic */ void m19lambda$settingsPage$31$comjo0sefnetscopeMainActivity(View view) {
        Updater.manual(this, this.prefs, new Runnable() { // from class: com.jo0sef.netscope.MainActivity$$ExternalSyntheticLambda13
            @Override // java.lang.Runnable
            public final void run() {
                MainActivity.this.refreshUpdCard();
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$settingsPage$32$com-jo0sef-netscope-MainActivity  reason: not valid java name */
    public /* synthetic */ void m20lambda$settingsPage$32$comjo0sefnetscopeMainActivity(boolean z, View view) {
        this.prefs.edit().putBoolean("autoupdate", !z).putInt("tab", 3).apply();
        recreate();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$settingsPage$33$com-jo0sef-netscope-MainActivity  reason: not valid java name */
    public /* synthetic */ void m21lambda$settingsPage$33$comjo0sefnetscopeMainActivity(int i, View view) {
        if (i == 2) {
            copy("jo0seff");
            AlertDialog.Builder title = new AlertDialog.Builder(this).setTitle(I18n.t("Copied"));
            title.setMessage(I18n.t("WhatsApp username: ") + "jo0seff").setPositiveButton(I18n.t("OK"), (DialogInterface.OnClickListener) null).show();
            return;
        }
        try {
            startActivity(new Intent("android.intent.action.VIEW", Uri.parse(i == 0 ? "https://www.facebook.com/share/1BSuPxYGiZ/?mibextid=wwXIfr" : "https://www.instagram.com/jo0seff?dmpr=enE5d2hzdndibGth&utm_source=qr")));
        } catch (Exception unused) {
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$settingsPage$34$com-jo0sef-netscope-MainActivity  reason: not valid java name */
    public /* synthetic */ void m22lambda$settingsPage$34$comjo0sefnetscopeMainActivity(View view) {
        SharedPreferences.Editor edit = this.prefs.edit();
        Iterator it = new ArrayList(this.prefs.getAll().keySet()).iterator();
        while (it.hasNext()) {
            String str = (String) it.next();
            if (str.startsWith("nick_") || str.equals("knownIPs") || str.equals("speedHistory")) {
                edit.remove(str);
            }
        }
        edit.apply();
        showHistory();
        toast("Cleared");
    }
}
