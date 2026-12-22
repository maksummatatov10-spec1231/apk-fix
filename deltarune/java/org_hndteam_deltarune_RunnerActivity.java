package org.hndteam.deltarune;
public class RunnerActivity extends androidx.fragment.app.FragmentActivity implements android.hardware.SensorEventListener, android.view.SurfaceHolder$Callback {
    public static boolean APKExpansionFileReady = False;
    public static float AccelX = 0;
    public static float AccelY = 0;
    public static float AccelZ = 0;
    public static int AllowedOrientationMask = 0;
    public static final String BASE64_PUBLIC_KEY = "";
    public static int ConfigOrientation;
    public static org.hndteam.deltarune.RunnerActivity CurrentActivity;
    public static android.view.Display CurrentDisplay;
    public static android.view.Display$Mode CurrentDisplayMode;
    public static int DefaultOrientation;
    public static int DisplayHeight;
    public static java.util.concurrent.atomic.AtomicBoolean DisplayUpdatePending;
    public static int DisplayWidth;
    public static boolean FocusOverride;
    public static boolean HasFocus;
    public static boolean HasRestarted;
    public static String InputStringResult;
    public static int Orientation;
    public static final byte[] SALT;
    public static String SaveFilesDir;
    public static int ShowQuestionYesNo;
    public static int UIVisibilityFlags;
    public static boolean UseAPKExpansionFile;
    public static boolean UseDynamicAssetDelivery;
    public static android.os.Handler ViewHandler;
    public static boolean XPeriaPlay;
    public static String chapter;
    public static Object[] mExtension;
    private static reflect.Method mSetSystemUiVisibility;
    public static org.hndteam.deltarune.IniBundle mYYPrefs;
    public static String m_versionName;
    int EVENT_OTHER_SYSTEM_EVENT;
    private android.hardware.Sensor mAccelerometer;
    private org.hndteam.deltarune.DemoGLSurfaceView mGLView;
    private android.os.Handler mHandler;
    private final android.content.BroadcastReceiver mReceiver;
    private android.os.Handler mRestoreImmersiveModeHandler;
    private android.hardware.SensorManager mSensorManager;
    private Runnable mUpdateTimerTask;
    private org.hndteam.deltarune.RunnerKeyboardController m_keyboardController;
    private int maxRefreshRate;
    public boolean mbAppSuspended;
    private Runnable restoreImmersiveModeRunnable;
    private int selectedDisplayModeId;
    public Object vsyncHandler;

    static RunnerActivity()
    {
        org.hndteam.deltarune.RunnerActivity.DisplayUpdatePending = new java.util.concurrent.atomic.AtomicBoolean(0);
        org.hndteam.deltarune.RunnerActivity.CurrentDisplayMode = 0;
        int v2_2 = new byte[20];
        v2_2 = {-5, 12, -68, 7, -12, 67, 3, 4, 4, 19, 6, 7, 16, 11, 9, 51, 71, 34, 19, 16};
        org.hndteam.deltarune.RunnerActivity.SALT = v2_2;
        org.hndteam.deltarune.RunnerActivity.UIVisibilityFlags = 5894;
        org.hndteam.deltarune.RunnerActivity.UseAPKExpansionFile = 0;
        org.hndteam.deltarune.RunnerActivity.APKExpansionFileReady = 0;
        org.hndteam.deltarune.RunnerActivity.UseDynamicAssetDelivery = 0;
        org.hndteam.deltarune.RunnerActivity.HasRestarted = 0;
        org.hndteam.deltarune.RunnerActivity.XPeriaPlay = 0;
        org.hndteam.deltarune.RunnerActivity.SaveFilesDir = 0;
        org.hndteam.deltarune.RunnerActivity.FocusOverride = 0;
        org.hndteam.deltarune.RunnerActivity.HasFocus = 0;
        org.hndteam.deltarune.RunnerActivity.AllowedOrientationMask = 15;
        org.hndteam.deltarune.RunnerActivity.mSetSystemUiVisibility = 0;
        return;
    }

    public RunnerActivity()
    {
        this.mbAppSuspended = 0;
        this.maxRefreshRate = 0;
        this.selectedDisplayModeId = 0;
        this.mHandler = new android.os.Handler();
        this.vsyncHandler = 0;
        this.m_keyboardController = 0;
        this.mUpdateTimerTask = new org.hndteam.deltarune.RunnerActivity$1(this);
        this.mReceiver = new org.hndteam.deltarune.RunnerActivity$2(this);
        this.EVENT_OTHER_SYSTEM_EVENT = 75;
        this.mRestoreImmersiveModeHandler = new android.os.Handler();
        this.restoreImmersiveModeRunnable = new org.hndteam.deltarune.RunnerActivity$5(this);
        return;
    }

    private void FindMaxRefreshRate()
    {
        try {
            android.view.Window v0_2 = androidx.print.PrintHelper$$ExternalSyntheticApiModelOutline0.m(androidx.print.PrintHelper$$ExternalSyntheticApiModelOutline0.m(this));
            android.view.WindowManager$LayoutParams v1_4 = v0_2.length;
            int v2_1 = 0;
        } catch (android.view.Window v0_1) {
            android.view.WindowManager$LayoutParams v1_2 = new StringBuilder("[Display Frame Rate] Error: ");
            v1_2.append(v0_1.getMessage());
            android.util.Log.i("yoyo", v1_2.toString());
            return;
        }
        while (v2_1 < v1_4) {
            int v3_0 = v0_2[v2_1];
            int v4_1 = Math.round(androidx.print.PrintHelper$$ExternalSyntheticApiModelOutline0.m(v3_0));
            if (v4_1 > this.maxRefreshRate) {
                this.maxRefreshRate = v4_1;
                this.selectedDisplayModeId = androidx.print.PrintHelper$$ExternalSyntheticApiModelOutline0.m(v3_0);
            }
            v2_1++;
        }
        android.view.Window v0_6 = org.hndteam.deltarune.RunnerActivity.CurrentActivity.getWindow();
        android.view.WindowManager$LayoutParams v1_0 = v0_6.getAttributes();
        androidx.print.PrintHelper$$ExternalSyntheticApiModelOutline0.m(v1_0, this.selectedDisplayModeId);
        v0_6.setAttributes(v1_0);
        return;
    }

    private boolean checkIsYoYoRunner()
    {
        java.io.InputStream v5 = 0;
        try {
            java.io.InputStream v0_4;
            java.io.InputStream v0_8;
            boolean v7_3 = org.hndteam.deltarune.RunnerActivity.chapter;
        } catch (Exception) {
            android.util.Log.i("yoyo", "#######!!!!!!! Checking for runner! failed");
            v0_4 = 1;
            if (v0_4 != null) {
                try {
                    Exception v1_2 = this.getPackageManager().getApplicationInfo(this.getComponentName().getPackageName(), 128).metaData;
                    String v2_3 = v1_2.getString("IsBuiltAsYoYoRunner");
                    Exception v1_3 = v1_2.getString("YYDynamicAssetDelivery");
                } catch (Exception v1_7) {
                    v5 = v0_4;
                    java.io.InputStream v0_2 = new StringBuilder("Exception while reading package meta data");
                    v0_2.append(v1_7.toString());
                    android.util.Log.d("yoyo", v0_2.toString());
                    v0_4 = v5;
                }
                if ((v1_3 == null) || (!v1_3.equals("Yes"))) {
                    if ((v2_3 == null) || (!v2_3.equals("Yes"))) {
                        android.util.Log.i("yoyo", "#######!!!!!!! using APK Expansion file");
                        try {
                            org.hndteam.deltarune.RunnerActivity.UseAPKExpansionFile = 1;
                        } catch (Exception v1_7) {
                        }
                    } else {
                        android.util.Log.i("yoyo", "Found Runner flag in manifest, not using APK expansion");
                        v5 = v0_4;
                    }
                } else {
                    android.util.Log.i("yoyo", "Found DynamicAssetDelivery flag in manifest");
                    org.hndteam.deltarune.RunnerActivity.UseDynamicAssetDelivery = 1;
                }
            }
            return v0_4;
        }
        if (v7_3) {
            if (!v7_3.equals("chapter0")) {
                if (!org.hndteam.deltarune.RunnerActivity.chapter.equals("data1.win")) {
                    if (!org.hndteam.deltarune.RunnerActivity.chapter.equals("data2.win")) {
                        if (!org.hndteam.deltarune.RunnerActivity.chapter.equals("data3.win")) {
                            if (!org.hndteam.deltarune.RunnerActivity.chapter.equals("data4.win")) {
                                android.util.Log.d("yoyo", "RunnerActivity: another chapter");
                                v0_8 = this.getResources().getAssets().open("game.droid");
                            } else {
                                android.util.Log.d("yoyo", "RunnerActivity: chapter is 4");
                                v0_8 = this.getResources().getAssets().open("data4.win");
                            }
                        } else {
                            android.util.Log.d("yoyo", "RunnerActivity: chapter is 3");
                            v0_8 = this.getResources().getAssets().open("data3.win");
                        }
                    } else {
                        android.util.Log.d("yoyo", "RunnerActivity: chapter is 2");
                        v0_8 = this.getResources().getAssets().open("data2.win");
                    }
                } else {
                    android.util.Log.d("yoyo", "RunnerActivity: chapter is 1");
                    v0_8 = this.getResources().getAssets().open("data1.win");
                }
            } else {
                android.util.Log.d("yoyo", "RunnerActivity: chapter is 0");
                v0_8 = this.getResources().getAssets().open("data0.win");
            }
        } else {
            android.util.Log.d("yoyo", "RunnerActivity: null chapter");
            v0_8 = this.getResources().getAssets().open("game.droid");
        }
        if (v0_8 == null) {
            android.util.Log.i("yoyo", "#######!!!!!!! Checking for runner - not found assets");
        } else {
            android.util.Log.i("yoyo", "#######!!!!!!! Checking for runner - found assets ");
            v0_8.close();
            v0_4 = 0;
        }
    }

