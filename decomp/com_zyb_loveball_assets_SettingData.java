package com.zyb.loveball.assets;
public class SettingData {
    private boolean[] ChallengeUseHint;
    private long[] ballDeadline;
    private int ballId;
    private boolean[] balls;
    private boolean[] challenge;
    private int coin;
    private int effectiveBootTimesPerDay;
    private boolean firstPlay;
    private boolean firstWatchVideo;
    private long game_time;
    private boolean[][] happyGlassLevels;
    private int[][] happyGlassStars;
    private boolean[] happyGlassUseHint;
    private int[] hardLevel3StarNoHint;
    private boolean hintCourse;
    private boolean inkProgressCourse;
    private long install_time;
    private int lastChapterInt;
    private int lastHappyGlassChapterInt;
    private int lastHappyGlassLevelInt;
    private int lastLevelInt;
    private boolean[][] levels;
    private boolean music;
    private boolean netCourse;
    private boolean notification;
    private long[] penDeadline;
    private int penId;
    private boolean[] pens;
    private boolean rate;
    private boolean[] rateShow;
    private boolean retryCourse;
    private boolean sound;
    private int[][] stars;
    private int unlockChapter;
    private int unlockLevel;
    private boolean[] useHint;
    private int versionCode;
    private long[] zombieDeadline;
    private int zombieId;
    private boolean[] zombies;

    public SettingData()
    {
        int v1_2 = new int[][50];
        this.stars = v1_2;
        int v1_3 = new int[][50];
        this.happyGlassStars = v1_3;
        int v2_1 = new boolean[500];
        this.useHint = v2_1;
        int v2_2 = new boolean[500];
        this.happyGlassUseHint = v2_2;
        int v1_0 = new boolean[500];
        this.ChallengeUseHint = v1_0;
        this.coin = 0;
        this.penId = 1;
        this.ballId = 1;
        this.zombieId = 1;
        int v3_1 = new boolean[12];
        this.pens = v3_1;
        int v4_0 = new boolean[20];
        this.balls = v4_0;
        int v4_1 = new boolean[20];
        this.zombies = v4_1;
        int v4_2 = new long[20];
        this.ballDeadline = v4_2;
        int v4_3 = new long[20];
        this.penDeadline = v4_3;
        int v4_4 = new long[20];
        this.zombieDeadline = v4_4;
        int v3_3 = new boolean[20];
        this.challenge = v3_3;
        this.lastHappyGlassLevelInt = 1;
        this.lastHappyGlassChapterInt = 1001;
        boolean[][] v5_0 = new int[2];
        v5_0[1] = 11;
        v5_0[0] = 50;
        this.levels = ((boolean[][]) reflect.Array.newInstance(Boolean.TYPE, v5_0));
        int v4_6 = new int[2];
        v4_6[1] = 11;
        v4_6[0] = 50;
        this.happyGlassLevels = ((boolean[][]) reflect.Array.newInstance(Boolean.TYPE, v4_6));
        this.versionCode = 1;
        this.firstPlay = 1;
        this.rate = 0;
        this.game_time = -1;
        this.install_time = -1;
        int v4_8 = new boolean[10];
        this.rateShow = v4_8;
        boolean[] v0_9 = new int[10];
        this.hardLevel3StarNoHint = v0_9;
        this.inkProgressCourse = 0;
        this.hintCourse = 0;
        this.retryCourse = 0;
        this.netCourse = 0;
        this.firstWatchVideo = 1;
        this.initInt(this.stars, 31, 0);
        this.initInt(this.happyGlassStars, 31, 0);
        this.stars[int v2_0][1] = 0;
        this.pens[0] = 1;
        this.balls[0] = 1;
        this.zombies[0] = 1;
        this.sound = 1;
        this.music = 1;
        this.notification = 1;
        this.coin = 0;
        this.lastLevelInt = 1;
        this.lastChapterInt = 1;
        this.lastHappyGlassChapterInt = 1001;
        this.lastHappyGlassLevelInt = 1;
        this.unlockChapter = 1;
        this.unlockLevel = 1;
        boolean[] v0_17 = System.currentTimeMillis();
        this.game_time = v0_17;
        this.install_time = v0_17;
        this.levels[1][1] = 1;
        this.happyGlassLevels[1][1] = 1;
        return;
    }

