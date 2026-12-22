package org.hndteam.deltarune;
public class DemoRenderer implements android.opengl.GLSurfaceView$Renderer {
    public static volatile int elapsedVsyncs = 255;
    public static final String kGameAssetsDROID = "GameAssetsDROID.zip";
    public static String m_apkFilePath = "";
    public static int m_defaultFrameBuffer = 255;
    public static String m_saveFilesDir;
    public static org.hndteam.deltarune.DemoRenderer$eState m_state;
    public static boolean ms_displayedLoadLibraryFailed;
    private java.util.Map localeMap;
    public boolean m_RequestedPermissions;
    private int m_SplashFillColour;
    private int m_SplashFillMode;
    private android.content.Context m_context;
    private int m_height;
    private String m_packageName;
    public boolean m_pauseRunner;
    public float m_refreshRate;
    public int m_renderCount;
    private int m_texHeight;
    private int m_texRawHeight;
    private int m_texRawWidth;
    private int m_texWidth;
    private int m_width;
    private long splashEndTime;

    static DemoRenderer()
    {
        return;
    }

    public DemoRenderer(android.content.Context p4)
    {
        this.m_SplashFillMode = 0;
        this.m_SplashFillColour = 0;
        this.m_RequestedPermissions = 0;
        this.m_pauseRunner = 0;
        this.splashEndTime = 0;
        this.m_refreshRate = 1114636288;
        this.m_context = p4;
        org.hndteam.deltarune.DemoRenderer.m_state = org.hndteam.deltarune.DemoRenderer$eState.Startup;
        this.m_renderCount = 0;
        this.m_packageName = this.m_context.getPackageName();
        return;
    }

    private float GetRefreshRate()
    {
        return ((float) com.yoyogames.runner.RunnerJNILib.mCurrentRefreshRate);
    }

    public static void WaitForVsync()
    {
        String v0_0 = System.nanoTime();
        while ((org.hndteam.deltarune.DemoRenderer.elapsedVsyncs != -1) && (org.hndteam.deltarune.DemoRenderer.elapsedVsyncs == org.hndteam.deltarune.DemoRenderer.elapsedVsyncs)) {
            if ((System.nanoTime() - v0_0) > 100000000) {
                android.util.Log.i("yoyo", "vsync timeout...");
                break;
            }
        }
        return;
    }

    private int getNextPow2(int p2)
    {
        int v2_1 = (p2 - 1);
        int v2_3 = (v2_1 | (v2_1 >> 1));
        int v2_4 = (v2_3 | (v2_3 >> 2));
        int v2_5 = (v2_4 | (v2_4 >> 4));
        int v2_6 = (v2_5 | (v2_5 >> 8));
        int v2_2 = (v2_6 | (v2_6 >> 16));
        int v0_1 = (v2_2 + 1);
        if (v0_1 == 0) {
            v0_1 = (v2_2 + 2);
        }
        return v0_1;
    }

    private void initCountryCodeMapping()
    {
        String[] v0 = java.util.Locale.getISOCountries();
        this.localeMap = new java.util.HashMap(v0.length);
        int v1_2 = v0.length;
        int v2_0 = 0;
        while (v2_0 < v1_2) {
            java.util.Locale v4_1 = new java.util.Locale("", v0[v2_0]);
            this.localeMap.put(v4_1.getISO3Country().toUpperCase(java.util.Locale.US), v4_1);
            v2_0++;
        }
        return;
    }

    private String iso3CountryCodeToIso2CountryCode(String p2)
    {
        java.util.Locale v0_0 = this.localeMap;
        if (v0_0 != null) {
            java.util.Locale v0_2 = ((java.util.Locale) v0_0.get(p2));
            if (v0_2 != null) {
                p2 = v0_2.getCountry();
            }
        }
        return p2;
    }

    public java.io.InputStream getResourceAsReader(String p2)
    {
        System.out.println(p2);
        try {
            return this.m_context.getResources().getAssets().open(p2);
        } catch (Exception) {
            System.out.println("Exception while getting Resource");
            return 0;
        }
    }

    public int getScreenOrientation()
    {
        return this.m_context.getResources().getConfiguration().orientation;
    }