    private void checkXPeriaPlay()
    {
        String v0_7;
        String v0_1 = new StringBuilder("@@@@@@@ Build.Display = ");
        v0_1.append(android.os.Build.DISPLAY);
        v0_1.append(" BRAND=");
        v0_1.append(android.os.Build.BRAND);
        v0_1.append(" DEVICE=");
        v0_1.append(android.os.Build.DEVICE);
        v0_1.append(" MANUFACTURER=");
        v0_1.append(android.os.Build.MANUFACTURER);
        v0_1.append(" MODEL=");
        v0_1.append(android.os.Build.MODEL);
        v0_1.append(" PRODUCT=");
        v0_1.append(android.os.Build.PRODUCT);
        android.util.Log.i("yoyo", v0_1.toString());
        if ((!android.os.Build.MANUFACTURER.equals("Sony Ericsson")) || (!android.os.Build.MODEL.startsWith("R800"))) {
            v0_7 = 0;
        } else {
            v0_7 = 1;
        }
        org.hndteam.deltarune.RunnerActivity.XPeriaPlay = v0_7;
        String v0_9 = new StringBuilder("@@@@@@@ XPeriaPlay=");
        v0_9.append(org.hndteam.deltarune.RunnerActivity.XPeriaPlay);
        v0_9.append(" manufacturer=");
        v0_9.append(android.os.Build.MANUFACTURER.equals("Sony Ericsson"));
        v0_9.append(" model=");
        v0_9.append(android.os.Build.MODEL.startsWith("R800"));
        android.util.Log.i("yoyo", v0_9.toString());
        return;
    }

    public static android.view.Display getCurrentActivityDisplay()
    {
        try {
            if (org.hndteam.deltarune.RunnerActivity.CurrentDisplay == null) {
                android.view.Display v0_5 = org.hndteam.deltarune.RunnerActivity.queryCurrentActivityDisplay(org.hndteam.deltarune.RunnerActivity.CurrentActivity);
                if (v0_5 != null) {
                    org.hndteam.deltarune.RunnerActivity.CurrentDisplay = v0_5;
                }
            }
        } catch (android.view.Display v0_6) {
            String v1_2 = new StringBuilder("[queryCurrentActivityDisplay] Error: ");
            v1_2.append(v0_6.getMessage());
            android.util.Log.i("yoyo", v1_2.toString());
        }
        return org.hndteam.deltarune.RunnerActivity.CurrentDisplay;
    }

    private void ourSetSystemUiVisibility(int p6)
    {
        StringBuilder v0_0 = org.hndteam.deltarune.RunnerActivity.mSetSystemUiVisibility;
        if (v0_0 == null) {
            StringBuilder v0_4 = new StringBuilder("!!!!Unable to do mSetSystemUiVisibility(");
            v0_4.append(p6);
            v0_4.append(")");
            android.util.Log.i("yoyo", v0_4.toString());
        } else {
            try {
                String v2_0 = this.mGLView;
                Object[] v3_1 = new Object[1];
                v3_1[0] = Integer.valueOf(p6);
                v0_0.invoke(v2_0, v3_1);
            } catch (String v6_3) {
                StringBuilder v0_2 = new StringBuilder("Exception while calling setSystemUiVisibility ");
                v0_2.append(v6_3.toString());
                android.util.Log.i("yoyo", v0_2.toString());
            }
        }
        return;
    }

    public static android.view.Display queryCurrentActivityDisplay(org.hndteam.deltarune.RunnerActivity p4)
    {
        try {
            int v4_6 = p4.getWindowManager().getDefaultDisplay();
        } catch (int v4_1) {
            String v1_2 = new StringBuilder("[queryCurrentActivityDisplay] Error: ");
            v1_2.append(v4_1.getMessage());
            android.util.Log.i("yoyo", v1_2.toString());
            return 0;
        }
        if (v4_6 == 0) {
            return 0;
        } else {
            int v2_1 = v4_6.getPixelFormat();
            if (v2_1 == 0) {
                return 0;
            } else {
                StringBuilder v3_1 = new StringBuilder("Got a display with PixelFormat =  ");
                v3_1.append(v2_1);
                android.util.Log.i("yoyo", v3_1.toString());
                return v4_6;
            }
        }
    }

    private String replaceLanguageAndRegion(String p6)
    {
        if ((p6.contains("%lang%")) || (p6.contains("%region%"))) {
            java.util.Locale v1_3 = java.util.Locale.getDefault();
            p6 = p6.replace("%lang%", v1_3.getLanguage().toLowerCase(java.util.Locale.US)).replace("%region%", v1_3.getCountry().toLowerCase(java.util.Locale.US));
        }
        return p6;
    }

    private android.view.Display$Mode selectClosestDisplayModeForRefreshRate(int p11)
    {
        try {
            if (android.os.Build$VERSION.SDK_INT >= 30) {
                if (p11 == 0) {
                    int v11_6 = new StringBuilder("[selectClosestDisplayModeForRefreshRate] Requested refreshRate 0, replacing with maximum available: ");
                    v11_6.append(String.valueOf(com.yoyogames.runner.RunnerJNILib.mMaxRefreshRateSupported));
                    android.util.Log.i("yoyo", v11_6.toString());
                    p11 = com.yoyogames.runner.RunnerJNILib.mMaxRefreshRateSupported;
                }
                android.view.Display$Mode[] v1_3 = androidx.print.PrintHelper$$ExternalSyntheticApiModelOutline0.m(org.hndteam.deltarune.RunnerActivity.getCurrentActivityDisplay());
                int v3_0 = v1_3.length;
                int v4_0 = 999;
                int v5 = 0;
                android.view.Display$Mode v6_0 = 0;
                while (v5 < v3_0) {
                    android.view.Display$Mode v7 = v1_3[v5];
                    int v8_1 = Math.round(androidx.print.PrintHelper$$ExternalSyntheticApiModelOutline0.m(v7));
                    if (v8_1 >= p11) {
                        int v9 = (v8_1 - p11);
                        if (v9 < v4_0) {
                            int v4_3 = new StringBuilder();
                            v4_3.append("Found matching mode with refresh rate: ");
                            v4_3.append(String.valueOf(v8_1));
                            android.util.Log.i("yoyo", v4_3.toString());
                            v6_0 = v7;
                            v4_0 = v9;
                        }
                    }
                    v5++;
                }
                return v6_0;
            }
        } catch (int v11_2) {
            android.view.Display$Mode[] v1_5 = new StringBuilder("[selectClosestDisplayModeForRefreshRate] Error: ");
            v1_5.append(v11_2.getMessage());
            android.util.Log.i("yoyo", v1_5.toString());
        }
        return 0;
    }