    private void initFloat(float[] p3, float p4)
    {
        int v0 = 0;
        while (v0 < p3.length) {
            p3[v0] = p4;
            v0++;
        }
        return;
    }

    private void initInt(int[][] p6, int p7, int p8)
    {
        int v1 = 0;
        while (v1 < p6.length) {
            int v2_2 = new int[p7];
            p6[v1] = v2_2;
            int v2_0 = 0;
            while(true) {
                int[] v3 = p6[v1];
                if (v2_0 >= v3.length) {
                    break;
                }
                v3[v2_0] = p8;
                v2_0++;
            }
            v1++;
        }
        return;
    }

    private boolean[] resizeBoolean(boolean[] p4)
    {
        boolean[] v0_4 = new boolean[Math.round((((float) p4.length) * 1069547520))];
        int v1_0 = 0;
        while (v1_0 < p4.length) {
            v0_4[v1_0] = p4[v1_0];
            v1_0++;
        }
        return v0_4;
    }

    private boolean[] resizeBoolean(boolean[] p3, int p4)
    {
        boolean[] v4_2 = new boolean[Math.max(p4, Math.round((((float) p3.length) * 1069547520)))];
        int v0_2 = 0;
        while (v0_2 < p3.length) {
            v4_2[v0_2] = p3[v0_2];
            v0_2++;
        }
        return v4_2;
    }

    public void addCoin(int p2)
    {
        if (p2 > 0) {
            this.coin = (this.coin + p2);
            com.zyb.loveball.assets.Configuration.saveData();
        }
        return;
    }

    public void addEffectiveBootTimesPerDay()
    {
        this.effectiveBootTimesPerDay = (this.effectiveBootTimesPerDay + 1);
        return;
    }

    public void challengePass(int p3)
    {
        this.challenge[(p3 - 1)] = 1;
        return;
    }

    public boolean cost(int p2)
    {
        int v0_0 = this.coin;
        if (v0_0 < p2) {
            return 0;
        } else {
            this.coin = (v0_0 - p2);
            com.zyb.loveball.assets.Configuration.saveData();
            return 1;
        }
    }

    public long[] getBallDeadline()
    {
        return this.ballDeadline;
    }

    public long getBallDeadlineTime(int p4)
    {
        return this.ballDeadline[p4];
    }

    public int getBallId()
    {
        return this.ballId;
    }

    public boolean[] getBalls()
    {
        return this.balls;
    }

    public boolean[] getChallenge()
    {
        return this.challenge;
    }

    public int getCoin()
    {
        int v0 = this.coin;
        if (v0 <= 9999999) {
            return v0;
        } else {
            return 9999999;
        }
    }

    public int getEffectiveBootTimesPerDay()
    {
        return this.effectiveBootTimesPerDay;
    }

    public long getGame_time()
    {
        return this.game_time;
    }

    public int getGoodId(int p2)
    {
        if (p2 != 0) {
            if (p2 != 1) {
                return this.zombieId;
            } else {
                return this.ballId;
            }
        } else {
            return this.penId;
        }
    }

    public int[] getHardLevel3StarNoHint()
    {
        return this.hardLevel3StarNoHint;
    }

    public int getHardLevelPassNum()
    {
        int v0_0 = 0;
        while(true) {
            int v1_0 = this.hardLevel3StarNoHint;
            if (v0_0 >= v1_0.length) {
                break;
            }
            if (v1_0[v0_0] != 0) {
                v0_0++;
            } else {
                return v0_0;
            }
        }
        return -1;
    }

    public long getInstall_time()
    {
        return this.install_time;
    }

    public int getLastChapterInt(int p2)
    {
        if (p2 != 0) {
            if (p2 != 1) {
                return -1;
            } else {
                return this.lastHappyGlassChapterInt;
            }
        } else {
            return this.lastChapterInt;
        }
    }

