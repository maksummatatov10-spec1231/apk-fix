package com.zyb.loveball.assets;
public class Configuration {
    public static int APILevel = 19;
    public static int availableMem = 0;
    public static int[] bannerVideoInt = None;
    public static com.zyb.loveball.assets.Configuration$BannerState banner_state = None;
    public static float banner_time = 0;
    public static boolean box2dDebug = False;
    public static boolean debug = False;
    public static String device_name = "";
    public static boolean effectiveBoot = False;
    public static boolean effectiveBootRate = False;
    public static float full_screen_time = 0;
    public static int height = 0;
    public static int numSamples = 4;
    public static java.text.DecimalFormat numType = None;
    public static boolean poor = False;
    private static com.badlogic.gdx.Preferences preferences = None;
    public static int retry_times_full_screen = 0;
    public static int safeAreaTop = 0;
    public static int screen_height = 800;
    public static int screen_width = 480;
    public static com.zyb.loveball.assets.SettingData settingData = None;
    public static boolean unlock = False;
    public static int versionCode = 0;
    public static boolean videoAdReady = False;
    public static int width;

    static Configuration()
    {
        com.zyb.loveball.assets.Configuration.banner_state = com.zyb.loveball.assets.Configuration$BannerState.none;
        com.zyb.loveball.assets.Configuration.bannerVideoInt = 0;
        com.zyb.loveball.assets.Configuration.numType = new java.text.DecimalFormat("####");
        return;
    }

    public Configuration()
    {
        return;
    }

    public static int checkDiscountBallId(float p5)
    {
        int v0_1 = com.zyb.loveball.assets.Assets.instance.getGoodsNum(1);
        int v2 = 1;
        while (v2 <= v0_1) {
            if (!com.zyb.loveball.assets.Configuration.settingData.isGoodUnlocked(v2, 1)) {
                float v3_2 = com.zyb.loveball.assets.Assets.instance.getGoodData(v2, 1);
                if ((v3_2.getCondition() != 1) && ((((float) v3_2.getCoin()) * p5) <= ((float) com.zyb.loveball.assets.Configuration.settingData.getCoin()))) {
                    return v2;
                }
            }
            v2++;
        }
        return -1;
    }

    private static void checkLevelData()
    {
        com.zyb.loveball.utils.Log.log("Configuration", "version5");
        int v0_2 = com.zyb.loveball.assets.Configuration.settingData.getUnlockChapter();
        int v1_2 = com.zyb.loveball.assets.Configuration.settingData.getUnlockLevel();
        int v2_0 = com.zyb.loveball.assets.Configuration.settingData.getLevels();
        if ((v2_0 == 0) || (v2_0[v0_2][v1_2] == 0)) {
            int v3 = 1;
            while (v3 <= v0_2) {
                int v4 = 1;
                while (v4 <= 10) {
                    com.zyb.loveball.assets.Configuration.settingData.unlockLevel(v3, v4, 0);
                    if ((v3 == v0_2) && (v4 == v1_2)) {
                        break;
                    }
                    v4++;
                }
                v3++;
            }
        }
        return;
    }

    public static int checkLimitBallId()
    {
        int v0_6 = com.zyb.loveball.assets.Assets.instance.getGoodsNum(1);
        long v2 = System.currentTimeMillis();
        com.badlogic.gdx.utils.Array v4_1 = new com.badlogic.gdx.utils.Array();
        int v5 = 1;
        while (v5 <= v0_6) {
            if ((!com.zyb.loveball.assets.Configuration.settingData.isGoodUnlocked(v5, 1)) && (v2 >= com.zyb.loveball.assets.Configuration.settingData.getBallDeadlineTime(v5))) {
                v4_1.add(Integer.valueOf((v5 + 100)));
            }
            v5++;
        }
        if (v4_1.size <= 0) {
            return -1;
        } else {
            return ((Integer) v4_1.random()).intValue();
        }
    }

