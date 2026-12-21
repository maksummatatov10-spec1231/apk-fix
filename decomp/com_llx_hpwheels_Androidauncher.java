package com.llx.hpwheels;
public class AndroidLauncher extends com.badlogic.gdx.backends.android.AndroidApplication implements com.doodlemobile.helper.DoodleAdsListener, com.zyb.loveball.LauncherListener {
    private static final String FLURRY_ID = "GF36PGGKJ575B8M74RKX";
    private com.zyb.loveball.listeners.FullScreenListener fullScreenListener;
    protected com.zyb.loveball.HelloZombieGame game;
    private boolean isVideoRewarded;
    private boolean isVideoStartShow;

    public AndroidLauncher()
    {
        this.isVideoStartShow = 0;
        this.isVideoRewarded = 0;
        return;
    }

    static synthetic void access$000(com.llx.hpwheels.AndroidLauncher p0)
    {
        p0.enterImmersiveMode();
        return;
    }

    private void enterImmersiveMode()
    {
        this.getWindow().getDecorView().setSystemUiVisibility(5894);
        return;
    }

    private void initDevice()
    {
        int v0_1 = new android.util.DisplayMetrics();
        this.getWindowManager().getDefaultDisplay().getMetrics(v0_1);
        com.zyb.loveball.assets.Configuration.screen_width = v0_1.widthPixels;
        com.zyb.loveball.assets.Configuration.screen_height = v0_1.heightPixels;
        com.zyb.loveball.assets.Configuration.device_name = android.os.Build.MODEL;
        if (!"MT25i".equals(com.zyb.loveball.assets.Configuration.device_name)) {
            com.zyb.loveball.assets.Configuration.numSamples = 4;
        } else {
            com.zyb.loveball.assets.Configuration.numSamples = 0;
        }
        int v0_8 = ((android.app.ActivityManager) this.getSystemService("activity"));
        String v2_1 = new android.app.ActivityManager$MemoryInfo();
        v0_8.getMemoryInfo(v2_1);
        com.zyb.loveball.assets.Configuration.availableMem = ((int) (((float) v2_1.availMem) / 1232348160));
        com.zyb.loveball.assets.Configuration.APILevel = android.os.Build$VERSION.SDK_INT;
        int v0_14 = new StringBuilder("availableMem : ");
        v0_14.append(com.zyb.loveball.assets.Configuration.availableMem);
        v0_14.append("  APILevel : ");
        v0_14.append(com.zyb.loveball.assets.Configuration.APILevel);
        android.util.Log.i("DeviceInfo:", v0_14.toString());
        com.zyb.loveball.assets.Configuration.init_device();
        if ((com.zyb.loveball.assets.Configuration.poor) && (com.zyb.loveball.assets.Configuration.numSamples == 4)) {
            com.zyb.loveball.assets.Configuration.numSamples = 2;
        }
        com.zyb.loveball.assets.Configuration.versionCode = com.llx.hpwheels.APKVersionCodeUtils.getVersionCode(this);
        int v0_21 = new StringBuilder("device name: ");
        v0_21.append(com.zyb.loveball.assets.Configuration.device_name);
        v0_21.append("  width ");
        v0_21.append(com.zyb.loveball.assets.Configuration.screen_width);
        v0_21.append("  height: ");
        v0_21.append(com.zyb.loveball.assets.Configuration.screen_height);
        v0_21.append("  VersionCode: ");
        v0_21.append(com.zyb.loveball.assets.Configuration.versionCode);
        android.util.Log.i("AndroidLauncher", v0_21.toString());
        return;
    }

    private void initImmersiveMode()
    {
        this.getWindow().getDecorView().setOnSystemUiVisibilityChangeListener(new com.llx.hpwheels.AndroidLauncher$2(this));
        this.enterImmersiveMode();
        return;
    }