    public int getLastLevelInt(int p2)
    {
        if (p2 != 0) {
            if (p2 != 1) {
                return -1;
            } else {
                return this.lastHappyGlassLevelInt;
            }
        } else {
            return this.lastLevelInt;
        }
    }

    public boolean[][] getLevels()
    {
        return this.levels;
    }

    public long getPenDeadlineTime(int p4)
    {
        return this.penDeadline[p4];
    }

    public int getPenId()
    {
        return this.penId;
    }

    public boolean[] getPens()
    {
        return this.pens;
    }

    public boolean[] getRateShow()
    {
        return this.rateShow;
    }

    public int getStarTotal()
    {
        int v1_0 = 0;
        int v2 = 0;
        while (v1_0 <= com.zyb.loveball.constants.Constant.CHAPTER_NUN) {
            int v3_1 = 0;
            while(true) {
                int v4_4 = this.stars[v1_0];
                if (v3_1 >= v4_4.length) {
                    break;
                }
                v2 += v4_4[v3_1];
                v3_1++;
            }
            v1_0++;
        }
        int v1_1 = 0;
        while (v1_1 <= com.zyb.loveball.constants.Constant.HAPPY_GLASS_CHAPTER_NUN) {
            int v3_0 = 0;
            while(true) {
                int v4_1 = this.happyGlassStars[v1_1];
                if (v3_0 >= v4_1.length) {
                    break;
                }
                v2 += v4_1[v3_0];
                v3_0++;
            }
            v1_1++;
        }
        return v2;
    }

    public int getStars(int p5, int p6, int p7)
    {
        int v0 = 0;
        if (p7 != null) {
            int v5_3 = (p5 + -1000);
            if (p6 >= this.happyGlassStars[v5_3].length) {
                int[][] v7_12 = new int[(p6 + 10)];
                while(true) {
                    int v1_3 = this.happyGlassStars;
                    int[] v2_0 = v1_3[v5_3];
                    if (v0 >= v2_0.length) {
                        break;
                    }
                    v7_12[v0] = v2_0[v0];
                    v0++;
                }
                v1_3[v5_3] = v7_12;
            }
            return this.happyGlassStars[v5_3][p6];
        } else {
            if (p6 >= this.stars[p5].length) {
                int[][] v7_6 = new int[(p6 + 10)];
                while(true) {
                    int v1_1 = this.stars;
                    int[] v2_1 = v1_1[p5];
                    if (v0 >= v2_1.length) {
                        break;
                    }
                    v7_6[v0] = v2_1[v0];
                    v0++;
                }
                v1_1[p5] = v7_6;
            }
            return this.stars[p5][p6];
        }
    }

    public int[][] getStars()
    {
        return this.stars;
    }

    public int getStarsChapter(int p5)
    {
        int v0 = 0;
        int v1 = 0;
        while(true) {
            int v2_1 = this.stars[p5];
            if (v0 >= v2_1.length) {
                break;
            }
            v1 += v2_1[v0];
            v0++;
        }
        return v1;
    }

    public int getUnlockChapter()
    {
        return this.unlockChapter;
    }

    public int getUnlockLevel()
    {
        return this.unlockLevel;
    }

    public boolean[] getUseHint()
    {
        return this.useHint;
    }

    public int getVersionCode()
    {
        return this.versionCode;
    }

    public long getZombieDeadlineTime(int p4)
    {
        return this.zombieDeadline[p4];
    }

    public int getZombieId()
    {
        return this.zombieId;
    }

    public boolean isBaseLevelAllPassed()
    {
        int v1 = 1;
        while (v1 <= 3) {
            if (this.stars[1][v1] != 0) {
                v1++;
            } else {
                return 0;
            }
        }
        return 1;
    }

    public boolean isChallengePassed(int p2)
    {
        return this.challenge[(p2 - 1)];
    }