    public static int checkLimitId()
    {
        Integer v0_7 = com.zyb.loveball.assets.Assets.instance.getGoodsNum(0);
        int v3 = 1;
        int v2_1 = com.zyb.loveball.assets.Assets.instance.getGoodsNum(1);
        int v4_0 = com.zyb.loveball.assets.Assets.instance.getGoodsNum(2);
        long v6 = System.currentTimeMillis();
        com.badlogic.gdx.utils.Array v8_1 = new com.badlogic.gdx.utils.Array();
        long v9_0 = 1;
        while (v9_0 <= v0_7) {
            if ((!com.zyb.loveball.assets.Configuration.settingData.isGoodUnlocked(v9_0, 0)) && (v6 >= com.zyb.loveball.assets.Configuration.settingData.getPenDeadlineTime(v9_0))) {
                v8_1.add(Integer.valueOf(v9_0));
            }
            v9_0++;
        }
        Integer v0_1 = 1;
        while (v0_1 <= v2_1) {
            if ((!com.zyb.loveball.assets.Configuration.settingData.isGoodUnlocked(v0_1, 1)) && (v6 >= com.zyb.loveball.assets.Configuration.settingData.getBallDeadlineTime(v0_1))) {
                v8_1.add(Integer.valueOf((v0_1 + 100)));
            }
            v0_1++;
        }
        while (v3 <= v4_0) {
            if ((!com.zyb.loveball.assets.Configuration.settingData.isGoodUnlocked(v3, 2)) && (v6 >= com.zyb.loveball.assets.Configuration.settingData.getZombieDeadlineTime(v3))) {
                v8_1.add(Integer.valueOf((v3 + 1000)));
            }
            v3++;
        }
        if (v8_1.size <= 0) {
            return -1;
        } else {
            return ((Integer) v8_1.random()).intValue();
        }
    }

    public static int checkLimitPenId()
    {
        int v0_6 = com.zyb.loveball.assets.Assets.instance.getGoodsNum(0);
        long v2 = System.currentTimeMillis();
        com.badlogic.gdx.utils.Array v4_1 = new com.badlogic.gdx.utils.Array();
        int v5 = 1;
        while (v5 <= v0_6) {
            if ((!com.zyb.loveball.assets.Configuration.settingData.isGoodUnlocked(v5, 0)) && (v2 >= com.zyb.loveball.assets.Configuration.settingData.getPenDeadlineTime(v5))) {
                v4_1.add(Integer.valueOf(v5));
            }
            v5++;
        }
        if (v4_1.size <= 0) {
            return -1;
        } else {
            return ((Integer) v4_1.random()).intValue();
        }
    }

    public static int checkLimitZombieId()
    {
        int v0_6 = com.zyb.loveball.assets.Assets.instance.getGoodsNum(2);
        long v2 = System.currentTimeMillis();
        com.badlogic.gdx.utils.Array v4_1 = new com.badlogic.gdx.utils.Array();
        int v5 = 1;
        while (v5 <= v0_6) {
            if ((!com.zyb.loveball.assets.Configuration.settingData.isGoodUnlocked(v5, 2)) && (v2 >= com.zyb.loveball.assets.Configuration.settingData.getZombieDeadlineTime(v5))) {
                v4_1.add(Integer.valueOf((v5 + 1000)));
            }
            v5++;
        }
        if (v4_1.size <= 0) {
            return -1;
        } else {
            return ((Integer) v4_1.random()).intValue();
        }
    }

    private static void checkSettingDateZombie()
    {
        if (!com.zyb.loveball.assets.Configuration.settingData.isGoodUnlocked(1, 2)) {
            com.zyb.loveball.assets.Configuration.settingData.unlockGood(1, 2);
        }
        return;
    }