    private void setupExtensions()
    {
        if (org.hndteam.deltarune.RunnerActivity.mExtension == null) {
            int v0_1 = org.hndteam.deltarune.RunnerActivity.mYYPrefs;
            if (v0_1 != 0) {
                int v0_2 = v0_1.getInt("YYNumExtensionClasses");
                if (v0_2 > 0) {
                    int v2_2 = new Object[v0_2];
                    org.hndteam.deltarune.RunnerActivity.mExtension = v2_2;
                }
                int v2_0 = 0;
                while (v2_0 < v0_2) {
                    Exception v4_1 = new StringBuilder("YYExtensionClass");
                    v4_1.append(v2_0);
                    String v3_1 = org.hndteam.deltarune.RunnerActivity.mYYPrefs.getString(v4_1.toString());
                    if ((v3_1 != null) && (!v3_1.isEmpty())) {
                        try {
                            Exception v4_5 = new StringBuilder();
                            v4_5.append("org.hndteam.deltarune.");
                            v4_5.append(v3_1);
                            Exception v4_6 = v4_5.toString();
                            StringBuilder v5_3 = new StringBuilder();
                            v5_3.append("Attempting to initialise extension class ");
                            v5_3.append(v4_6);
                            android.util.Log.i("yoyo", v5_3.toString());
                            org.hndteam.deltarune.RunnerActivity.mExtension[v2_0] = Class.forName(v4_6).getConstructor(0).newInstance(0);
                            try {
                                Exception v4_13 = org.hndteam.deltarune.RunnerActivity.mExtension[v2_0].getClass().getMethod("Init", 0);
                            } catch (Exception v4_14) {
                                StringBuilder v5_8 = new StringBuilder();
                                v5_8.append("No Init method found on extension class:");
                                v5_8.append(v3_1);
                                v5_8.append(" returned ");
                                v5_8.append(v4_14.getMessage());
                                android.util.Log.i("yoyo", v5_8.toString());
                                v4_14.printStackTrace();
                            }
                            if (v4_13 != null) {
                                android.util.Log.i("yoyo", "Method found, attempting to invoke Init");
                                v4_13.invoke(org.hndteam.deltarune.RunnerActivity.mExtension[v2_0], 0);
                            }
                        } catch (String v3_5) {
                            Exception v4_16 = new StringBuilder("Exception thrown attempting to create extension class ");
                            v4_16.append(v3_5.getMessage());
                            android.util.Log.i("yoyo", v4_16.toString());
                            v3_5.printStackTrace();
                        }
                    }
                    v2_0++;
                }
                return;
            } else {
                android.util.Log.i("yoyo", "Unable to initialise extensions as preferences have not been loaded");
                return;
            }
        } else {
            return;
        }
    }

    public org.hndteam.deltarune.IniBundle DoSetupIniFile(String p8)
    {
        java.io.InputStream v0_1 = new StringBuilder("File Path for INI:: ");
        v0_1.append(p8);
        android.util.Log.i("yoyo", v0_1.toString());
        java.io.InputStream v0_3 = 0;
        try {
            int v2_2 = this.getPackageManager().getApplicationInfo(this.getComponentName().getPackageName(), 128).metaData;
            try {
                StringBuilder v3_3 = new java.util.zip.ZipFile(p8);
                java.io.InputStream v8_2 = v3_3.entries();
            } catch (java.io.InputStream v8_1) {
                StringBuilder v3_5 = new StringBuilder("Exception while setting up Ini");
                v3_5.append(v8_1.toString());
                android.util.Log.d("yoyo", v3_5.toString());
                return new org.hndteam.deltarune.IniBundle(v2_2, v0_3, "Android");
            }
            while (v8_2.hasMoreElements()) {
                java.util.zip.ZipEntry v4_3 = ((java.util.zip.ZipEntry) v8_2.nextElement());
                if (v4_3.getName().indexOf(".ini") > 0) {
                    java.io.InputStream v8_6 = new StringBuilder();
                    v8_6.append("found INI file - ");
                    v8_6.append(v4_3.getName());
                    android.util.Log.d("yoyo", v8_6.toString());
                    v0_3 = v3_3.getInputStream(v4_3);
                    break;
                }
            }
            return new org.hndteam.deltarune.IniBundle(v2_2, v0_3, "Android");
        } catch (java.io.InputStream v8_1) {
            v2_2 = 0;
        }
    }

    public org.hndteam.deltarune.DemoGLSurfaceView GetGLView(org.hndteam.deltarune.RunnerVsyncHandler$Accessor p1)
    {
        p1.hashCode();
        return this.mGLView;
    }

    public org.hndteam.deltarune.RunnerKeyboardController GetKeyboardController()
    {
        if (this.m_keyboardController == null) {
            this.m_keyboardController = org.hndteam.deltarune.RunnerKeyboardController.Create(this, this.getWindow().getDecorView(), org.hndteam.deltarune.RunnerActivity.ViewHandler);
        }
        return this.m_keyboardController;
    }

    public int GetOrientation()
    {
        int v1_2;
        String v0_3 = this.getWindowManager().getDefaultDisplay().getRotation();
        int v1_4 = this.getResources().getConfiguration();
        if (((v1_4.orientation != 2) || ((v0_3 != null) && (v0_3 != 2))) && ((v1_4.orientation != 1) || ((v0_3 != 1) && (v0_3 != 3)))) {
            v1_2 = ((v0_3 + 1) & 3);
        } else {
            v1_2 = v0_3;
        }
        String v2_3 = new StringBuilder("calculated orientation - ");
        v2_3.append(v1_2);
        v2_3.append(" from rotation ");
        v2_3.append(v0_3);
        android.util.Log.i("yoyo", v2_3.toString());
        return v1_2;
    }

    public void RestrictOrientation(boolean p5, boolean p6, boolean p7, boolean p8, boolean p9)
    {
        if (p9 != null) {
            if (org.hndteam.deltarune.RunnerActivity.mYYPrefs == null) {
                p5 = 0;
                p6 = 0;
                p7 = 0;
            } else {
                android.util.Log.i("yoyo", "RestrictOrientation setting from YYPrefs");
                if (org.hndteam.deltarune.RunnerActivity.mYYPrefs.getInt("OrientLandscape") == 0) {
                    p5 = 0;
                } else {
                    p5 = 1;
                }
                if (org.hndteam.deltarune.RunnerActivity.mYYPrefs.getInt("OrientPortrait") == 0) {
                    p6 = 0;
                } else {
                    p6 = 1;
                }
                if (org.hndteam.deltarune.RunnerActivity.mYYPrefs.getInt("OrientLandscapeFlipped") == 0) {
                    p7 = 0;
                } else {
                    p7 = 1;
                }
                if (org.hndteam.deltarune.RunnerActivity.mYYPrefs.getInt("OrientPortraitFlipped") != 0) {
                    p8 = 1;
                    String v9_5;
                    String v9_3 = new StringBuilder("RestrictOrientation(\"");
                    v9_3.append(p5);
                    v9_3.append("\", \"");
                    v9_3.append(p6);
                    v9_3.append("\"");
                    v9_3.append(p7);
                    v9_3.append("\"");
                    v9_3.append(p8);
                    v9_3.append("\")");
                    android.util.Log.i("yoyo", v9_3.toString());
                    if (p6 == 0) {
                        v9_5 = 0;
                    } else {
                        v9_5 = 2;
                    }
                    int v0_1;
                    if (p7 == 0) {
                        v0_1 = 0;
                    } else {
                        v0_1 = 4;
                    }
                    int v3_4;
                    if (p8 == 0) {
                        v3_4 = 0;
                    } else {
                        v3_4 = 8;
                    }
                    org.hndteam.deltarune.RunnerActivity.AllowedOrientationMask = (((v9_5 | p5) | v0_1) | v3_4);
                    if ((p5 == 0) || ((p6 != 0) || ((p7 != 0) || (p8 != 0)))) {
                        if ((p5 != 0) || ((p6 == 0) || ((p7 != 0) || (p8 != 0)))) {
                            if ((p5 != 0) || ((p6 != 0) || ((p7 == 0) || (p8 != 0)))) {
                                if ((p5 != 0) || ((p6 != 0) || ((p7 != 0) || (p8 == 0)))) {
                                    if (((p5 == 0) || ((p6 != 0) || ((p7 == 0) || (p8 != 0)))) && (((p5 == 0) || ((p6 == 0) || ((p7 == 0) || (p8 != 0)))) && ((p5 == 0) || ((p6 != 0) || ((p7 == 0) || (p8 == 0)))))) {
                                        if (((p5 != 0) || ((p6 == 0) || ((p7 != 0) || (p8 == 0)))) && (((p5 == 0) || ((p6 == 0) || ((p7 != 0) || (p8 == 0)))) && ((p5 != 0) || ((p6 == 0) || ((p7 == 0) || (p8 == 0)))))) {
                                            this.setRequestedOrientation(-1);
                                        } else {
                                            this.setRequestedOrientation(7);
                                        }
                                    } else {
                                        this.setRequestedOrientation(6);
                                    }
                                } else {
                                    this.setRequestedOrientation(9);
                                }
                            } else {
                                this.setRequestedOrientation(8);
                            }
                        } else {
                            this.setRequestedOrientation(1);
                        }
                    } else {
                        this.setRequestedOrientation(0);
                    }
                    return;
                }
            }
            p8 = 0;
        }
    }

    public void SetGLViewFrameRate(float p3)
    {
        if (android.os.Build$VERSION.SDK_INT >= 30) {
            androidx.print.PrintHelper$$ExternalSyntheticApiModelOutline0.m(this.mGLView.getHolder().getSurface(), p3, 0);
        }
        return;
    }