    private void keyHash()
    {
        try {
            android.content.pm.Signature[] v0_2 = this.getPackageManager().getPackageInfo(this.getPackageName(), 64).signatures;
            int v1_1 = v0_2.length;
            int v3 = 0;
        } catch (java.security.NoSuchAlgorithmException) {
            return;
        }
        while (v3 < v1_1) {
            java.io.PrintStream v4_0 = v0_2[v3];
            String v5_1 = java.security.MessageDigest.getInstance("SHA");
            v5_1.update(v4_0.toByteArray());
            java.io.PrintStream v4_3 = android.util.Base64.encodeToString(v5_1.digest(), 0);
            String v6_1 = new StringBuilder();
            v6_1.append("KeyHash: ");
            v6_1.append(v4_3);
            System.out.println(v6_1.toString());
            String v5_4 = new StringBuilder();
            v5_4.append("class name: ");
            v5_4.append(this.getClass().getName());
            System.out.println(v5_4.toString());
            v3++;
        }
        return;
    }

    static synthetic android.view.WindowInsets lambda$requestSafeAreaTop$0(android.view.View p0, android.view.WindowInsets p1)
    {
        com.zyb.loveball.assets.Configuration.safeAreaTop = p1.getStableInsetTop();
        return p1;
    }

    private void requestSafeAreaTop()
    {
        if (android.os.Build$VERSION.SDK_INT >= 35) {
            this.getWindow().getDecorView().setOnApplyWindowInsetsListener(new com.llx.hpwheels.AndroidLauncher$$ExternalSyntheticLambda0());
        }
        return;
    }

    public void buy(int p1)
    {
        return;
    }

    public void checkDeviceHasNavigationBar(android.content.Context p7)
    {
        String v7_2;
        String v7_1 = p7.getResources();
        boolean v0_9 = v7_1.getIdentifier("config_showNavigationBar", "bool", "android");
        String v1_2 = 0;
        if (v0_9) {
            v7_2 = 0;
        } else {
            v7_2 = v7_1.getBoolean(v0_9);
        }
        try {
            boolean v0_1 = Class.forName("android.os.SystemProperties");
            Object[] v4_0 = new Class[1];
            v4_0[0] = String;
            boolean v2_1 = v0_1.getMethod("get", v4_0);
            Object[] v4_1 = new Object[1];
            v4_1[0] = "qemu.hw.mainkeys";
            boolean v0_4 = ((String) v2_1.invoke(v0_1, v4_1));
        } catch (Exception) {
            boolean v0_7 = new StringBuilder("hasNavigationBar: ");
            v0_7.append(v7_2);
            android.util.Log.i("Device", v0_7.toString());
            return;
        }
        if (!"1".equals(v0_4)) {
            if (!"0".equals(v0_4)) {
                v1_2 = v7_2;
            } else {
                v1_2 = 1;
            }
        } else {
        }
        v7_2 = v1_2;
        v0_7 = new StringBuilder("hasNavigationBar: ");
        v0_7.append(v7_2);
        android.util.Log.i("Device", v0_7.toString());
        return;
    }

    public android.app.Activity getActivity()
    {
        return this;
    }

    public com.doodlemobile.helper.BannerConfig[] getAdmobBannerConfigs()
    {
        com.doodlemobile.helper.BannerConfig[] v1 = new com.doodlemobile.helper.BannerConfig[1];
        v1[0] = new com.doodlemobile.helper.BannerConfig(com.doodlemobile.helper.AdsType.Admob, "ca-app-pub-3403243588104548/7784542989", 1, com.doodlemobile.helper.BannerSize.BANNER);
        return v1;
    }

    public String getApsAppKey()
    {
        return 0;
    }

    public Class getCustomEventAdapterClass(com.doodlemobile.helper.AdFormatType p1)
    {
        return 0;
    }

    public android.os.Bundle getCustomEventExtrasBundle(com.doodlemobile.helper.AdFormatType p1)
    {
        return 0;
    }

    public com.doodlemobile.helper.DAdsConfig[] getInterstitialConfigs()
    {
        com.doodlemobile.helper.DAdsConfig[] v0_1 = new com.doodlemobile.helper.DAdsConfig[6];
        v0_1[0] = new com.doodlemobile.helper.DAdsConfig(com.doodlemobile.helper.AdsType.Admob, "ca-app-pub-3403243588104548/1596785413");
        v0_1[1] = new com.doodlemobile.helper.DAdsConfig(com.doodlemobile.helper.AdsType.UnityAds, "2949018", "full_1");
        v0_1[2] = new com.doodlemobile.helper.DAdsConfig(com.doodlemobile.helper.AdsType.Admob, "ca-app-pub-3403243588104548/5211940256");
        v0_1[3] = new com.doodlemobile.helper.DAdsConfig(com.doodlemobile.helper.AdsType.UnityAds, "2949018", "full_2");
        v0_1[4] = new com.doodlemobile.helper.DAdsConfig(com.doodlemobile.helper.AdsType.UnityAds, "2949018", "full_3");
        v0_1[5] = new com.doodlemobile.helper.DAdsConfig(com.doodlemobile.helper.AdsType.Admob, "ca-app-pub-3403243588104548/4011274348");
        return v0_1;
    }