    public boolean isChapterUnLocked(int p3)
    {
        if (!com.zyb.loveball.assets.Configuration.unlock) {
            if (p3 != 1) {
                if (this.stars[(p3 - 1)][10] <= 0) {
                    return 0;
                } else {
                    return 1;
                }
            } else {
                return 1;
            }
        } else {
            return 1;
        }
    }

    public boolean isFirstPlay()
    {
        return this.firstPlay;
    }

    public boolean isFirstWatchVideo()
    {
        return this.firstWatchVideo;
    }

    public boolean isGoodUnlocked(int p4, int p5)
    {
        if (p4 >= 1) {
            if (p5 != null) {
                if (p5 != 1) {
                    return this.zombies[(p4 - 1)];
                } else {
                    p4 = this.balls[(p4 - 1)];
                    return p4;
                }
            } else {
                p4 = this.pens[(p4 - 1)];
                return p4;
            }
        } else {
            boolean[] v0_9 = new StringBuilder("get good state error,id can\'t <1, id = ");
            v0_9.append(p4);
            v0_9.append(" type = ");
            v0_9.append(p5);
            com.zyb.loveball.utils.Log.log("SettingData", v0_9.toString());
            return 0;
        }
    }

    public boolean isHintCourse()
    {
        return this.hintCourse;
    }

    public boolean isInkProgressCourse()
    {
        return this.inkProgressCourse;
    }

    public boolean isLevelUnLocked(int p3, int p4, int p5)
    {
        if (!com.zyb.loveball.assets.Configuration.unlock) {
            if (p5 != null) {
                if (p5 != 1) {
                    return 0;
                } else {
                    return 1;
                }
            } else {
                return this.levels[p3][p4];
            }
        } else {
            return 1;
        }
    }

    public boolean isMusic()
    {
        return this.music;
    }

    public boolean isNetCourse()
    {
        return this.netCourse;
    }

    public boolean isNotification()
    {
        return this.notification;
    }

    public boolean isRate()
    {
        return this.rate;
    }

    public boolean isRateShow(int p2)
    {
        return this.rateShow[p2];
    }

    public boolean isRetryCourse()
    {
        return this.retryCourse;
    }

    public boolean isSound()
    {
        return this.sound;
    }

    public boolean isUseHint(int p2)
    {
        return this.useHint[p2];
    }

    public void rateShow(int p3)
    {
        this.rateShow[p3] = 1;
        return;
    }

    public void resetEffectiveBootTimesPerDay()
    {
        this.effectiveBootTimesPerDay = 0;
        return;
    }

    public void setBallDeadline(int p6)
    {
        this.ballDeadline[p6] = (System.currentTimeMillis() + 86400000);
        return;
    }

    public void setBallDeadline(long[] p1)
    {
        this.ballDeadline = p1;
        return;
    }

    public void setBallId(int p1)
    {
        this.ballId = p1;
        return;
    }

    public void setBalls(boolean[] p1)
    {
        this.balls = p1;
        return;
    }

    public void setChallenge(boolean[] p1)
    {
        this.challenge = p1;
        return;
    }

    public void setCoin(int p1)
    {
        this.coin = p1;
        return;
    }

    public void setEffectiveBootTimesPerDay(int p1)
    {
        this.effectiveBootTimesPerDay = p1;
        return;
    }

    public void setFirstPlay(boolean p1)
    {
        this.firstPlay = p1;
        return;
    }

    public void setFirstWatchVideo(boolean p1)
    {
        this.firstWatchVideo = p1;
        return;
    }

    public void setGame_time(long p1)
    {
        this.game_time = p1;
        return;
    }

    public void setGoodId(int p2, int p3)
    {
        if (p3 != 0) {
            if (p3 != 1) {
                this.zombieId = p2;
                com.zyb.loveball.utils.FlurryUtils.Skin_Zombie(p2);
                return;
            } else {
                this.ballId = p2;
                com.zyb.loveball.utils.FlurryUtils.Skin_Bomb(p2);
                return;
            }
        } else {
            this.penId = p2;
            com.zyb.loveball.utils.FlurryUtils.Skin_Pen(p2);
            return;
        }
    }