    public boolean dispatchGenericMotionEvent(android.view.MotionEvent p4)
    {
        if (org.hndteam.deltarune.RunnerActivity.mExtension != null) {
            int v0_4 = 0;
            while(true) {
                boolean v1_3 = org.hndteam.deltarune.RunnerActivity.mExtension;
                if (v0_4 >= v1_3.length) {
                    break;
                }
                boolean v1_1 = v1_3[v0_4];
                if ((v1_1 instanceof org.hndteam.deltarune.IExtensionBase)) {
                    boolean v1_4 = ((org.hndteam.deltarune.IExtensionBase) v1_1).dispatchGenericMotionEvent(p4);
                    if (v1_4) {
                        return v1_4;
                    }
                }
                v0_4++;
            }
        }
        if ((p4.getSource() == 16777232) || (p4.getSource() == 1025)) {
            org.hndteam.deltarune.Gamepad.handleMotionEvent(p4);
            int v0_2 = this.m_keyboardController;
            if ((v0_2 == 0) || (!v0_2.VirtualKeyboardGetStatus())) {
                return 1;
            }
        }
        return super.dispatchGenericMotionEvent(p4);
    }

    public boolean dispatchKeyEvent(android.view.KeyEvent p4)
    {
        if (org.hndteam.deltarune.RunnerActivity.mExtension != null) {
            int v0_1 = 0;
            while(true) {
                boolean v1_3 = org.hndteam.deltarune.RunnerActivity.mExtension;
                if (v0_1 < v1_3.length) {
                    boolean v1_0 = v1_3[v0_1];
                    if ((v1_0 instanceof org.hndteam.deltarune.IExtensionBase)) {
                        boolean v1_2 = ((org.hndteam.deltarune.IExtensionBase) v1_0).dispatchKeyEvent(p4);
                        if (v1_2) {
                            break;
                        }
                    }
                    v0_1++;
                }
            }
            return v1_2;
        }
        org.hndteam.deltarune.Gamepad.handleKeyEvent(p4);
        return super.dispatchKeyEvent(p4);
    }

    public void doSetup(String p10)
    {
        java.io.InputStream v0_2 = new StringBuilder("doSetup called - ");
        v0_2.append(p10);
        android.util.Log.d("yoyo", v0_2.toString());
        if (org.hndteam.deltarune.RunnerActivity.mYYPrefs == null) {
            java.io.InputStream v0_1 = 0;
            try {
                int v2_2 = this.getPackageManager().getApplicationInfo(this.getComponentName().getPackageName(), 128).metaData;
                try {
                    StringBuilder v3_3 = new java.util.zip.ZipFile(p10);
                    java.io.InputStream v10_2 = v3_3.entries();
                } catch (java.io.InputStream v10_1) {
                    StringBuilder v3_5 = new StringBuilder("Exception while setting up Ini");
                    v3_5.append(v10_1.toString());
                    android.util.Log.d("yoyo", v3_5.toString());
                    org.hndteam.deltarune.RunnerActivity.mYYPrefs = new org.hndteam.deltarune.IniBundle(v2_2, v0_1, "Android");
                }
                while (v10_2.hasMoreElements()) {
                    java.util.zip.ZipEntry v4_3 = ((java.util.zip.ZipEntry) v10_2.nextElement());
                    if (v4_3.getName().indexOf(".ini") > 0) {
                        java.io.InputStream v10_6 = new StringBuilder();
                        v10_6.append("found INI file - ");
                        v10_6.append(v4_3.getName());
                        android.util.Log.d("yoyo", v10_6.toString());
                        v0_1 = v3_3.getInputStream(v4_3);
                        break;
                    }
                }
            } catch (java.io.InputStream v10_1) {
                v2_2 = 0;
            }
        }
        this.setupExtensions();
        org.hndteam.deltarune.Gamepad.Initialise();
        this.RestrictOrientation(0, 0, 0, 0, 1);
        org.hndteam.deltarune.DemoRenderer.m_state = org.hndteam.deltarune.DemoRenderer$eState.WaitOnTimer;
        return;
    }

    public int getDeviceDefaultOrientation()
    {
        try {
            if (Class.forName("android.view.Display").getDeclaredMethod("getRotation", 0) != null) {
                int v1_2 = ((android.view.WindowManager) this.getSystemService("window"));
                android.content.res.Configuration v2_1 = this.getResources().getConfiguration();
                int v1_4 = v1_2.getDefaultDisplay().getRotation();
                if ((((v1_4 == 0) || (v1_4 == 2)) && (v2_1.orientation == 2)) || (((v1_4 == 1) || (v1_4 == 3)) && (v2_1.orientation == 1))) {
                    return 2;
                }
            }
        } catch (int v1_5) {
            android.content.res.Configuration v2_3 = new StringBuilder("ERROR: Enumerating API level ");
            v2_3.append(v1_5.getMessage());
            android.util.Log.i("yoyo", v2_3.toString());
        }
        return 1;
    }

    public float getRefreshRate()
    {
        int v0_2 = this.getWindowManager().getDefaultDisplay().getRefreshRate();
        if (v0_2 < 1092616192) {
            v0_2 = 1114636288;
        }
        return v0_2;
    }

    public boolean isTablet()
    {
        int v0 = 0;
        try {
            String v1_5 = this.getResources().getDisplayMetrics();
        } catch (Throwable) {
            android.util.Log.i("yoyo", "Failed to compute screen size");
            return 0;
        }
        if (Math.sqrt(((double) (((((float) v1_5.widthPixels) / v1_5.xdpi) * (((float) v1_5.widthPixels) / v1_5.xdpi)) + ((((float) v1_5.heightPixels) / v1_5.ydpi) * (((float) v1_5.heightPixels) / v1_5.ydpi))))) >= 4618441417868443648) {
            v0 = 1;
        }
        return v0;
    }

    public void onAccuracyChanged(android.hardware.Sensor p1, int p2)
    {
        return;
    }

    public void onActivityResult(int p5, int p6, android.content.Intent p7)
    {
        int v0_2 = new StringBuilder("Got activity result: ");
        v0_2.append(p6);
        android.util.Log.i("yoyo", v0_2.toString());
        super.onActivityResult(p5, p6, p7);
        if (org.hndteam.deltarune.RunnerActivity.mExtension != null) {
            int v0_1 = 0;
            while(true) {
                org.hndteam.deltarune.IExtensionBase v2_0 = org.hndteam.deltarune.RunnerActivity.mExtension;
                if (v0_1 >= v2_0.length) {
                    break;
                }
                org.hndteam.deltarune.IExtensionBase v2_1 = v2_0[v0_1];
                if ((v2_1 instanceof org.hndteam.deltarune.IExtensionBase)) {
                    ((org.hndteam.deltarune.IExtensionBase) v2_1).onActivityResult(p5, p6, p7);
                }
                v0_1++;
            }
        }
        this.setupUiVisibility();
        this.setupUiVisibilityDelayed();
        android.util.Log.i("yoyo", "End Got activity result");
        return;
    }

    public void onConfigurationChanged(android.content.res.Configuration p5)
    {
        super.onConfigurationChanged(p5);
        org.hndteam.deltarune.RunnerActivity.Orientation = this.GetOrientation();
        org.hndteam.deltarune.IExtensionBase v0_5 = this.GetKeyboardController();
        int v1 = 0;
        if (v0_5 != null) {
            int v3 = 1;
            if (this.getResources().getConfiguration().hardKeyboardHidden != 1) {
                v3 = 0;
            }
            v0_5.SetPhysicalKeyboardConnected(v3);
        }
        if (org.hndteam.deltarune.RunnerActivity.mExtension != null) {
            while(true) {
                org.hndteam.deltarune.IExtensionBase v0_1 = org.hndteam.deltarune.RunnerActivity.mExtension;
                if (v1 >= v0_1.length) {
                    break;
                }
                org.hndteam.deltarune.IExtensionBase v0_3 = v0_1[v1];
                if ((v0_3 instanceof org.hndteam.deltarune.IExtensionBase)) {
                    ((org.hndteam.deltarune.IExtensionBase) v0_3).onConfigurationChanged(p5);
                }
                v1++;
            }
        }
        return;
    }