    public com.doodlemobile.helper.DAdsConfig[] getVideoAdsConfigs()
    {
        com.doodlemobile.helper.DAdsConfig[] v0_1 = new com.doodlemobile.helper.DAdsConfig[6];
        v0_1[0] = new com.doodlemobile.helper.DAdsConfig(com.doodlemobile.helper.AdsType.Admob, "ca-app-pub-3403243588104548/4736905606");
        v0_1[1] = new com.doodlemobile.helper.DAdsConfig(com.doodlemobile.helper.AdsType.UnityAds, "2949018", "rewarded_1");
        v0_1[2] = new com.doodlemobile.helper.DAdsConfig(com.doodlemobile.helper.AdsType.Admob, "ca-app-pub-3403243588104548/4162190537");
        v0_1[3] = new com.doodlemobile.helper.DAdsConfig(com.doodlemobile.helper.AdsType.UnityAds, "2949018", "rewarded_2");
        v0_1[4] = new com.doodlemobile.helper.DAdsConfig(com.doodlemobile.helper.AdsType.Admob, "ca-app-pub-3403243588104548/9818890362");
        v0_1[5] = new com.doodlemobile.helper.DAdsConfig(com.doodlemobile.helper.AdsType.UnityAds, "2949018", "rewardedVideo");
        return v0_1;
    }

    public boolean isBannerReady()
    {
        return com.doodlemobile.helper.DoodleAds.isBannerLoaded();
    }

    public boolean isFullScreenAdReady()
    {
        try {
            return com.doodlemobile.helper.DoodleAds.hasInterstitialAdsReady();
        } catch (int v0_1) {
            v0_1.printStackTrace();
            return 0;
        }
    }

    public boolean isVideoAdReady()
    {
        return com.doodlemobile.helper.DoodleAds.isVideoAdsReady();
    }

    public void onAdaptiveBannerHeight(int p1)
    {
        return;
    }

    public void onBannerClicked(com.doodlemobile.helper.AdsType p1)
    {
        return;
    }

    public void onBannerLoaded()
    {
        return;
    }

    protected void onCreate(android.os.Bundle p2)
    {
        super.onCreate(p2);
        this.initDevice();
        android.content.Context v2_7 = new com.badlogic.gdx.backends.android.AndroidApplicationConfiguration();
        v2_7.numSamples = com.zyb.loveball.assets.Configuration.numSamples;
        v2_7.r = 8;
        v2_7.g = 8;
        v2_7.b = 8;
        this.game = new com.zyb.loveball.HelloZombieGame(this);
        com.zyb.loveball.HelloZombieGame.imageUtil = new com.llx.hpwheels.AndImage(this);
        this.initialize(this.game, v2_7);
        this.checkDeviceHasNavigationBar(this);
        this.initImmersiveMode();
        com.doodlemobile.helper.DoodleAds.onCreate(this, this);
        com.zyb.loveball.utils.FlurryUtils.setLiterer(new com.llx.hpwheels.AndroidLauncher$1(this));
        try {
            com.facebook.FacebookSdk.setApplicationId(this.getString(com.zyb.hello.zombie.R$string.facebook_app_id));
            com.facebook.FacebookSdk.sdkInitialize(this.getApplicationContext());
            com.facebook.appevents.AppEventsLogger.activateApp(this);
        } catch (Exception) {
        }
        this.requestSafeAreaTop();
        return;
    }

    protected void onDestroy()
    {
        super.onDestroy();
        try {
            com.doodlemobile.helper.DoodleAds.onDestroy();
        } catch (Throwable) {
        }
        System.exit(0);
        return;
    }

    public void onFacebookInterstitialDismissed()
    {
        return;
    }

    public void onFacebookInterstitialDisplayed()
    {
        return;
    }