    public void setHardLevel3StarNoHint(int p7)
    {
        int v0_0 = 0;
        int v1 = 0;
        int[] v2_0 = 0;
        while(true) {
            int v3_2 = this.hardLevel3StarNoHint;
            if (v1 >= v3_2.length) {
                break;
            }
            int v4_2 = v3_2[v1];
            if (p7 == v4_2) {
                v2_0 = 1;
            }
            if (v4_2 != 0) {
                v1++;
            }
            if (v2_0 == null) {
                if (v1 == -1) {
                    v1 = v3_2.length;
                    int[] v2_3 = new int[(v3_2.length * 2)];
                    while(true) {
                        int v3_0 = this.hardLevel3StarNoHint;
                        if (v0_0 >= v3_0.length) {
                            break;
                        }
                        v2_3[v0_0] = v3_0[v0_0];
                        v0_0++;
                    }
                    this.hardLevel3StarNoHint = v2_3;
                }
                this.hardLevel3StarNoHint[v1] = p7;
                return;
            } else {
                return;
            }
        }
        v1 = -1;
    }

    public void setHardLevel3StarNoHint(int[] p1)
    {
        this.hardLevel3StarNoHint = p1;
        return;
    }

    public void setHintCourse(boolean p1)
    {
        this.hintCourse = p1;
        return;
    }

    public void setInkProgressCourse(boolean p1)
    {
        this.inkProgressCourse = p1;
        return;
    }

    public void setInstall_time(long p1)
    {
        this.install_time = p1;
        return;
    }

    public void setLastChapterInt(int p1)
    {
        this.lastChapterInt = p1;
        return;
    }

    public void setLastLevelInt(int p1)
    {
        this.lastLevelInt = p1;
        return;
    }

    public void setLastLevelInt(int p2, int p3, int p4)
    {
        if (p4 != 0) {
            if (p4 == 1) {
                this.lastHappyGlassChapterInt = p2;
                this.lastHappyGlassLevelInt = p3;
            }
            return;
        } else {
            this.lastChapterInt = p2;
            this.lastLevelInt = p3;
            return;
        }
    }

    public void setLevels(boolean[][] p1)
    {
        this.levels = p1;
        return;
    }

    public void setMusic(boolean p1)
    {
        this.music = p1;
        return;
    }

    public void setNetCourse(boolean p1)
    {
        this.netCourse = p1;
        return;
    }

    public void setNotification(boolean p1)
    {
        this.notification = p1;
        return;
    }

    public void setPenDeadline(int p6)
    {
        this.penDeadline[p6] = (System.currentTimeMillis() + 86400000);
        return;
    }

    public void setPenId(int p1)
    {
        this.penId = p1;
        return;
    }

    public void setPens(boolean[] p1)
    {
        this.pens = p1;
        return;
    }

    public void setRate(boolean p1)
    {
        this.rate = p1;
        return;
    }

    public void setRateShow(boolean[] p1)
    {
        this.rateShow = p1;
        return;
    }

    public void setRetryCourse(boolean p1)
    {
        this.retryCourse = p1;
        return;
    }

    public void setSound(boolean p1)
    {
        this.sound = p1;
        return;
    }

    public void setStar(int p2, int p3, int p4, int p5)
    {
        if (p5 != 0) {
            if (p5 == 1) {
                int[] v2_3 = this.happyGlassStars[(p2 + -1000)];
                if (p4 > v2_3[p3]) {
                    v2_3[p3] = p4;
                }
            }
        } else {
            int[] v2_1 = this.stars[p2];
            if (p4 > v2_1[p3]) {
                v2_1[p3] = p4;
                return;
            }
        }
        return;
    }

    public void setStars(int[][] p1)
    {
        this.stars = p1;
        return;
    }

    public void setUnlockChapter(int p1)
    {
        this.unlockChapter = p1;
        return;
    }

    public void setUnlockLevel(int p1)
    {
        this.unlockLevel = p1;
        return;
    }