    public void onCreate(android.os.Bundle p6)
    {
        String v0_0 = 1;
        this.requestWindowFeature(1);
        org.hndteam.deltarune.RunnerActivity.ViewHandler = new android.os.Handler();
        android.util.Log.i("yoyo", "onCreate");
        super.onCreate(p6);
        org.hndteam.deltarune.RunnerActivity.chapter = this.getIntent().getStringExtra("chapter");
        if (!com.yoyogames.runner.RunnerJNILib.ms_loadLibraryFailed) {
            com.yoyogames.runner.RunnerJNILib.Init();
        }
        if (org.hndteam.deltarune.RunnerActivity.chapter != null) {
            String v6_14 = new StringBuilder("Chapter: ");
            v6_14.append(org.hndteam.deltarune.RunnerActivity.chapter);
            android.util.Log.d("yoyo", v6_14.toString());
        } else {
            android.util.Log.d("yoyo", "Chapter: null");
        }
        com.yoyogames.runner.RunnerJNILib.Init(this);
        this.checkIsYoYoRunner();
        try {
            org.hndteam.deltarune.RunnerActivity.m_versionName = this.getPackageManager().getPackageInfo(this.getPackageName(), 0).versionName;
        } catch (int v1_32) {
            org.hndteam.deltarune.RunnerActivity.m_versionName = "1.0.xxx";
            android.util.Log.v("yoyo", v1_32.getMessage());
        }
        com.yoyogames.runner.RunnerJNILib.ms_versionName = org.hndteam.deltarune.RunnerActivity.m_versionName;
        int v1_37 = new StringBuilder("###@@@@!!!~~~~###### versionName - ");
        v1_37.append(org.hndteam.deltarune.RunnerActivity.m_versionName);
        android.util.Log.i("yoyo", v1_37.toString());
        int v1_41 = this.getResources().getConfiguration().orientation;
        if (v1_41 == 0) {
            org.hndteam.deltarune.RunnerActivity.Orientation = 1;
        } else {
            if (v1_41 == 1) {
                org.hndteam.deltarune.RunnerActivity.Orientation = 1;
            } else {
                org.hndteam.deltarune.RunnerActivity.Orientation = 0;
            }
        }
        int v1_6;
        org.hndteam.deltarune.RunnerActivity.CurrentActivity = this;
        int v1_43 = this.getWindowManager().getDefaultDisplay();
        org.hndteam.deltarune.RunnerActivity.DisplayWidth = v1_43.getWidth();
        org.hndteam.deltarune.RunnerActivity.DisplayHeight = v1_43.getHeight();
        int v1_47 = ((android.hardware.SensorManager) this.getSystemService("sensor"));
        this.mSensorManager = v1_47;
        int v1_48 = v1_47.getDefaultSensor(1);
        this.mAccelerometer = v1_48;
        this.mSensorManager.registerListener(this, v1_48, 1);
        org.hndteam.deltarune.RunnerActivity.DefaultOrientation = this.getDeviceDefaultOrientation();
        int v1_51 = new StringBuilder("###@@@@!!!~~~~###### default orientation - ");
        v1_51.append(org.hndteam.deltarune.RunnerActivity.DefaultOrientation);
        android.util.Log.i("yoyo", v1_51.toString());
        this.setupIniFile();
        this.setupExtensions();
        this.checkXPeriaPlay();
        com.yoyogames.runner.RunnerJNILib.CallExtensionFunction("GooglePlayLicensingAsExt", "checkLicensing", 0, 0);
        android.util.Log.i("yoyo", "!!!!!!! Checking if APK Expansion file required...");
        if (!org.hndteam.deltarune.RunnerActivity.UseAPKExpansionFile) {
            v1_6 = 0;
        } else {
            int v1_5 = com.yoyogames.runner.RunnerJNILib.CallExtensionFunction("PlayAPKExpansionExtension", "StartAPKExpansionDownload", 0, 0);
            if (v1_5 == 0) {
            } else {
                v1_6 = ((Boolean) v1_5).booleanValue();
            }
        }
        if ((v1_6 == 0) || (org.hndteam.deltarune.RunnerActivity.HasRestarted)) {
            this.setupView();
        } else {
            com.yoyogames.runner.RunnerJNILib.CallExtensionFunction("PlayAPKExpansionExtension", "setupDownloadView", 0, 0);
        }
        int v1_10 = org.hndteam.deltarune.RunnerActivity.mYYPrefs;
        if (v1_10 == 0) {
            android.util.Log.i("yoyo", "No prefs set so not connecting receiver");
        } else {
            if (!v1_10.getBoolean("YYiCadeSupport")) {
                android.util.Log.i("yoyo", "Option not set so not connecting receiver");
            } else {
                android.util.Log.i("yoyo", "Registering receiver to receive bluetooth device connection messages");
                int v1_16 = new android.content.IntentFilter("android.bluetooth.device.action.ACL_CONNECTED");
                v1_16.addAction("android.bluetooth.device.action.ACL_DISCONNECTED");
                this.registerReceiver(this.mReceiver, v1_16);
            }
        }
        if (android.os.Build$VERSION.SDK_INT >= 19) {
            this.getWindow().getDecorView().setOnSystemUiVisibilityChangeListener(new org.hndteam.deltarune.RunnerActivity$4(this));
        }
        android.util.Log.i("yoyo", "!!!!!!! Using frame count timing if possible...");
        int v1_22 = new org.hndteam.deltarune.RunnerVsyncHandler();
        this.vsyncHandler = v1_22;
        v1_22.PostFrameCallback();
        int v1_23 = this.GetKeyboardController();
        if (v1_23 != 0) {
            if (this.getResources().getConfiguration().hardKeyboardHidden != 1) {
                v0_0 = 0;
            }
            v1_23.SetPhysicalKeyboardConnected(v0_0);
        }
        if (android.os.Build$VERSION.SDK_INT < 30) {
            this.maxRefreshRate = 60;
            this.selectedDisplayModeId = 0;
        } else {
            this.FindMaxRefreshRate();
        }
        com.yoyogames.runner.RunnerJNILib.mMaxRefreshRateSupported = this.maxRefreshRate;
        com.yoyogames.runner.RunnerJNILib.mGameSpeedControl = 60;
        com.yoyogames.runner.RunnerJNILib.mCurrentRefreshRate = this.maxRefreshRate;
        String v6_8 = new StringBuilder("[Display Frame Rate] Selected DisplayMode: ");
        v6_8.append(String.valueOf(this.selectedDisplayModeId));
        android.util.Log.i("yoyo", v6_8.toString());
        String v6_11 = new StringBuilder("[Display Frame Rate] Maximum reported refresh rate: ");
        v6_11.append(String.valueOf(this.maxRefreshRate));
        android.util.Log.i("yoyo", v6_11.toString());
        return;
    }

    protected android.app.Dialog onCreateDialog(int p4)
    {
        if (org.hndteam.deltarune.RunnerActivity.mExtension != null) {
            int v0_1 = 0;
            while(true) {
                android.app.Dialog v1_2 = org.hndteam.deltarune.RunnerActivity.mExtension;
                if (v0_1 < v1_2.length) {
                    android.app.Dialog v1_3 = v1_2[v0_1];
                    if ((v1_3 instanceof org.hndteam.deltarune.IExtensionBase)) {
                        android.app.Dialog v1_1 = ((org.hndteam.deltarune.IExtensionBase) v1_3).onCreateDialog(p4);
                        if (v1_1 != null) {
                            break;
                        }
                    }
                    v0_1++;
                }
            }
            return v1_1;
        }
        return 0;
    }

    public boolean onCreateOptionsMenu(android.view.Menu p5)
    {
        super.onCreateOptionsMenu(p5);
        if (org.hndteam.deltarune.RunnerActivity.mExtension != null) {
            int v0_1 = 0;
            while(true) {
                boolean v2_2 = org.hndteam.deltarune.RunnerActivity.mExtension;
                if (v0_1 < v2_2.length) {
                    boolean v2_3 = v2_2[v0_1];
                    if ((v2_3 instanceof org.hndteam.deltarune.IExtensionBase)) {
                        boolean v2_1 = ((org.hndteam.deltarune.IExtensionBase) v2_3).onCreateOptionsMenu(p5);
                        if (v2_1) {
                            break;
                        }
                    }
                    v0_1++;
                }
            }
            return v2_1;
        }
        return 0;
    }

    protected void onDestroy()
    {
        android.util.Log.i("yoyo", "onDestroy");
        super.onDestroy();
        if (org.hndteam.deltarune.RunnerActivity.mExtension != null) {
            String v0_16 = 0;
            while(true) {
                StringBuilder v3_8 = org.hndteam.deltarune.RunnerActivity.mExtension;
                if (v0_16 >= v3_8.length) {
                    break;
                }
                StringBuilder v3_6 = v3_8[v0_16];
                if ((v3_6 instanceof org.hndteam.deltarune.IExtensionBase)) {
                    ((org.hndteam.deltarune.IExtensionBase) v3_6).onDestroy();
                }
                v0_16++;
            }
        }
        String v0_1 = this.m_keyboardController;
        if ((v0_1 != null) && (v0_1.GetVirtualKeyboardVisible() == 1)) {
            this.m_keyboardController.VirtualKeyboardHide();
        }
        String v0_4 = org.hndteam.deltarune.RunnerActivity.mYYPrefs;
        if ((v0_4 != null) && (v0_4.getBoolean("YYiCadeSupport"))) {
            android.util.Log.i("yoyo", "Unregistering receiver");
            try {
                this.unregisterReceiver(this.mReceiver);
            } catch (String v0_8) {
                StringBuilder v3_3 = new StringBuilder("UnregisterReceiver Error: ");
                v3_3.append(v0_8.toString());
                android.util.Log.i("yoyo", v3_3.toString());
            }
        }
        String v0_13 = new StringBuilder("About to attempt kill of process in onDestroy::");
        v0_13.append(android.os.Process.myPid());
        android.util.Log.i("yoyo", v0_13.toString());
        android.os.Process.killProcess(android.os.Process.myPid());
        System.exit(0);
        return;
    }

