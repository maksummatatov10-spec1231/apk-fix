package com.llx.hpwheels;
public class MyDGlobalPrefences {
    private static final long XDAY = 86400;
    private static int bonusCount;
    private static long bonusTime;
    private static android.content.SharedPreferences preferences;
    public static long serverTime;

    static MyDGlobalPrefences()
    {
        return;
    }

    public MyDGlobalPrefences()
    {
        return;
    }

    public static int GetBonusAlreadyGot()
    {
        return com.llx.hpwheels.MyDGlobalPrefences.bonusCount;
    }

    public static int GetBonusCount(long p6)
    {
        if (p6 != -1) {
            long v2_2 = com.llx.hpwheels.MyDGlobalPrefences.bonusTime;
            if (v2_2 == 0) {
                v2_2 = p6;
            }
            int v0_2 = com.llx.hpwheels.MyDGlobalPrefences.bonusCount;
            if (v0_2 != -1) {
                if (((p6 / 86400) - (v2_2 / 86400)) >= 1) {
                    return (v0_2 + 1);
                } else {
                    return -1;
                }
            } else {
                return 0;
            }
        } else {
            return -1;
        }
    }

    private static void InitDailyBonus()
    {
        com.llx.hpwheels.MyDGlobalPrefences.bonusCount = com.llx.hpwheels.MyDGlobalPrefences.preferences.getInt("BonusCount", -1);
        com.llx.hpwheels.MyDGlobalPrefences.bonusTime = com.llx.hpwheels.MyDGlobalPrefences.preferences.getLong("BonusTime", 0);
        return;
    }

    public static void SetBonusCount(long p8)
    {
        if (p8 != -1) {
            long v0_5 = com.llx.hpwheels.MyDGlobalPrefences.bonusTime;
            if (v0_5 == 0) {
                v0_5 = p8;
            }
            long v0_3 = com.llx.hpwheels.MyDGlobalPrefences.bonusCount;
            if (v0_3 != -1) {
                if (((p8 / 86400) - (v0_5 / 86400)) > 0) {
                    com.llx.hpwheels.MyDGlobalPrefences.bonusCount = (v0_3 + 1);
                    com.llx.hpwheels.MyDGlobalPrefences.bonusTime = p8;
                    com.llx.hpwheels.MyDGlobalPrefences.preferences.edit().putInt("BonusCount", com.llx.hpwheels.MyDGlobalPrefences.bonusCount).commit();
                    com.llx.hpwheels.MyDGlobalPrefences.preferences.edit().putLong("BonusTime", com.llx.hpwheels.MyDGlobalPrefences.bonusTime).commit();
                }
            } else {
                com.llx.hpwheels.MyDGlobalPrefences.bonusCount = 0;
                com.llx.hpwheels.MyDGlobalPrefences.bonusTime = p8;
                com.llx.hpwheels.MyDGlobalPrefences.preferences.edit().putInt("BonusCount", com.llx.hpwheels.MyDGlobalPrefences.bonusCount).commit();
                com.llx.hpwheels.MyDGlobalPrefences.preferences.edit().putLong("BonusTime", com.llx.hpwheels.MyDGlobalPrefences.bonusTime).commit();
                return;
            }
        }
        return;
    }

    public static void init(android.content.Context p2)
    {
        com.llx.hpwheels.MyDGlobalPrefences.preferences = p2.getSharedPreferences(".dmgames_prefs", 0);
        com.llx.hpwheels.MyDGlobalPrefences.InitDailyBonus();
        return;
    }
}