    private static void initSettingData()
    {
        if (com.zyb.loveball.assets.Configuration.settingData.getInstall_time() == -1) {
            com.zyb.loveball.assets.Configuration.settingData.setInstall_time(System.currentTimeMillis());
        }
        com.zyb.loveball.assets.SettingData v0_2 = com.zyb.loveball.assets.Configuration.settingData.getGame_time();
        long v4_0 = System.currentTimeMillis();
        com.zyb.loveball.assets.Configuration.settingData.setGame_time(v4_0);
        if ((v0_2 != -1) && (new java.util.Date(v0_2).getDate() != new java.util.Date(v4_0).getDate())) {
            com.zyb.loveball.assets.Configuration.settingData.resetEffectiveBootTimesPerDay();
        }
        com.zyb.loveball.assets.Configuration.checkLevelData();
        com.zyb.loveball.assets.Configuration.settingData.setVersionCode(com.zyb.loveball.assets.Configuration.versionCode);
        com.zyb.loveball.assets.Configuration.checkSettingDateZombie();
        return;
    }

    public static void init_device()
    {
        int v0_0 = com.zyb.loveball.assets.Configuration.screen_width;
        if (v0_0 >= 480) {
            String v1_3 = com.zyb.loveball.assets.Configuration.screen_height;
            if ((v1_3 >= 800) && (((v0_0 * v1_3) >= 384000) && ((!"DROID X2".equals(com.zyb.loveball.assets.Configuration.device_name)) && (!"MT25i".equals(com.zyb.loveball.assets.Configuration.device_name))))) {
                com.zyb.loveball.assets.Configuration.poor = 0;
                return;
            }
        }
        com.zyb.loveball.assets.Configuration.poor = 1;
        return;
    }

    private static boolean isGood4Unlocked()
    {
        int v0_2 = com.zyb.loveball.assets.Assets.instance.getGoodsNum(1);
        int v2 = 4;
        int v3_0 = 4;
        while (v3_0 <= v0_2) {
            if (!com.zyb.loveball.assets.Configuration.settingData.isGoodUnlocked(v3_0, 1)) {
                v3_0++;
            } else {
                return 1;
            }
        }
        int v0_1 = com.zyb.loveball.assets.Assets.instance.getGoodsNum(0);
        while (v2 <= v0_1) {
            if (!com.zyb.loveball.assets.Configuration.settingData.isGoodUnlocked(v2, 0)) {
                v2++;
            } else {
                return 1;
            }
        }
        return 0;
    }

    public static boolean isShowRate()
    {
        if (!com.zyb.loveball.assets.Configuration.settingData.isRate()) {
            if (!com.zyb.loveball.assets.Configuration.settingData.isRateShow(0)) {
                int v4_1 = (com.zyb.loveball.assets.Configuration.settingData.getGame_time() - com.zyb.loveball.assets.Configuration.settingData.getInstall_time());
                if ((com.zyb.loveball.GameInfo.star == 3) && (((((com.zyb.loveball.GameInfo.chapter - 1) * 10) + com.zyb.loveball.GameInfo.id) >= 31) && (((((float) v4_1) / 1247525376) <= 1103101952) && (com.zyb.loveball.GameInfo.type == 0)))) {
                    com.zyb.loveball.assets.Configuration.settingData.rateShow(0);
                    return 1;
                }
            }
            if ((com.zyb.loveball.assets.Configuration.settingData.isRateShow(1)) || ((!com.zyb.loveball.assets.Configuration.isGood4Unlocked()) || (com.zyb.loveball.GameInfo.star != 3))) {
                if ((com.zyb.loveball.assets.Configuration.settingData.isRateShow(2)) || ((com.zyb.loveball.assets.Configuration.effectiveBootRate) || ((com.zyb.loveball.GameInfo.star != 3) || (com.zyb.loveball.assets.Configuration.settingData.getEffectiveBootTimesPerDay() < 5)))) {
                    if ((com.zyb.loveball.assets.Configuration.settingData.isRateShow(3)) || ((com.zyb.loveball.assets.Configuration.settingData.getHardLevelPassNum() < 5) || (com.zyb.loveball.GameInfo.star != 3))) {
                        return 0;
                    } else {
                        com.zyb.loveball.assets.Configuration.settingData.rateShow(3);
                        return 1;
                    }
                } else {
                    com.zyb.loveball.assets.Configuration.effectiveBootRate = 1;
                    com.zyb.loveball.assets.Configuration.settingData.rateShow(2);
                    return 1;
                }
            } else {
                com.zyb.loveball.assets.Configuration.settingData.rateShow(1);
                return 1;
            }
        } else {
            return 0;
        }
    }