    public boolean onKeyDown(int p11, android.view.KeyEvent p12)
    {
        int v1_3;
        int v0_0 = p12.getSource();
        if (p12.getDeviceId() <= 0) {
            v1_3 = 0;
        } else {
            v1_3 = 1;
        }
        int v4_0;
        if ((v0_0 & 257) != 257) {
            v4_0 = 0;
        } else {
            v4_0 = 1;
        }
        int v5_2;
        if ((v0_0 & 1025) != 1025) {
            v5_2 = 0;
        } else {
            v5_2 = 1;
        }
        int v6_2;
        if ((v0_0 & 16777232) != 16777232) {
            v6_2 = 0;
        } else {
            v6_2 = 1;
        }
        if (org.hndteam.deltarune.RunnerActivity.mExtension != null) {
            int v7_2 = 0;
            while(true) {
                boolean v8_0 = org.hndteam.deltarune.RunnerActivity.mExtension;
                if (v7_2 >= v8_0.length) {
                    break;
                }
                boolean v8_1 = v8_0[v7_2];
                if ((v8_1 instanceof org.hndteam.deltarune.IExtensionBase)) {
                    boolean v8_3 = ((org.hndteam.deltarune.IExtensionBase) v8_1).onKeyDown(p11, p12);
                    if (v8_3) {
                        return v8_3;
                    }
                }
                v7_2++;
            }
        }
        if ((v1_3 != 0) && ((v4_0 != 0) && ((v5_2 == 0) && (v6_2 == 0)))) {
            int v1_1 = this.GetKeyboardController();
            if (v1_1 != 0) {
                v1_1.OnPhysicalKeyboardKeyEvent(p11, p12);
            }
        }
        if ((p11) && ((v5_2 == 0) && (v6_2 == 0))) {
            com.yoyogames.runner.RunnerJNILib.KeyEvent(0, p11, p12.getUnicodeChar(), v0_0);
        }
        if (p11 != 4) {
            if ((p11 != 24) && ((p11 != 25) && ((p11 != 3) && ((p11 != 82) && (p11 < 79))))) {
                return 1;
            } else {
                this.setupUiVisibility();
                this.setupUiVisibilityDelayed();
                return super.onKeyDown(p11, p12);
            }
        } else {
            p12.startTracking();
            return 1;
        }
    }

    public boolean onKeyLongPress(int p4, android.view.KeyEvent p5)
    {
        if (org.hndteam.deltarune.RunnerActivity.mExtension != null) {
            int v0_1 = 0;
            while(true) {
                boolean v1_3 = org.hndteam.deltarune.RunnerActivity.mExtension;
                if (v0_1 < v1_3.length) {
                    boolean v1_0 = v1_3[v0_1];
                    if ((v1_0 instanceof org.hndteam.deltarune.IExtensionBase)) {
                        boolean v1_2 = ((org.hndteam.deltarune.IExtensionBase) v1_0).onKeyLongPress(p4, p5);
                        if (v1_2) {
                            break;
                        }
                    }
                    v0_1++;
                }
            }
            return v1_2;
        }
        if (p4 != 4) {
            return super.onKeyLongPress(p4, p5);
        } else {
            com.yoyogames.runner.RunnerJNILib.BackKeyLongPressEvent();
            return 1;
        }
    }

    public boolean onKeyUp(int p7, android.view.KeyEvent p8)
    {
        int v1_2;
        int v0_0 = p8.getSource();
        int v2 = 0;
        if ((v0_0 & 1025) != 1025) {
            v1_2 = 0;
        } else {
            v1_2 = 1;
        }
        int v0_2;
        if ((v0_0 & 16777232) != 16777232) {
            v0_2 = 0;
        } else {
            v0_2 = 1;
        }
        if (org.hndteam.deltarune.RunnerActivity.mExtension != null) {
            while(true) {
                boolean v4_1 = org.hndteam.deltarune.RunnerActivity.mExtension;
                if (v2 < v4_1.length) {
                    boolean v4_2 = v4_1[v2];
                    if ((v4_2 instanceof org.hndteam.deltarune.IExtensionBase)) {
                        boolean v4_4 = ((org.hndteam.deltarune.IExtensionBase) v4_2).onKeyUp(p7, p8);
                        if (v4_4) {
                            break;
                        }
                    }
                    v2++;
                }
            }
            return v4_4;
        }
        if ((v1_2 == 0) && (v0_2 == 0)) {
            com.yoyogames.runner.RunnerJNILib.KeyEvent(1, p7, p8.getUnicodeChar(), p8.getSource());
        }
        if ((p7 != 24) && ((p7 != 25) && ((p7 != 3) && ((p7 != 82) && (p7 < 79))))) {
            return 1;
        } else {
            return super.onKeyUp(p7, p8);
        }
    }

    public void onNewIntent(android.content.Intent p4)
    {
        super.onNewIntent(p4);
        if (org.hndteam.deltarune.RunnerActivity.mExtension != null) {
            int v0_1 = 0;
            while(true) {
                org.hndteam.deltarune.IExtensionBase v1_1 = org.hndteam.deltarune.RunnerActivity.mExtension;
                if (v0_1 >= v1_1.length) {
                    break;
                }
                org.hndteam.deltarune.IExtensionBase v1_2 = v1_1[v0_1];
                if ((v1_2 instanceof org.hndteam.deltarune.IExtensionBase)) {
                    ((org.hndteam.deltarune.IExtensionBase) v1_2).onNewIntent(p4);
                }
                v0_1++;
            }
        }
        return;
    }

    public boolean onOptionsItemSelected(android.view.MenuItem p4)
    {
        if (org.hndteam.deltarune.RunnerActivity.mExtension != null) {
            int v0_1 = 0;
            while(true) {
                boolean v1_2 = org.hndteam.deltarune.RunnerActivity.mExtension;
                if (v0_1 < v1_2.length) {
                    boolean v1_3 = v1_2[v0_1];
                    if ((v1_3 instanceof org.hndteam.deltarune.IExtensionBase)) {
                        boolean v1_1 = ((org.hndteam.deltarune.IExtensionBase) v1_3).onOptionsItemSelected(p4);
                        if (v1_1) {
                            break;
                        }
                    }
                    v0_1++;
                }
            }
            return v1_1;
        }
        p4.getItemId();
        return 1;
    }

    protected void onPause()
    {
        android.util.Log.i("yoyo", "onPause");
        super.onPause();
        if (this.mbAppSuspended) {
            android.util.Log.i("yoyo", "onPause - ignored due to already being paused");
        } else {
            this.mbAppSuspended = 1;
            com.yoyogames.runner.RunnerJNILib.mVideoPlayback.onPause();
            this.mSensorManager.unregisterListener(this);
            android.util.Log.i("yoyo", "Pausing the Runner");
            int v3 = 0;
            if (!com.yoyogames.runner.RunnerJNILib.ms_loadLibraryFailed) {
                com.yoyogames.runner.RunnerJNILib.Pause(0);
            }
            boolean v2_4 = org.hndteam.deltarune.RunnerActivity.mYYPrefs;
            if ((v2_4) && (v2_4.getBoolean("YYiCadeSupport"))) {
                android.util.Log.i("yoyo", "Unregistering receiver");
                try {
                    this.unregisterReceiver(this.mReceiver);
                } catch (boolean v2_8) {
                    StringBuilder v4_2 = new StringBuilder("UnregisterReceiver Error: ");
                    v4_2.append(v2_8.toString());
                    android.util.Log.i("yoyo", v4_2.toString());
                }
            }
            boolean v1_1 = this.mGLView;
            if (v1_1) {
                v1_1.onPause();
            }
            boolean v1_2 = this.mGLView;
            if ((v1_2) && (v1_2.mRenderer != null)) {
                this.mGLView.mRenderer.m_pauseRunner = 1;
            }
            com.yoyogames.runner.RunnerJNILib.StoreMP3State();
            com.yoyogames.runner.RunnerJNILib.StopMP3();
            if (org.hndteam.deltarune.RunnerActivity.mExtension != null) {
                while(true) {
                    boolean v1_7 = org.hndteam.deltarune.RunnerActivity.mExtension;
                    if (v3 >= v1_7.length) {
                        break;
                    }
                    boolean v1_13 = v1_7[v3];
                    if ((v1_13 instanceof org.hndteam.deltarune.IExtensionBase)) {
                        ((org.hndteam.deltarune.IExtensionBase) v1_13).onPause();
                    }
                    v3++;
                }
            }
            org.hndteam.deltarune.DemoRenderer.elapsedVsyncs = -1;
            boolean v1_9 = this.vsyncHandler;
            if (v1_9) {
                ((org.hndteam.deltarune.RunnerVsyncHandler) v1_9).RemoveFrameCallback();
            }
            boolean v1_11 = this.m_keyboardController;
            if ((v1_11) && (v1_11.GetVirtualKeyboardVisible() == 1)) {
                this.m_keyboardController.VirtualKeyboardHide();
            }
        }
        return;
    }