    public void onDrawFrame(javax.microedition.khronos.opengles.GL10 p21)
    {
        if (!com.yoyogames.runner.RunnerJNILib.ms_loadLibraryFailed) {
            if (!this.m_pauseRunner) {
                int v5_0 = 0;
                switch (org.hndteam.deltarune.DemoRenderer.m_state.ordinal()) {
                    case 0:
                        org.hndteam.deltarune.DemoRenderer.m_state = org.hndteam.deltarune.DemoRenderer$eState.Splash;
                        android.util.Log.i("yoyo", "State->Splash");
                        p21.glClearColor(0, 0, 0, 0);
                        p21.glClear(16384);
                        break;
                    case 1:
                        if (org.hndteam.deltarune.RunnerActivity.mYYPrefs != null) {
                            this.splashEndTime = (System.currentTimeMillis() + ((long) (org.hndteam.deltarune.RunnerActivity.mYYPrefs.getInt("SplashscreenTime") * 1000)));
                        } else {
                            this.splashEndTime = (System.currentTimeMillis() + 1000);
                        }
                        org.hndteam.deltarune.DemoRenderer$eState v0_32 = new StringBuilder("State->Splash    time: ");
                        v0_32.append(System.currentTimeMillis());
                        android.util.Log.i("yoyo", v0_32.toString());
                        org.hndteam.deltarune.DemoRenderer$eState v0_35 = new StringBuilder("State->Splash endTime: ");
                        v0_35.append(this.splashEndTime);
                        android.util.Log.i("yoyo", v0_35.toString());
                        if (!org.hndteam.deltarune.RunnerActivity.UseAPKExpansionFile) {
                            android.util.Log.i("yoyo", "State->InitRunner");
                            org.hndteam.deltarune.DemoRenderer.m_state = org.hndteam.deltarune.DemoRenderer$eState.InitRunner;
                        } else {
                            org.hndteam.deltarune.DemoRenderer.m_state = org.hndteam.deltarune.DemoRenderer$eState.APKExpansionDownload;
                            android.util.Log.i("yoyo", "State->APKExpansionDownload");
                        }
                        com.yoyogames.runner.RunnerJNILib.RenderSplash(this.m_width, this.m_height, this.m_texRawWidth, this.m_texRawHeight, this.m_texWidth, this.m_texHeight, this.m_SplashFillMode, this.m_SplashFillColour);
                        break;
                    case 2:
                        com.yoyogames.runner.RunnerJNILib.RenderSplash(this.m_width, this.m_height, this.m_texRawWidth, this.m_texRawHeight, this.m_texWidth, this.m_texHeight, this.m_SplashFillMode, this.m_SplashFillColour);
                        break;
                    case 3:
                        com.yoyogames.runner.RunnerJNILib.RenderSplash(this.m_width, this.m_height, this.m_texRawWidth, this.m_texRawHeight, this.m_texWidth, this.m_texHeight, this.m_SplashFillMode, this.m_SplashFillColour);
                        if (!org.hndteam.deltarune.RunnerActivity.APKExpansionFileReady) {
                        } else {
                            org.hndteam.deltarune.DemoRenderer.m_apkFilePath = ((String) com.yoyogames.runner.RunnerJNILib.CallExtensionFunction("PlayAPKExpansionExtension", "GetExpansionAPKFilename", 0, 0));
                            org.hndteam.deltarune.DemoRenderer$eState v0_21 = new StringBuilder("Download complete- path is:");
                            v0_21.append(org.hndteam.deltarune.DemoRenderer.m_apkFilePath);
                            android.util.Log.i("yoyo", v0_21.toString());
                            org.hndteam.deltarune.DemoRenderer.m_state = org.hndteam.deltarune.DemoRenderer$eState.InitRunner;
                        }
                        break;
                    case 4:
                        com.yoyogames.runner.RunnerJNILib.RenderSplash(this.m_width, this.m_height, this.m_texRawWidth, this.m_texRawHeight, this.m_texWidth, this.m_texHeight, this.m_SplashFillMode, this.m_SplashFillColour);
                        org.hndteam.deltarune.DemoRenderer.m_state = org.hndteam.deltarune.DemoRenderer$eState.WaitForDoStartup;
                        org.hndteam.deltarune.RunnerActivity.ViewHandler.post(new org.hndteam.deltarune.DemoRenderer$2(this));
                        break;
                    case 5:
                        com.yoyogames.runner.RunnerJNILib.RenderSplash(this.m_width, this.m_height, this.m_texRawWidth, this.m_texRawHeight, this.m_texWidth, this.m_texHeight, this.m_SplashFillMode, this.m_SplashFillColour);
                        break;
                    case 6:
                        com.yoyogames.runner.RunnerJNILib.RenderSplash(this.m_width, this.m_height, this.m_texRawWidth, this.m_texRawHeight, this.m_texWidth, this.m_texHeight, this.m_SplashFillMode, this.m_SplashFillColour);
                        if (System.currentTimeMillis() < this.splashEndTime) {
                        } else {
                            org.hndteam.deltarune.DemoRenderer.m_state = org.hndteam.deltarune.DemoRenderer$eState.DoStartup;
                        }
                        break;
                    case 7:
                        String v2_1 = new int[1];
                        p21.glDeleteTextures(1, v2_1, 0);
                        if (org.hndteam.deltarune.RunnerActivity.mYYPrefs != null) {
                            org.hndteam.deltarune.DemoRenderer$eState v0_3 = new StringBuilder("Sleepmargin: ");
                            v0_3.append(org.hndteam.deltarune.RunnerActivity.mYYPrefs.getInt("SleepMargin"));
                            android.util.Log.i("yoyo", v0_3.toString());
                            com.yoyogames.runner.RunnerJNILib.Startup(org.hndteam.deltarune.DemoRenderer.m_apkFilePath, org.hndteam.deltarune.DemoRenderer.m_saveFilesDir, this.m_packageName, org.hndteam.deltarune.RunnerActivity.mYYPrefs.getInt("SleepMargin"), org.hndteam.deltarune.RunnerActivity.UseDynamicAssetDelivery);
                        } else {
                            com.yoyogames.runner.RunnerJNILib.Startup(org.hndteam.deltarune.DemoRenderer.m_apkFilePath, org.hndteam.deltarune.DemoRenderer.m_saveFilesDir, this.m_packageName, 0, org.hndteam.deltarune.RunnerActivity.UseDynamicAssetDelivery);
                        }
                        com.yoyogames.runner.RunnerJNILib.OnDisplayFrequencyChanged();
                        org.hndteam.deltarune.DemoRenderer.m_state = org.hndteam.deltarune.DemoRenderer$eState.Process;
                        break;
                    case 8:
                        if (com.yoyogames.runner.RunnerJNILib.ms_exitcalled) {
                        } else {
                            if ((org.hndteam.deltarune.RunnerActivity.XPeriaPlay) && ((this.m_context.getResources().getConfiguration().navigation == 2) && (this.m_context.getResources().getConfiguration().navigationHidden == 1))) {
                                v5_0 = 1;
                            }
                            do {
                                if (com.yoyogames.runner.RunnerJNILib.UpdateGameSpeed()) {
                                    org.hndteam.deltarune.DemoRenderer$eState v0_54 = new StringBuilder("RunnerJNILib.mGameSpeedControl changed: ");
                                    v0_54.append(String.valueOf(com.yoyogames.runner.RunnerJNILib.mGameSpeedControl));
                                    android.util.Log.i("yoyo", v0_54.toString());
                                    org.hndteam.deltarune.RunnerActivity.CurrentActivity.updateDisplayModeForRefreshRate(com.yoyogames.runner.RunnerJNILib.mGameSpeedControl);
                                    if (com.yoyogames.runner.RunnerJNILib.mGameSpeedControl != 0) {
                                        org.hndteam.deltarune.RunnerActivity.CurrentActivity.SetGLViewFrameRate(((float) com.yoyogames.runner.RunnerJNILib.mGameSpeedControl));
                                    }
                                }
                                if (!org.hndteam.deltarune.RunnerActivity.DisplayUpdatePending.get()) {
                                    this.m_refreshRate = ((float) Math.round(this.GetRefreshRate()));
                                }
                                if ((!org.hndteam.deltarune.RunnerActivity.DisplayUpdatePending.get()) && (org.hndteam.deltarune.RunnerActivity.CurrentDisplayMode != null)) {
                                    this.m_refreshRate = androidx.print.PrintHelper$$ExternalSyntheticApiModelOutline0.m(org.hndteam.deltarune.RunnerActivity.CurrentDisplayMode);
                                }
                                org.hndteam.deltarune.DemoRenderer$eState v0_69 = com.yoyogames.runner.RunnerJNILib.Process(this.m_width, this.m_height, org.hndteam.deltarune.RunnerActivity.AccelX, org.hndteam.deltarune.RunnerActivity.AccelY, org.hndteam.deltarune.RunnerActivity.AccelZ, v5_0, org.hndteam.deltarune.RunnerActivity.Orientation, this.m_refreshRate);
                                if (v0_69 != null) {
                                    if (v0_69 == 2) {
                                        android.util.Log.i("yoyo", "RunnerJNILib.Process has returned that it is due to restart");
                                        org.hndteam.deltarune.DemoRenderer.m_state = org.hndteam.deltarune.DemoRenderer$eState.Startup;
                                        org.hndteam.deltarune.RunnerActivity.HasRestarted = 1;
                                    }
                                } else {
                                    android.util.Log.i("yoyo", "RunnerJNILib.Process returned 0");
                                    com.yoyogames.runner.RunnerJNILib.ExitApplication();
                                }
                            } while((!com.yoyogames.runner.RunnerJNILib.canFlip()) && (org.hndteam.deltarune.DemoRenderer.m_state == org.hndteam.deltarune.DemoRenderer$eState.Process));
                        }
                        break;
                    default:
                }
                this.m_renderCount = (this.m_renderCount - 1);
                return;
            } else {
                try {
                    Thread.sleep(100);
                } catch (org.hndteam.deltarune.DemoRenderer$eState v0_46) {
                    String v2_23 = v0_46;
                    android.util.Log.i("yoyo", "Paused runner has thrown an exception!");
                    v2_23.printStackTrace();
                }
                return;
            }
        } else {
            if (!org.hndteam.deltarune.DemoRenderer.ms_displayedLoadLibraryFailed) {
                org.hndteam.deltarune.DemoRenderer.ms_displayedLoadLibraryFailed = 1;
                org.hndteam.deltarune.RunnerActivity.ViewHandler.post(new org.hndteam.deltarune.DemoRenderer$1(this));
            }
            return;
        }
    }