    private static void loadSettingData()
    {
        com.zyb.loveball.assets.SettingData v0_7 = com.zyb.loveball.assets.Configuration.preferences.getString("setting_data", "");
        if (!"".equals(v0_7)) {
            try {
                com.badlogic.gdx.utils.Json v2_2 = ((com.zyb.loveball.assets.SettingData) com.zyb.loveball.HelloZombieGame.getJson().fromJson(com.zyb.loveball.assets.SettingData, com.badlogic.gdx.utils.Base64Coder.decodeString(v0_7)));
                com.zyb.loveball.assets.Configuration.settingData = v2_2;
            } catch (com.badlogic.gdx.utils.Json v2_5) {
                v2_5.printStackTrace();
                try {
                    com.zyb.loveball.assets.SettingData v0_2 = ((com.zyb.loveball.assets.SettingData) com.zyb.loveball.HelloZombieGame.getJson().fromJson(com.zyb.loveball.assets.SettingData, v0_7));
                    com.zyb.loveball.assets.Configuration.settingData = v0_2;
                } catch (com.zyb.loveball.assets.SettingData v0_4) {
                    v0_4.printStackTrace();
                }
                if (v0_2.isFirstPlay()) {
                    com.zyb.loveball.assets.Configuration.settingData.setFirstPlay(0);
                }
            }
            if (v2_2.isFirstPlay()) {
                com.zyb.loveball.assets.Configuration.settingData.setFirstPlay(0);
            }
        }
        if (com.zyb.loveball.assets.Configuration.settingData == null) {
            com.zyb.loveball.assets.Configuration.settingData = new com.zyb.loveball.assets.SettingData();
        }
        com.zyb.loveball.assets.Configuration.initSettingData();
        return;
    }

    public static void prepare()
    {
        if (com.zyb.loveball.assets.Configuration.versionCode == 0) {
            com.zyb.loveball.assets.Configuration.versionCode = 5;
        }
        com.zyb.loveball.assets.Configuration.preferences = com.badlogic.gdx.Gdx.app.getPreferences("game_data");
        if (com.badlogic.gdx.Gdx.gl20 == null) {
            com.zyb.loveball.assets.Configuration.poor = 1;
        }
        com.zyb.loveball.assets.Configuration.reset();
        com.zyb.loveball.assets.Configuration.loadSettingData();
        return;
    }

    public static void reset()
    {
        com.zyb.loveball.assets.Configuration.banner_time = 0;
        com.zyb.loveball.assets.Configuration.banner_state = com.zyb.loveball.assets.Configuration$BannerState.none;
        com.zyb.loveball.assets.Configuration.resetFullScreenTime();
        com.zyb.loveball.assets.Configuration.effectiveBootRate = 0;
        return;
    }

    public static void resetData()
    {
        com.zyb.loveball.assets.Configuration.settingData = new com.zyb.loveball.assets.SettingData();
        com.zyb.loveball.assets.Configuration.saveData();
        return;
    }

    public static void resetFullScreenTime()
    {
        com.zyb.loveball.assets.Configuration.full_screen_time = 0;
        com.zyb.loveball.assets.Configuration.retry_times_full_screen = 0;
        return;
    }

    public static void saveData()
    {
        com.badlogic.gdx.Preferences v0_0 = com.zyb.loveball.assets.Configuration.settingData;
        if (v0_0 != null) {
            com.badlogic.gdx.Preferences v0_2 = v0_0.toString();
            if (v0_2 != null) {
                com.zyb.loveball.assets.Configuration.preferences.putString("setting_data", com.badlogic.gdx.utils.Base64Coder.encodeString(v0_2));
                com.zyb.loveball.assets.Configuration.preferences.flush();
            }
        }
        return;
    }
}