    public void onFacebookLoggingImpression(com.doodlemobile.helper.AdsType p1, float p2, String p3, String p4, String p5, String p6)
    {
        return;
    }

    public void onFacebookVideoClosed()
    {
        return;
    }

    public void onFacebookVideoCompleted()
    {
        return;
    }

    public void onFacebookVideoLoggingImpression(com.doodlemobile.helper.AdsType p1, float p2, String p3, String p4, String p5, String p6)
    {
        return;
    }

    public void onInterstitialAdClicked(com.doodlemobile.helper.AdsType p1)
    {
        return;
    }

    public void onInterstitialAdClosed()
    {
        com.badlogic.gdx.Gdx.app.log("AndroidLauncher", "onInterstitialAdClosed()");
        int v0_1 = this.fullScreenListener;
        if (v0_1 != 0) {
            v0_1.adClosed();
        }
        this.fullScreenListener = 0;
        return;
    }

    public void onInterstitialAdEcpm(com.doodlemobile.helper.AdsType p1, float p2, String p3, String p4, String p5, String p6)
    {
        return;
    }

    public void onInterstitialAdLoadError(com.doodlemobile.helper.AdsType p1, int p2)
    {
        return;
    }

    public void onInterstitialAdLoaded()
    {
        return;
    }

    public void onInterstitialAdShowed(com.doodlemobile.helper.AdsType p1)
    {
        return;
    }

    public void onLoadMaxAmazonBanner(com.doodlemobile.helper.DoodleAdsMaxAmazonListener p1)
    {
        return;
    }

    public void onMaxInterstitialAdLoadedEcpm(double p1)
    {
        return;
    }

    protected void onPause()
    {
        android.util.Log.i("AndroidLauncher", "onPause()");
        super.onPause();
        com.doodlemobile.helper.DoodleAds.onPause();
        if ((com.zyb.loveball.assets.Configuration.settingData != null) && (com.zyb.loveball.assets.Configuration.settingData.isNotification())) {
            com.llx.hpwheels.NotificationUtil.cancelAll(this);
            com.llx.hpwheels.NotificationUtil.add(this);
        }
        try {
            com.facebook.appevents.AppEventsLogger.deactivateApp(this);
            return;
        } catch (Exception v0_1) {
            v0_1.printStackTrace();
            return;
        }
    }

    protected void onResume()
    {
        android.util.Log.i("AndroidLauncher", "onResume()");
        super.onResume();
        com.doodlemobile.helper.DoodleAds.onResume();
        try {
            com.facebook.appevents.AppEventsLogger.activateApp(this);
        } catch (com.zyb.loveball.HelloZombieGame v0_3) {
            v0_3.printStackTrace();
            return;
        }
        if (this.isVideoStartShow) {
            if (!this.isVideoRewarded) {
                this.game.handlePendingAction(0);
            } else {
                this.game.handlePendingAction(1);
            }
        }
        this.isVideoStartShow = 0;
        this.isVideoRewarded = 0;
        return;
    }

    public void onShowAmazonInterstitial(float p1, float p2)
    {
        return;
    }

    public void onShowAmazonVideo(float p1, float p2)
    {
        return;
    }

    protected void onStart()
    {
        super.onStart();
        com.flurry.android.FlurryAgent.onStartSession(this, "GF36PGGKJ575B8M74RKX");
        return;
    }

    protected void onStop()
    {
        super.onStop();
        com.flurry.android.FlurryAgent.onEndSession(this);
        return;
    }

    public void onVideoAdLoadError(com.doodlemobile.helper.AdsType p1, int p2)
    {
        return;
    }

    public void onVideoAdsClicked(com.doodlemobile.helper.AdsType p1)
    {
        return;
    }

    public void onVideoAdsClosed(com.doodlemobile.helper.AdsType p3)
    {
        com.badlogic.gdx.Gdx.app.log("AndroidLauncher", "onVideoAdsClosed()");
        return;
    }

    public void onVideoAdsEcpm(com.doodlemobile.helper.AdsType p1, float p2, String p3, String p4, String p5, String p6)
    {
        this.isVideoRewarded = 1;
        return;
    }