    public void setUseHint(int p4, boolean p5)
    {
        boolean[] v0_0 = this.useHint;
        if ((p4 >= v0_0.length) && (p4 <= 1000)) {
            this.useHint = this.resizeBoolean(v0_0, (p4 + 1));
        }
        if (p4 <= 1000) {
            this.useHint[p4] = p5;
        }
        return;
    }

    public void setUseHint(boolean[] p1)
    {
        this.useHint = p1;
        return;
    }

    public void setVersionCode(int p1)
    {
        this.versionCode = p1;
        return;
    }

    public void setZombieDeadline(int p6)
    {
        this.zombieDeadline[p6] = (System.currentTimeMillis() + 86400000);
        return;
    }

    public void setZombieId(int p1)
    {
        this.zombieId = p1;
        return;
    }

    public String toString()
    {
        try {
            return com.zyb.loveball.HelloZombieGame.getJson().toJson(this);
        } catch (int v0_2) {
            v0_2.printStackTrace();
            return 0;
        }
    }

    public void unlockGood(int p4, int p5)
    {
        if (p4 < 1) {
            boolean[] v1_6 = new StringBuilder("get good state error,id can\'t <1, id = ");
            v1_6.append(p4);
            v1_6.append(" type = ");
            v1_6.append(p5);
            com.zyb.loveball.utils.Log.log("SettingData", v1_6.toString());
        }
        if (p5 != 0) {
            if (p5 != 1) {
                if (p5 == 2) {
                    this.zombies[(p4 - 1)] = 1;
                }
            } else {
                this.balls[(p4 - 1)] = 1;
            }
        } else {
            this.pens[(p4 - 1)] = 1;
        }
        this.setGoodId(p4, p5);
        com.zyb.loveball.assets.Configuration.saveData();
        return;
    }

    public void unlockLevel(int p7, int p8, int p9)
    {
        if (p9 != null) {
            if (p9 == 1) {
                boolean[] v7_3 = (p7 + -1000);
                if ((v7_3 <= com.zyb.loveball.constants.Constant.HAPPY_GLASS_CHAPTER_NUN) && (p8 <= 10)) {
                    if (this.happyGlassLevels == null) {
                        boolean[][] v9_2 = new int[2];
                        v9_2[1] = 11;
                        v9_2[0] = 50;
                        this.happyGlassLevels = ((boolean[][]) reflect.Array.newInstance(Boolean.TYPE, v9_2));
                    }
                    this.happyGlassLevels[v7_3][p8] = 1;
                }
            }
        } else {
            if ((p7 <= com.zyb.loveball.constants.Constant.CHAPTER_NUN) && (p8 <= 10)) {
                if (this.levels == null) {
                    boolean[][] v9_8 = new int[2];
                    v9_8[1] = 11;
                    v9_8[0] = 50;
                    this.levels = ((boolean[][]) reflect.Array.newInstance(Boolean.TYPE, v9_8));
                }
                this.levels[p7][p8] = 1;
                return;
            }
        }
        return;
    }

    public void unlockNextLevel(int p3, int p4, int p5)
    {
        if (p5 != 0) {
            if (p5 == 1) {
                int v5_1 = (p3 + -1000);
                int v4_1 = (p4 + 1);
                if (v4_1 > 10) {
                    v5_1 = (p3 + -999);
                    if (v5_1 > com.zyb.loveball.constants.Constant.HAPPY_GLASS_CHAPTER_NUN) {
                        v5_1 = com.zyb.loveball.constants.Constant.HAPPY_GLASS_CHAPTER_NUN;
                    }
                    v4_1 = 1;
                }
                this.happyGlassLevels[v5_1][v4_1] = 1;
            }
            return;
        } else {
            int v4_2 = (p4 + 1);
            if (v4_2 > 10) {
                p3++;
                if (p3 > com.zyb.loveball.constants.Constant.CHAPTER_NUN) {
                    p3 = com.zyb.loveball.constants.Constant.CHAPTER_NUN;
                }
                v4_2 = 1;
            }
            this.levels[p3][v4_2] = 1;
            return;
        }
    }
}