    public void onSurfaceChanged(javax.microedition.khronos.opengles.GL10 p2, int p3, int p4)
    {
        this.m_width = p3;
        this.m_height = p4;
        p2.glViewport(0, 0, p3, p4);
        String v2_3 = new StringBuilder("onSurfaceChanged :: width=");
        v2_3.append(this.m_width);
        v2_3.append(" height=");
        v2_3.append(this.m_height);
        android.util.Log.i("yoyo", v2_3.toString());
        return;
    }

    public void onSurfaceCreated(javax.microedition.khronos.opengles.GL10 p7, javax.microedition.khronos.egl.EGLConfig p8)
    {
        if (org.hndteam.deltarune.DemoRenderer.m_state == org.hndteam.deltarune.DemoRenderer$eState.Startup) {
            if ((org.hndteam.deltarune.DemoRenderer.m_defaultFrameBuffer == -1) && ((p7 instanceof javax.microedition.khronos.opengles.GL11))) {
                String v8_2 = java.nio.IntBuffer.allocate(1);
                p7.glGetIntegerv(36006, v8_2);
                org.hndteam.deltarune.DemoRenderer.m_defaultFrameBuffer = v8_2.get(0);
                String v8_10 = new StringBuilder("Renderer instance is gl1.1, framebuffer object is: ");
                v8_10.append(org.hndteam.deltarune.DemoRenderer.m_defaultFrameBuffer);
                android.util.Log.i("yoyo", v8_10.toString());
            }
            String v8_17 = new StringBuilder();
            v8_17.append(this.m_context.getFilesDir().getAbsolutePath());
            v8_17.append("/");
            org.hndteam.deltarune.DemoRenderer.m_saveFilesDir = v8_17.toString();
            org.hndteam.deltarune.DemoRenderer.m_apkFilePath = 0;
            try {
                org.hndteam.deltarune.DemoRenderer.m_apkFilePath = this.m_context.getPackageManager().getApplicationInfo("org.hndteam.deltarune", 0).sourceDir;
                int v0_18 = new StringBuilder("APK File Path :: ");
                v0_18.append(org.hndteam.deltarune.DemoRenderer.m_apkFilePath);
                android.util.Log.i("yoyo", v0_18.toString());
                int v0_20 = new int[1];
                p7.glGenTextures(1, v0_20, 0);
                p7.glBindTexture(3553, v0_20[0]);
                p7.glTexParameterf(3553, 10241, 1175977984);
                p7.glTexParameterf(3553, 10240, 1175979008);
                android.graphics.Bitmap v7_39 = ((android.app.ActivityManager) this.m_context.getSystemService("activity")).getDeviceConfigurationInfo();
            } catch (android.graphics.Bitmap v7_40) {
                v7_40.printStackTrace();
                throw new RuntimeException("Unable to locate assets, aborting...");
            }
            if (v7_39.reqGlEsVersion < 131072) {
                int v0_27 = new StringBuilder("OpenGL ES-CM 1.1 is supported: ");
                v0_27.append(v7_39.reqGlEsVersion);
                android.util.Log.i("yoyo", v0_27.toString());
            } else {
                int v0_29 = new StringBuilder("OpenGL ES-2.0 is supported: ");
                v0_29.append(v7_39.reqGlEsVersion);
                android.util.Log.i("yoyo", v0_29.toString());
            }
            android.graphics.Bitmap v7_3;
            if (this.getScreenOrientation() != 2) {
                v7_3 = this.getResourceAsReader("portrait_splash.png");
            } else {
                v7_3 = this.getResourceAsReader("splash.png");
            }
            if (v7_3 != null) {
                try {
                    int v1_1 = new android.graphics.BitmapFactory$Options();
                    v1_1.inDither = 0;
                    v1_1.inPreferredConfig = android.graphics.Bitmap$Config.ARGB_8888;
                    String v8_1 = android.graphics.BitmapFactory.decodeStream(v7_3, 0, v1_1);
                    this.m_texWidth = v8_1.getWidth();
                    this.m_texHeight = v8_1.getHeight();
                    try {
                        v7_3.close();
                    } catch (java.io.IOException) {
                    }
                    if (org.hndteam.deltarune.RunnerActivity.mYYPrefs != null) {
                        this.m_SplashFillMode = org.hndteam.deltarune.RunnerActivity.mYYPrefs.getInt("SplashscreenFill", 2);
                        this.m_SplashFillColour = org.hndteam.deltarune.RunnerActivity.mYYPrefs.getInt("YYLaunchScreenBackgroundColour");
                    }
                    this.m_texRawWidth = this.getNextPow2(this.m_texWidth);
                    android.graphics.Bitmap v7_13 = this.getNextPow2(this.m_texHeight);
                    this.m_texRawHeight = v7_13;
                    android.opengl.GLUtils.texImage2D(3553, 0, android.graphics.Bitmap.createBitmap(this.m_texRawWidth, v7_13, android.graphics.Bitmap$Config.ARGB_8888), 0);
                    android.opengl.GLUtils.texSubImage2D(3553, 0, 0, 0, v8_1);
                    v8_1.recycle();
                } catch (String v8_3) {
                    try {
                        v7_3.close();
                    } catch (java.io.IOException) {
                    }
                    throw v8_3;
                }
            }
            this.initCountryCodeMapping();
            if (!com.yoyogames.runner.RunnerJNILib.ms_loadLibraryFailed) {
                com.yoyogames.runner.RunnerJNILib.SetKeyValue(0, org.hndteam.deltarune.RunnerActivity.CurrentActivity.isTablet(), "");
                com.yoyogames.runner.RunnerJNILib.SetKeyValue(1, 0, this.m_context.getCacheDir().getAbsolutePath());
                com.yoyogames.runner.RunnerJNILib.SetKeyValue(2, 0, java.util.Locale.getDefault().getLanguage());
                com.yoyogames.runner.RunnerJNILib.SetKeyValue(3, this.m_context.getResources().getDisplayMetrics().densityDpi, "");
                com.yoyogames.runner.RunnerJNILib.SetKeyValue(4, this.m_context.getResources().getDisplayMetrics().densityDpi, "");
                com.yoyogames.runner.RunnerJNILib.SetKeyValue(5, android.os.Build$VERSION.SDK_INT, android.os.Build$VERSION.RELEASE);
                try {
                    com.yoyogames.runner.RunnerJNILib.SetKeyValue(8, 0, this.iso3CountryCodeToIso2CountryCode(java.util.Locale.getDefault().getISO3Country()));
                } catch (java.util.MissingResourceException) {
                    com.yoyogames.runner.RunnerJNILib.SetKeyValue(8, 0, "zz");
                }
                return;
            } else {
                return;
            }
        } else {
            android.graphics.Bitmap v7_34 = new StringBuilder("onSurfaceCreated() aborted on re-create, state is currently ");
            v7_34.append(org.hndteam.deltarune.DemoRenderer.m_state);
            android.util.Log.i("yoyo", v7_34.toString());
            return;
        }
    }
}