    public void onRequestPermissionsResult(int p7, String[] p8, int[] p9)
    {
        org.hndteam.deltarune.IExtensionBase v0_3 = new StringBuilder("onRequestPermissionsResult ");
        v0_3.append(p7);
        v0_3.append(" returned with: ");
        v0_3.append(p8.toString());
        v0_3.append(" results:");
        v0_3.append(p9.toString());
        android.util.Log.i("yoyo", v0_3.toString());
        org.hndteam.deltarune.IExtensionBase v0_4 = com.yoyogames.runner.RunnerJNILib.jCreateDsMap(0, 0, 0);
        com.yoyogames.runner.RunnerJNILib.DsMapAddString(v0_4, "type", "permission_request_result");
        int v1_4 = 0;
        boolean v2_1 = 0;
        while (v2_1 < p9.length) {
            double v4_1;
            if (p9[v2_1] != 0) {
                v4_1 = 0;
            } else {
                v4_1 = 1;
            }
            com.yoyogames.runner.RunnerJNILib.DsMapAddDouble(v0_4, p8[v2_1], ((double) v4_1));
            v2_1++;
        }
        com.yoyogames.runner.RunnerJNILib.CreateAsynEventWithDSMap(v0_4, this.EVENT_OTHER_SYSTEM_EVENT);
        if (org.hndteam.deltarune.RunnerActivity.mExtension != null) {
            while(true) {
                org.hndteam.deltarune.IExtensionBase v0_6 = org.hndteam.deltarune.RunnerActivity.mExtension;
                if (v1_4 >= v0_6.length) {
                    break;
                }
                org.hndteam.deltarune.IExtensionBase v0_7 = v0_6[v1_4];
                if ((v0_7 instanceof org.hndteam.deltarune.IExtensionBase)) {
                    ((org.hndteam.deltarune.IExtensionBase) v0_7).onRequestPermissionsResult(p7, p8, p9);
                }
                v1_4++;
            }
        }
        super.onRequestPermissionsResult(p7, p8, p9);
        return;
    }

    protected void onRestart()
    {
        android.util.Log.i("yoyo", "onRestart");
        super.onRestart();
        if (org.hndteam.deltarune.RunnerActivity.mExtension != null) {
            int v0_1 = 0;
            while(true) {
                org.hndteam.deltarune.IExtensionBase v1_3 = org.hndteam.deltarune.RunnerActivity.mExtension;
                if (v0_1 >= v1_3.length) {
                    break;
                }
                org.hndteam.deltarune.IExtensionBase v1_1 = v1_3[v0_1];
                if ((v1_1 instanceof org.hndteam.deltarune.IExtensionBase)) {
                    ((org.hndteam.deltarune.IExtensionBase) v1_1).onRestart();
                }
                v0_1++;
            }
        }
        return;
    }

    protected void onResume()
    {
        android.util.Log.i("yoyo", "onResume");
        super.onResume();
        if (!this.mbAppSuspended) {
            android.util.Log.i("yoyo", "onResume ignored due to not being paused");
        } else {
            int v2_1 = 0;
            this.mbAppSuspended = 0;
            com.yoyogames.runner.RunnerJNILib.mVideoPlayback.onResume();
            this.setupUiVisibility();
            this.setupUiVisibilityDelayed();
            int v3_2 = com.yoyogames.runner.RunnerJNILib.jCreateDsMap(0, 0, 0);
            com.yoyogames.runner.RunnerJNILib.DsMapAddString(v3_2, "event_type", "onResume");
            com.yoyogames.runner.RunnerJNILib.CreateAsynEventWithDSMap(v3_2, 75);
            org.hndteam.deltarune.IExtensionBase v1_2 = this.mGLView;
            if ((v1_2 != null) && ((v1_2.mRenderer != null) && (this.mGLView.mRenderer.m_pauseRunner == 1))) {
                android.util.Log.i("yoyo", "resumeApp");
                this.mGLView.onResume();
                this.mGLView.mRenderer.m_pauseRunner = 0;
            }
            if ((com.yoyogames.runner.RunnerJNILib.ms_context != null) && (!com.yoyogames.runner.RunnerJNILib.ms_loadLibraryFailed)) {
                android.util.Log.i("yoyo", "Resuming the C++ Runner/resetting GL state");
                com.yoyogames.runner.RunnerJNILib.Resume(0);
            }
            org.hndteam.deltarune.IExtensionBase v1_14 = org.hndteam.deltarune.RunnerActivity.mYYPrefs;
            if ((v1_14 != null) && (v1_14.getBoolean("YYiCadeSupport"))) {
                android.util.Log.i("yoyo", "Registering receiver to receive bluetooth device connection messages");
                int v0_2 = new android.content.IntentFilter("android.bluetooth.device.action.ACL_CONNECTED");
                v0_2.addAction("android.bluetooth.device.action.ACL_DISCONNECTED");
                this.registerReceiver(this.mReceiver, v0_2);
            }
            if (com.yoyogames.runner.RunnerJNILib.ms_context != null) {
                com.yoyogames.runner.RunnerJNILib.RestoreMP3State();
                com.yoyogames.runner.RunnerJNILib.onGamepadChange();
            }
            this.mSensorManager.registerListener(this, this.mAccelerometer, 1);
            if (org.hndteam.deltarune.RunnerActivity.mExtension != null) {
                int v0_6 = 0;
                while(true) {
                    org.hndteam.deltarune.IExtensionBase v1_22 = org.hndteam.deltarune.RunnerActivity.mExtension;
                    if (v0_6 >= v1_22.length) {
                        break;
                    }
                    org.hndteam.deltarune.IExtensionBase v1_23 = v1_22[v0_6];
                    if ((v1_23 instanceof org.hndteam.deltarune.IExtensionBase)) {
                        ((org.hndteam.deltarune.IExtensionBase) v1_23).onResume();
                    }
                    v0_6++;
                }
            }
            int v0_7 = this.vsyncHandler;
            if (v0_7 != 0) {
                ((org.hndteam.deltarune.RunnerVsyncHandler) v0_7).PostFrameCallback();
            }
            while (v2_1 < 10) {
                com.yoyogames.runner.RunnerJNILib.TouchEvent(1, v2_1, -887581057, -887581057);
                v2_1++;
            }
        }
        return;
    }

    public void onSensorChanged(android.hardware.SensorEvent p6)
    {
        if (org.hndteam.deltarune.RunnerActivity.DefaultOrientation == 2) {
            org.hndteam.deltarune.RunnerActivity.AccelX = (p6.values[1] / 1092413450);
            org.hndteam.deltarune.RunnerActivity.AccelY = ((- p6.values[0]) / 1092413450);
            org.hndteam.deltarune.RunnerActivity.AccelZ = (p6.values[2] / 1092413450);
        } else {
            org.hndteam.deltarune.RunnerActivity.AccelX = (p6.values[0] / 1092413450);
            org.hndteam.deltarune.RunnerActivity.AccelY = (p6.values[1] / 1092413450);
            org.hndteam.deltarune.RunnerActivity.AccelZ = (p6.values[2] / 1092413450);
        }
        return;
    }

    protected void onStart()
    {
        android.util.Log.i("yoyo", "onStart");
        super.onStart();
        if (org.hndteam.deltarune.RunnerActivity.mExtension != null) {
            int v0_1 = 0;
            while(true) {
                org.hndteam.deltarune.IExtensionBase v1_3 = org.hndteam.deltarune.RunnerActivity.mExtension;
                if (v0_1 >= v1_3.length) {
                    break;
                }
                org.hndteam.deltarune.IExtensionBase v1_1 = v1_3[v0_1];
                if ((v1_1 instanceof org.hndteam.deltarune.IExtensionBase)) {
                    ((org.hndteam.deltarune.IExtensionBase) v1_1).onStart();
                }
                v0_1++;
            }
        }
        return;
    }

    protected void onStop()
    {
        android.util.Log.i("yoyo", "onStop");
        super.onStop();
        if (org.hndteam.deltarune.RunnerActivity.mExtension != null) {
            int v0_4 = 0;
            while(true) {
                org.hndteam.deltarune.IExtensionBase v1_4 = org.hndteam.deltarune.RunnerActivity.mExtension;
                if (v0_4 >= v1_4.length) {
                    break;
                }
                org.hndteam.deltarune.IExtensionBase v1_2 = v1_4[v0_4];
                if ((v1_2 instanceof org.hndteam.deltarune.IExtensionBase)) {
                    ((org.hndteam.deltarune.IExtensionBase) v1_2).onStop();
                }
                v0_4++;
            }
        }
        int v0_1 = this.m_keyboardController;
        if ((v0_1 != 0) && (v0_1.GetVirtualKeyboardVisible() == 1)) {
            this.m_keyboardController.VirtualKeyboardHide();
        }
        return;
    }

