.class public Lcom/jo0sef/netscope/I18n;
.super Ljava/lang/Object;
.source "I18n.java"


# static fields
.field static final M:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field static ar:Z = false


# direct methods
.method static constructor <clinit>()V
    .locals 107

    .line 8
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/jo0sef/netscope/I18n;->M:Ljava/util/Map;

    const-string v0, "Devices"

    const-string v1, "\u0627\u0644\u0623\u062c\u0647\u0632\u0629"

    .line 10
    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v2

    const-string v0, "Speed"

    const-string v1, "\u0627\u0644\u0633\u0631\u0639\u0629"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v3

    const-string v0, "Tools"

    const-string v1, "\u0627\u0644\u0623\u062f\u0648\u0627\u062a"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v4

    const-string v0, "Settings"

    const-string v1, "\u0627\u0644\u0625\u0639\u062f\u0627\u062f\u0627\u062a"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v5

    const-string v0, "Speed Test"

    const-string v1, "\u0627\u062e\u062a\u0628\u0627\u0631 \u0627\u0644\u0633\u0631\u0639\u0629"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v6

    const-string v0, "devices online"

    const-string v1, "\u062c\u0647\u0627\u0632 \u0645\u062a\u0635\u0644"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v7

    const-string v0, "Scan network"

    const-string v1, "\u0641\u062d\u0635 \u0627\u0644\u0634\u0628\u0643\u0629"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v8

    const-string v0, "Scanning\u2026"

    const-string v1, "\u062c\u0627\u0631\u064a \u0627\u0644\u0641\u062d\u0635\u2026"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v9

    const-string v0, "Scan again"

    const-string v10, "\u0641\u062d\u0635 \u0645\u0631\u0629 \u0623\u062e\u0631\u0649"

    filled-new-array {v0, v10}, [Ljava/lang/String;

    move-result-object v10

    const-string v0, "All"

    const-string v11, "\u0627\u0644\u0643\u0644"

    filled-new-array {v0, v11}, [Ljava/lang/String;

    move-result-object v11

    const-string v0, "New"

    const-string v15, "\u062c\u062f\u064a\u062f"

    filled-new-array {v0, v15}, [Ljava/lang/String;

    move-result-object v12

    const-string v0, "Slow"

    const-string v13, "\u0628\u0637\u064a\u0621"

    filled-new-array {v0, v13}, [Ljava/lang/String;

    move-result-object v13

    const-string v0, "Not connected to Wi-Fi"

    const-string v14, "\u063a\u064a\u0631 \u0645\u062a\u0635\u0644 \u0628\u0627\u0644\u0648\u0627\u064a \u0641\u0627\u064a"

    filled-new-array {v0, v14}, [Ljava/lang/String;

    move-result-object v14

    const-string v0, "YOU"

    move-object/from16 v16, v15

    const-string v15, "\u0623\u0646\u062a"

    filled-new-array {v0, v15}, [Ljava/lang/String;

    move-result-object v15

    move-object/from16 v0, v16

    move-object/from16 v105, v2

    const-string v2, "ROUTER"

    move-object/from16 v106, v3

    const-string v3, "\u0631\u0627\u0648\u062a\u0631"

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v16

    const-string v2, "NEW"

    filled-new-array {v2, v0}, [Ljava/lang/String;

    move-result-object v17

    const-string v0, "Ping"

    filled-new-array {v0, v0}, [Ljava/lang/String;

    move-result-object v18

    const-string v0, "Port scan"

    const-string v2, "\u0641\u062d\u0635 \u0627\u0644\u0645\u0646\u0627\u0641\u0630"

    filled-new-array {v0, v2}, [Ljava/lang/String;

    move-result-object v19

    const-string v0, "Rename"

    const-string v2, "\u062a\u063a\u064a\u064a\u0631 \u0627\u0644\u0627\u0633\u0645"

    filled-new-array {v0, v2}, [Ljava/lang/String;

    move-result-object v20

    const-string v0, "Copy IP"

    const-string v2, "\u0646\u0633\u062e \u0627\u0644\u0639\u0646\u0648\u0627\u0646"

    filled-new-array {v0, v2}, [Ljava/lang/String;

    move-result-object v21

    const-string v0, "Tap Ping or Port scan."

    const-string v2, "\u0627\u0636\u063a\u0637 Ping \u0623\u0648 \u0641\u062d\u0635 \u0627\u0644\u0645\u0646\u0627\u0641\u0630."

    filled-new-array {v0, v2}, [Ljava/lang/String;

    move-result-object v22

    const-string v0, "IP copied."

    const-string v2, "\u062a\u0645 \u0646\u0633\u062e \u0627\u0644\u0639\u0646\u0648\u0627\u0646."

    filled-new-array {v0, v2}, [Ljava/lang/String;

    move-result-object v23

    const-string v0, "Rename device"

    const-string v2, "\u062a\u063a\u064a\u064a\u0631 \u0627\u0633\u0645 \u0627\u0644\u062c\u0647\u0627\u0632"

    filled-new-array {v0, v2}, [Ljava/lang/String;

    move-result-object v24

    const-string v0, "Cancel"

    const-string v2, "\u0625\u0644\u063a\u0627\u0621"

    filled-new-array {v0, v2}, [Ljava/lang/String;

    move-result-object v25

    const-string v0, "Save"

    const-string v2, "\u062d\u0641\u0638"

    filled-new-array {v0, v2}, [Ljava/lang/String;

    move-result-object v26

    const-string v0, "OK"

    const-string v2, "\u062d\u0633\u0646\u064b\u0627"

    filled-new-array {v0, v2}, [Ljava/lang/String;

    move-result-object v27

    const-string v0, "Copied"

    const-string v2, "\u062a\u0645 \u0627\u0644\u0646\u0633\u062e"

    filled-new-array {v0, v2}, [Ljava/lang/String;

    move-result-object v28

    const-string v0, "Cleared"

    const-string v2, "\u062a\u0645 \u0627\u0644\u0645\u0633\u062d"

    filled-new-array {v0, v2}, [Ljava/lang/String;

    move-result-object v29

    const-string v0, "Start test"

    const-string v2, "\u0627\u0628\u062f\u0623 \u0627\u0644\u0627\u062e\u062a\u0628\u0627\u0631"

    filled-new-array {v0, v2}, [Ljava/lang/String;

    move-result-object v30

    const-string v0, "Testing\u2026"

    const-string v2, "\u062c\u0627\u0631\u064a \u0627\u0644\u0627\u062e\u062a\u0628\u0627\u0631\u2026"

    filled-new-array {v0, v2}, [Ljava/lang/String;

    move-result-object v31

    const-string v0, "Test again"

    const-string v2, "\u0627\u062e\u062a\u0628\u0631 \u0645\u0631\u0629 \u0623\u062e\u0631\u0649"

    filled-new-array {v0, v2}, [Ljava/lang/String;

    move-result-object v32

    const-string v0, "PING (ms)"

    const-string v2, "\u0627\u0644\u0628\u0646\u062c (\u0645\u0644\u0644\u064a \u062b\u0627\u0646\u064a\u0629)"

    filled-new-array {v0, v2}, [Ljava/lang/String;

    move-result-object v33

    const-string v0, "JITTER (ms)"

    const-string v2, "\u0627\u0644\u062c\u064a\u062a\u0631 (\u0645\u0644\u0644\u064a \u062b\u0627\u0646\u064a\u0629)"

    filled-new-array {v0, v2}, [Ljava/lang/String;

    move-result-object v34

    const-string v0, "DOWNLOAD (Mbps)"

    const-string v2, "\u0627\u0644\u062a\u062d\u0645\u064a\u0644 (\u0645\u064a\u062c\u0627\u0628\u062a/\u062b)"

    filled-new-array {v0, v2}, [Ljava/lang/String;

    move-result-object v35

    const-string v0, "UPLOAD (Mbps)"

    const-string v2, "\u0627\u0644\u0631\u0641\u0639 (\u0645\u064a\u062c\u0627\u0628\u062a/\u062b)"

    filled-new-array {v0, v2}, [Ljava/lang/String;

    move-result-object v36

    const-string v0, "History"

    const-string v2, "\u0627\u0644\u0633\u062c\u0644"

    filled-new-array {v0, v2}, [Ljava/lang/String;

    move-result-object v37

    const-string v0, "No tests yet."

    const-string v2, "\u0644\u0627 \u062a\u0648\u062c\u062f \u0627\u062e\u062a\u0628\u0627\u0631\u0627\u062a \u0628\u0639\u062f."

    filled-new-array {v0, v2}, [Ljava/lang/String;

    move-result-object v38

    const-string v0, "Ready"

    const-string v2, "\u062c\u0627\u0647\u0632"

    filled-new-array {v0, v2}, [Ljava/lang/String;

    move-result-object v39

    const-string v0, "Measuring latency\u2026"

    const-string v2, "\u062c\u0627\u0631\u064a \u0642\u064a\u0627\u0633 \u0627\u0644\u062a\u0623\u062e\u064a\u0631\u2026"

    filled-new-array {v0, v2}, [Ljava/lang/String;

    move-result-object v40

    const-string v0, "Download  Mbps"

    const-string v2, "\u0627\u0644\u062a\u062d\u0645\u064a\u0644 \u0645\u064a\u062c\u0627\u0628\u062a/\u062b"

    filled-new-array {v0, v2}, [Ljava/lang/String;

    move-result-object v41

    const-string v0, "Upload  Mbps"

    const-string v2, "\u0627\u0644\u0631\u0641\u0639 \u0645\u064a\u062c\u0627\u0628\u062a/\u062b"

    filled-new-array {v0, v2}, [Ljava/lang/String;

    move-result-object v42

    const-string v0, "Done"

    const-string v2, "\u062a\u0645"

    filled-new-array {v0, v2}, [Ljava/lang/String;

    move-result-object v43

    const-string v0, "Host or IP  (e.g. google.com)"

    const-string v2, "\u0627\u0644\u062f\u0648\u0645\u064a\u0646 \u0623\u0648 \u0627\u0644\u0640 IP (\u0645\u062b\u0627\u0644: google.com)"

    filled-new-array {v0, v2}, [Ljava/lang/String;

    move-result-object v44

    const-string v0, "DNS"

    filled-new-array {v0, v0}, [Ljava/lang/String;

    move-result-object v45

    const-string v0, "Ports"

    const-string v2, "\u0627\u0644\u0645\u0646\u0627\u0641\u0630"

    filled-new-array {v0, v2}, [Ljava/lang/String;

    move-result-object v46

    const-string v0, "Trace"

    const-string v2, "\u062a\u062a\u0628\u0639 \u0627\u0644\u0645\u0633\u0627\u0631"

    filled-new-array {v0, v2}, [Ljava/lang/String;

    move-result-object v47

    const-string v0, "My public IP"

    const-string v2, "\u0639\u0646\u0648\u0627\u0646 IP \u0627\u0644\u0639\u0627\u0645"

    filled-new-array {v0, v2}, [Ljava/lang/String;

    move-result-object v48

    const-string v0, "Network tools. Enter a host, then pick a tool."

    const-string v2, "\u0623\u062f\u0648\u0627\u062a \u0627\u0644\u0634\u0628\u0643\u0629. \u0627\u0643\u062a\u0628 \u0627\u0644\u0639\u0646\u0648\u0627\u0646 \u062b\u0645 \u0627\u062e\u062a\u0631 \u0627\u0644\u0623\u062f\u0627\u0629."

    filled-new-array {v0, v2}, [Ljava/lang/String;

    move-result-object v49

    const-string v0, "Enter a host first."

    const-string v2, "\u0627\u0643\u062a\u0628 \u0627\u0644\u0639\u0646\u0648\u0627\u0646 \u0623\u0648\u0644\u0627\u064b."

    filled-new-array {v0, v2}, [Ljava/lang/String;

    move-result-object v50

    const-string v0, "Checking\u2026"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v51

    const-string v0, "Scanning common ports\u2026"

    const-string v1, "\u062c\u0627\u0631\u064a \u0641\u062d\u0635 \u0627\u0644\u0645\u0646\u0627\u0641\u0630 \u0627\u0644\u0634\u0627\u0626\u0639\u0629\u2026"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v52

    const-string v0, "No open ports found."

    const-string v1, "\u0644\u0627 \u062a\u0648\u062c\u062f \u0645\u0646\u0627\u0641\u0630 \u0645\u0641\u062a\u0648\u062d\u0629."

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v53

    const-string v0, "Could not resolve host."

    const-string v1, "\u062a\u0639\u0630\u0631 \u0627\u0644\u0648\u0635\u0648\u0644 \u0644\u0644\u0639\u0646\u0648\u0627\u0646."

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v54

    const-string v0, "No internet connection."

    const-string v1, "\u0644\u0627 \u064a\u0648\u062c\u062f \u0627\u062a\u0635\u0627\u0644 \u0628\u0627\u0644\u0625\u0646\u062a\u0631\u0646\u062a."

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v55

    const-string v0, "Appearance"

    const-string v1, "\u0627\u0644\u0645\u0638\u0647\u0631"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v56

    const-string v0, "Automatic"

    const-string v1, "\u062a\u0644\u0642\u0627\u0626\u064a"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v57

    const-string v0, "Light"

    const-string v1, "\u0641\u0627\u062a\u062d"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v58

    const-string v0, "Black"

    const-string v1, "\u0623\u0633\u0648\u062f"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v59

    const-string v0, "Color theme"

    const-string v1, "\u0644\u0648\u0646 \u0627\u0644\u062a\u0637\u0628\u064a\u0642"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v60

    const-string v0, "Language"

    const-string v1, "\u0627\u0644\u0644\u063a\u0629"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v61

    const-string v0, "Developer"

    const-string v1, "\u0627\u0644\u0645\u0637\u0648\u0631"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v62

    const-string v0, "Clear history and names"

    const-string v1, "\u0645\u0633\u062d \u0627\u0644\u0633\u062c\u0644 \u0648\u0627\u0644\u0623\u0633\u0645\u0627\u0621"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v63

    const-string v0, "This phone"

    const-string v1, "\u0647\u0630\u0627 \u0627\u0644\u0645\u0648\u0628\u0627\u064a\u0644"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v64

    const-string v0, "Router"

    filled-new-array {v0, v3}, [Ljava/lang/String;

    move-result-object v65

    const-string v0, "Smart TV"

    const-string v1, "\u062a\u0644\u0641\u0632\u064a\u0648\u0646 \u0630\u0643\u064a"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v66

    const-string v0, "Chromecast / Cast"

    const-string v1, "\u0643\u0631\u0648\u0645 \u0643\u0627\u0633\u062a"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v67

    const-string v0, "Android phone"

    const-string v1, "\u0645\u0648\u0628\u0627\u064a\u0644 \u0623\u0646\u062f\u0631\u0648\u064a\u062f"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v68

    const-string v0, "Windows PC"

    const-string v1, "\u0643\u0645\u0628\u064a\u0648\u062a\u0631 \u0648\u064a\u0646\u062f\u0648\u0632"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v69

    const-string v0, "Smart speaker"

    const-string v1, "\u0633\u0645\u0627\u0639\u0629 \u0630\u0643\u064a\u0629"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v70

    const-string v0, "Printer"

    const-string v1, "\u0637\u0627\u0628\u0639\u0629"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v71

    const-string v0, "Apple TV / AirPlay"

    filled-new-array {v0, v0}, [Ljava/lang/String;

    move-result-object v72

    const-string v0, "iPhone / iPad"

    const-string v1, "\u0622\u064a\u0641\u0648\u0646 / \u0622\u064a\u0628\u0627\u062f"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v73

    const-string v0, "IP camera"

    const-string v1, "\u0643\u0627\u0645\u064a\u0631\u0627 \u0645\u0631\u0627\u0642\u0628\u0629"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v74

    const-string v0, "Computer / NAS"

    const-string v1, "\u0643\u0645\u0628\u064a\u0648\u062a\u0631 / NAS"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v75

    const-string v0, "Server / Linux"

    const-string v1, "\u0633\u064a\u0631\u0641\u0631 / \u0644\u064a\u0646\u0643\u0633"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v76

    const-string v0, "Apple device"

    const-string v1, "\u062c\u0647\u0627\u0632 \u0623\u0628\u0644"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v77

    const-string v0, "Web device"

    const-string v1, "\u062c\u0647\u0627\u0632 \u0648\u064a\u0628"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v78

    const-string v0, "Unknown"

    const-string v1, "\u063a\u064a\u0631 \u0645\u0639\u0631\u0648\u0641"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v79

    const-string v0, "Mac"

    const-string v1, "\u0645\u0627\u0643"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v80

    const-string v0, "iPhone"

    const-string v1, "\u0622\u064a\u0641\u0648\u0646"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v81

    const-string v0, "iPad"

    const-string v1, "\u0622\u064a\u0628\u0627\u062f"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v82

    const-string v0, "No open ports found in quick scan"

    const-string v1, "\u0644\u0627 \u062a\u0648\u062c\u062f \u0645\u0646\u0627\u0641\u0630 \u0645\u0641\u062a\u0648\u062d\u0629 \u0641\u064a \u0627\u0644\u0641\u062d\u0635 \u0627\u0644\u0633\u0631\u064a\u0639"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v83

    const-string v0, "Open ports: "

    const-string v1, "\u0627\u0644\u0645\u0646\u0627\u0641\u0630 \u0627\u0644\u0645\u0641\u062a\u0648\u062d\u0629: "

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v84

    const-string v0, "Vendor: "

    const-string v1, "\u0627\u0644\u0634\u0631\u0643\u0629: "

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v85

    const-string v0, "MAC: "

    filled-new-array {v0, v0}, [Ljava/lang/String;

    move-result-object v86

    const-string v0, "Private (random) MAC"

    const-string v1, "MAC \u062e\u0627\u0635 (\u0639\u0634\u0648\u0627\u0626\u064a)"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v87

    const-string v0, "MAC not available on this Android version"

    const-string v1, "\u0639\u0646\u0648\u0627\u0646 MAC \u063a\u064a\u0631 \u0645\u062a\u0627\u062d \u0641\u064a \u0646\u0633\u062e\u0629 \u0623\u0646\u062f\u0631\u0648\u064a\u062f \u062f\u064a"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v88

    const-string v0, "WhatsApp username: "

    const-string v1, "\u064a\u0648\u0632\u0631 \u0627\u0644\u0648\u0627\u062a\u0633\u0627\u0628: "

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v89

    const-string v0, "Download failed: "

    const-string v1, "\u0641\u0634\u0644 \u0627\u0644\u062a\u062d\u0645\u064a\u0644: "

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v90

    const-string v0, "Upload failed: "

    const-string v1, "\u0641\u0634\u0644 \u0627\u0644\u0631\u0641\u0639: "

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v91

    const-string v0, "no server reachable"

    const-string v1, "\u0645\u0641\u064a\u0634 \u0633\u064a\u0631\u0641\u0631 \u0645\u062a\u0627\u062d"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v92

    const-string v0, "Share"

    const-string v1, "\u0645\u0634\u0627\u0631\u0643\u0629"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v93

    const-string v0, "Back"

    const-string v1, "\u0631\u062c\u0648\u0639"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v94

    const-string v0, "Wi-Fi"

    const-string v1, "\u0648\u0627\u064a \u0641\u0627\u064a"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v95

    const-string v0, "My IP "

    const-string v1, "\u0639\u0646\u0648\u0627\u0646 \u062c\u0647\u0627\u0632\u064a "

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v96

    const-string v0, "Subnet "

    const-string v1, "\u0627\u0644\u0642\u0646\u0627\u0639 "

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v97

    const-string v0, "Allow location to show the Wi-Fi name"

    const-string v1, "\u0627\u0633\u0645\u062d \u0628\u0627\u0644\u0645\u0648\u0642\u0639 \u0644\u0625\u0638\u0647\u0627\u0631 \u0627\u0633\u0645 \u0627\u0644\u0648\u0627\u064a \u0641\u0627\u064a"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v98

    const-string v0, "About"

    const-string v1, "\u0639\u0646 \u0627\u0644\u062a\u0637\u0628\u064a\u0642"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v99

    const-string v0, "Facebook"

    const-string v1, "\u0641\u064a\u0633\u0628\u0648\u0643"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v100

    const-string v0, "Instagram"

    const-string v1, "\u0625\u0646\u0633\u062a\u062c\u0631\u0627\u0645"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v101

    const-string v0, "WhatsApp"

    const-string v1, "\u0648\u0627\u062a\u0633\u0627\u0628"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v102

    const-string v0, "Trusted"

    const-string v1, "\u0645\u0648\u062b\u0648\u0642"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v103

    const-string v0, "NetScope finds devices on your Wi-Fi using ping, TCP probes, ARP and Bonjour, and measures speed against public servers. Everything runs on your phone, nothing is uploaded."

    const-string v1, "NetScope \u0628\u064a\u062f\u0648\u0651\u0631 \u0639\u0644\u0649 \u0627\u0644\u0623\u062c\u0647\u0632\u0629 \u0627\u0644\u0645\u062a\u0635\u0644\u0629 \u0628\u0627\u0644\u0648\u0627\u064a \u0641\u0627\u064a \u0628\u0627\u0644\u0640 ping \u0648\u0641\u062d\u0635 \u0627\u0644\u0645\u0646\u0627\u0641\u0630 \u0648\u0627\u0644\u0640 ARP \u0648Bonjour\u060c \u0648\u0628\u064a\u0642\u064a\u0633 \u0627\u0644\u0633\u0631\u0639\u0629 \u0639\u0644\u0649 \u0633\u064a\u0631\u0641\u0631\u0627\u062a \u0639\u0627\u0645\u0629. \u0643\u0644 \u062d\u0627\u062c\u0629 \u0628\u062a\u0634\u062a\u063a\u0644 \u0639\u0644\u0649 \u0645\u0648\u0628\u0627\u064a\u0644\u0643 \u0648\u0645\u0641\u064a\u0634 \u062d\u0627\u062c\u0629 \u0628\u062a\u062a\u0631\u0641\u0639."

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v104

    move-object/from16 v2, v105

    move-object/from16 v3, v106

    filled-new-array/range {v2 .. v104}, [[Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    const/16 v3, 0x67

    if-ge v2, v3, :cond_0

    .line 42
    aget-object v3, v0, v2

    sget-object v4, Lcom/jo0sef/netscope/I18n;->M:Ljava/util/Map;

    aget-object v5, v3, v1

    const/4 v6, 0x1

    aget-object v3, v3, v6

    invoke-interface {v4, v5, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static t(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 45
    sget-boolean v0, Lcom/jo0sef/netscope/I18n;->ar:Z

    if-eqz v0, :cond_1

    if-nez p0, :cond_0

    goto :goto_0

    .line 46
    :cond_0
    sget-object v0, Lcom/jo0sef/netscope/I18n;->M:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-eqz v0, :cond_1

    move-object p0, v0

    :cond_1
    :goto_0
    return-object p0
.end method