    public void onVideoAdsReady(com.doodlemobile.helper.AdsType p4)
    {
        try {
            if (!com.doodlemobile.helper.DoodleAds.isVideoAdsReady()) {
                this.game.unityAdReady(0);
            } else {
                this.game.unityAdReady(1);
            }
        } catch (com.badlogic.gdx.Application v0_5) {
            v0_5.printStackTrace();
        }
        System.out.println("Ads load success!!!!!!!!!!!!!!!!!!!!!!!!");
        String v1_2 = new StringBuilder("onVideoAdsReady : ");
        v1_2.append(p4);
        com.badlogic.gdx.Gdx.app.log("AndroidLauncher", v1_2.toString());
        return;
    }

    public void onVideoAdsShowed(com.doodlemobile.helper.AdsType p1)
    {
        return;
    }

    public void onVideoAdsShowedFailed(com.doodlemobile.helper.AdsType p1)
    {
        this.isVideoRewarded = 0;
        this.isVideoStartShow = 0;
        return;
    }

    public void onVideoAdsSkipped(com.doodlemobile.helper.AdsType p3)
    {
        com.badlogic.gdx.Gdx.app.log("AndroidLauncher", "onVideoAdsSkipped()");
        return;
    }

    public void onVideoShowStart(com.doodlemobile.helper.AdsType p1)
    {
        this.isVideoStartShow = 1;
        this.isVideoRewarded = 0;
        return;
    }

    public void onWindowFocusChanged(boolean p5)
    {
        super.onWindowFocusChanged(p5);
        if (p5 != null) {
            this.enterImmersiveMode();
        }
        com.zyb.loveball.audio.AudioProcess.setOnFocus(p5);
        java.io.PrintStream v0_3 = new StringBuilder();
        v0_3.append(p5);
        v0_3.append("");
        android.util.Log.i("onFucusChanged", v0_3.toString());
        StringBuilder v3_1 = new StringBuilder("onFucusChanged");
        v3_1.append(p5);
        v3_1.append("");
        System.out.println(v3_1.toString());
        return;
    }

    public void playUnityAds()
    {
        com.zyb.loveball.assets.Configuration.videoAdReady = 0;
        com.badlogic.gdx.Gdx.app.log("AndroidLauncher", "playUnityAds");
        com.doodlemobile.helper.DoodleAds.showVideoAds();
        return;
    }

    public void rate()
    {
        try {
            com.doodlemobile.helper.DDHelper.rating(this);
            return;
        } catch (Exception v0) {
            v0.printStackTrace();
            return;
        }
    }

    public boolean resumeFromInterstitialAd()
    {
        if (this.fullScreenListener == null) {
            return 0;
        } else {
            this.onInterstitialAdClosed();
            return 1;
        }
    }

    public void showBanner(boolean p5)
    {
        try {
            StringBuilder v3_1 = new StringBuilder("showBanner(");
            v3_1.append(p5);
            v3_1.append(")");
            com.badlogic.gdx.Gdx.app.log("AndroidLauncher", v3_1.toString());
            com.doodlemobile.helper.DoodleAds.showBanner(p5);
        } catch (String v5_3) {
            v5_3.printStackTrace();
            return;
        }
        if ((com.doodlemobile.helper.DoodleAds.isBannerShowing()) || (p5 == null)) {
            return;
        } else {
            if (this.isBannerReady()) {
                com.zyb.loveball.utils.FlurryUtils.Ads_Banner("Ready");
            }
            com.zyb.loveball.utils.FlurryUtils.Ads_Banner("All");
            return;
        }
    }

    public void showInterstitial(float p3, com.zyb.loveball.listeners.FullScreenListener p4)
    {
        try {
            android.util.Log.i("AndroidLauncher", "show fullscreen ads");
        } catch (String v3_4) {
            v3_4.printStackTrace();
            return;
        }
        if (p3 != 0) {
            com.doodlemobile.helper.DoodleAds.showInterstitial(((long) (p3 * 1148846080)));
        } else {
            android.util.Log.i("AndroidLauncher", "show no delay fullscreen ads");
            com.doodlemobile.helper.DoodleAds.showInterstitial();
        }
        if (this.isFullScreenAdReady()) {
            com.zyb.loveball.utils.FlurryUtils.Ads_Interstitial("Ready");
            this.fullScreenListener = p4;
        }
        com.zyb.loveball.utils.FlurryUtils.Ads_Interstitial("All");
        return;
    }
}