    public void onWindowFocusChanged(boolean p4)
    {
        int v0_5 = new StringBuilder("onWindowFocusChanged(");
        v0_5.append(p4);
        v0_5.append("|");
        v0_5.append(org.hndteam.deltarune.RunnerActivity.FocusOverride);
        v0_5.append(")");
        android.util.Log.i("yoyo", v0_5.toString());
        super.onWindowFocusChanged(p4);
        if (!com.yoyogames.runner.RunnerJNILib.ms_exitcalled) {
            org.hndteam.deltarune.RunnerActivity.HasFocus = (org.hndteam.deltarune.RunnerActivity.FocusOverride | p4);
            int v0_6 = 0;
            org.hndteam.deltarune.RunnerActivity.FocusOverride = 0;
            this.setupUiVisibility();
            this.setupUiVisibilityDelayed();
            if (org.hndteam.deltarune.RunnerActivity.mExtension != null) {
                while(true) {
                    org.hndteam.deltarune.IExtensionBase v1_3 = org.hndteam.deltarune.RunnerActivity.mExtension;
                    if (v0_6 >= v1_3.length) {
                        break;
                    }
                    org.hndteam.deltarune.IExtensionBase v1_4 = v1_3[v0_6];
                    if ((v1_4 instanceof org.hndteam.deltarune.IExtensionBase)) {
                        ((org.hndteam.deltarune.IExtensionBase) v1_4).onWindowFocusChanged(p4);
                    }
                    v0_6++;
                }
            }
            return;
        } else {
            android.util.Log.i("yoyo", "Ignoring focus change as we are exiting");
            return;
        }
    }

    protected void resumeApp()
    {
        return;
    }

    public void setupIniFile()
    {
        String v0_4 = this.getComponentName().getPackageName();
        StringBuilder v1_4 = new StringBuilder("#####!!!! package name is ");
        v1_4.append(v0_4);
        android.util.Log.i("yoyo", v1_4.toString());
        if (!v0_4.equals("com.yoyogames.runner")) {
            android.util.Log.i("yoyo", "Loading INI from manifest file");
            try {
                String v3_2 = this.getPackageManager().getApplicationInfo(this.getComponentName().getPackageName(), 128).metaData;
            } catch (String v3_3) {
                StringBuilder v5_2 = new StringBuilder("Exception while setting up Ini");
                v5_2.append(v3_3.toString());
                android.util.Log.d("yoyo", v5_2.toString());
                v3_2 = 0;
            }
            org.hndteam.deltarune.RunnerActivity.mYYPrefs = new org.hndteam.deltarune.IniBundle(v3_2, 0, "Android");
            android.util.Log.i("yoyo", "INI loaded from AndroidManifest.xml");
        } else {
            try {
                this.getPackageManager().getApplicationInfo(this.getComponentName().getPackageName(), 128);
                org.hndteam.deltarune.RunnerActivity.mYYPrefs = org.hndteam.deltarune.IniBundle.DoSetupIniFile(this, "Android");
                android.util.Log.i("yoyo", "INI loaded from assets/Options.INI");
            } catch (String v0_9) {
                StringBuilder v1_5 = new StringBuilder("Exception while setting up Ini");
                v1_5.append(v0_9.toString());
                android.util.Log.d("yoyo", v1_5.toString());
            }
        }
        return;
    }

    public void setupUiVisibility()
    {
        if (this.mGLView != null) {
            int v0_3 = 1;
            try {
                int v1_5 = new Class[1];
                v1_5[0] = Integer.TYPE;
                org.hndteam.deltarune.RunnerActivity.mSetSystemUiVisibility = android.view.View.getMethod("setSystemUiVisibility", v1_5);
            } catch (int v0_4) {
                int v1_4 = new StringBuilder("Exception while getting setSystemUiVisibility :: ");
                v1_4.append(v0_4.toString());
                android.util.Log.i("yoyo", v1_4.toString());
            }
            if (android.os.Build$VERSION.SDK_INT >= 19) {
                int v0_1 = org.hndteam.deltarune.RunnerActivity.UIVisibilityFlags;
                if ((v0_1 & 256) != 0) {
                    this.ourSetSystemUiVisibility((v0_1 & -257));
                }
                v0_3 = org.hndteam.deltarune.RunnerActivity.UIVisibilityFlags;
            }
            this.ourSetSystemUiVisibility(v0_3);
        }
        return;
    }

    public void setupUiVisibilityDelayed()
    {
        this.mRestoreImmersiveModeHandler.postDelayed(this.restoreImmersiveModeRunnable, 500);
        return;
    }

    public void setupView()
    {
        android.util.Log.i("yoyo", " + + + + setupView + + + +");
        this.setContentView(org.hndteam.deltarune.R$layout.main);
        this.mGLView = ((org.hndteam.deltarune.DemoGLSurfaceView) this.findViewById(org.hndteam.deltarune.R$id.demogl));
        this.setupUiVisibility();
        this.setupUiVisibilityDelayed();
        org.hndteam.deltarune.RunnerVsyncHandler v0_1 = this.vsyncHandler;
        if (v0_1 != null) {
            ((org.hndteam.deltarune.RunnerVsyncHandler) v0_1).PostFrameCallback();
        }
        return;
    }

    public void surfaceChanged(android.view.SurfaceHolder p2, int p3, int p4, int p5)
    {
        org.hndteam.deltarune.DemoGLSurfaceView v0 = this.mGLView;
        if (v0 != null) {
            v0.surfaceChanged(p2, p3, p4, p5);
            if (com.yoyogames.runner.RunnerJNILib.mGameSpeedControl != 0) {
                this.SetGLViewFrameRate(((float) com.yoyogames.runner.RunnerJNILib.mGameSpeedControl));
            }
        }
        return;
    }

    public void surfaceCreated(android.view.SurfaceHolder p2)
    {
        org.hndteam.deltarune.DemoGLSurfaceView v0 = this.mGLView;
        if (v0 != null) {
            v0.surfaceCreated(p2);
            if (com.yoyogames.runner.RunnerJNILib.mGameSpeedControl != 0) {
                this.SetGLViewFrameRate(((float) com.yoyogames.runner.RunnerJNILib.mGameSpeedControl));
            }
        }
        org.hndteam.deltarune.RunnerVsyncHandler v2_5 = this.vsyncHandler;
        if (v2_5 != null) {
            ((org.hndteam.deltarune.RunnerVsyncHandler) v2_5).PostFrameCallback();
        }
        return;
    }

    public void surfaceDestroyed(android.view.SurfaceHolder p2)
    {
        org.hndteam.deltarune.DemoGLSurfaceView v0 = this.mGLView;
        if (v0 != null) {
            v0.surfaceDestroyed(p2);
        }
        return;
    }

    public void updateDisplayModeForRefreshRate(int p6)
    {
        if (android.os.Build$VERSION.SDK_INT >= 30) {
            try {
                if (!org.hndteam.deltarune.RunnerActivity.DisplayUpdatePending.get()) {
                    android.view.Display$Mode v3_0 = this.selectClosestDisplayModeForRefreshRate(p6);
                    if (v3_0 != null) {
                        if (v3_0 == null) {
                            StringBuilder v2_1 = new StringBuilder("[updateDisplayModeForRefreshRate] Error: could not find a matching mode for refreshRate = ");
                            v2_1.append(String.valueOf(p6));
                            android.util.Log.i("yoyo", v2_1.toString());
                        } else {
                            org.hndteam.deltarune.RunnerActivity.DisplayUpdatePending.set(1);
                            if (android.os.Looper.getMainLooper() != null) {
                                org.hndteam.deltarune.RunnerActivity.CurrentActivity.runOnUiThread(new org.hndteam.deltarune.RunnerActivity$3(this, v3_0));
                            }
                        }
                    } else {
                        org.hndteam.deltarune.RunnerActivity$3 v1_5 = new StringBuilder("[updateDisplayModeForRefreshRate] Error: could not find supported DM for requested rate: ");
                        v1_5.append(String.valueOf(p6));
                        android.util.Log.i("yoyo", v1_5.toString());
                        org.hndteam.deltarune.RunnerActivity.DisplayUpdatePending.set(0);
                        return;
                    }
                } else {
                    android.util.Log.i("yoyo", "[updateDisplayModeForRefreshRate] Error: request discarded, another update is pending already.");
                    return;
                }
            } catch (org.hndteam.deltarune.RunnerActivity v6_10) {
                org.hndteam.deltarune.RunnerActivity$3 v1_8 = new StringBuilder("[updateDisplayModeForRefreshRate] Error: ");
                v1_8.append(v6_10.getMessage());
                android.util.Log.i("yoyo", v1_8.toString());
            }
        }
        return;
    }
}
