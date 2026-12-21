package com.zyb.loveball.constants;
public class Constant {
    public static final int BALLID_PREFIX = 100000;
    public static float BANNER_AD_TIME = 0;
    public static float BANNER_VIDEO_TIME = 0;
    public static final int BOMB_ID_1 = 2;
    public static final int BOMB_ID_2 = 3;
    public static final int CHALLENGE_2_COUNTDOWN = 30;
    public static final int[] CHALLENGE_NUN = None;
    public static int CHAPTER_NUN = 33;
    public static final float CHECK_SIZE = 1027101163;
    public static final float GAME_CAMERA_ZOOM = 64;
    public static final int HAPPYGLASS_SECONDS = 30;
    public static int HAPPY_GLASS_CHAPTER_NUN = 1;
    public static final String LEVEL_PIC_PATH = "level_pic/";
    public static final float LINESIZE = 1022739087;
    public static final float MINBOXLENGTH = 1008981770;
    public static final float SCALE = 1011666125;
    public static final int SCREEN_SHOT_H_BIG = 500;
    public static final int SCREEN_SHOT_H_SMALL = 260;
    public static final int SCREEN_SHOT_W_BIG = 300;
    public static final int SCREEN_SHOT_W_SMALL = 165;
    public static final float TIME_STEP = 1015580809;
    public static final float TIME_STEP_BULLET = 998803593;
    public static final com.zyb.loveball.constants.Constant$BaseAttribute ball = None;
    public static final com.zyb.loveball.constants.Constant$BaseAttribute ball_bouncy = None;
    public static final com.badlogic.gdx.graphics.Color[] challengeColors = None;
    public static final com.zyb.loveball.constants.Constant$BaseAttribute dynamic_object = None;
    public static final float friction = 1045220557;
    public static final com.zyb.loveball.constants.Constant$BaseAttribute ground = None;
    public static float handSecond = 0;
    public static float hintCourseSecond = 0;
    public static final int ink_progress_course = 2;
    public static final com.zyb.loveball.constants.Constant$BaseAttribute line;
    public static float retryCourseSecond;
    public static int[] rewardNum;
    public static final com.zyb.loveball.constants.Constant$BaseAttribute seesaw;
    public static final com.zyb.loveball.constants.Constant$BaseAttribute zombie;

    static Constant()
    {
        int v1_0 = new int[0];
        com.zyb.loveball.constants.Constant.CHALLENGE_NUN = v1_0;
        int v1_3 = new com.badlogic.gdx.graphics.Color[4];
        v1_3[0] = new com.badlogic.gdx.graphics.Color(1063379426, 1058576537, 1062721496, 1065353216);
        v1_3[1] = new com.badlogic.gdx.graphics.Color(1060747706, 1058971295, 1063708391, 1065353216);
        v1_3[2] = new com.badlogic.gdx.graphics.Color(1064497907, 1059760811, 1057129091, 1065353216);
        v1_3[3] = new com.badlogic.gdx.graphics.Color(0, 0, 0, 1065353216);
        com.zyb.loveball.constants.Constant.challengeColors = v1_3;
        com.zyb.loveball.constants.Constant.handSecond = 1088421888;
        com.zyb.loveball.constants.Constant.hintCourseSecond = 1088421888;
        com.zyb.loveball.constants.Constant.retryCourseSecond = 1088421888;
        com.zyb.loveball.constants.Constant.ball = new com.zyb.loveball.constants.Constant$BaseAttribute(1036831949, 1036831949, 1036831949);
        com.zyb.loveball.constants.Constant.ball_bouncy = new com.zyb.loveball.constants.Constant$BaseAttribute(1036831949, 1056964608, 1036831949);
        com.zyb.loveball.constants.Constant.zombie = new com.zyb.loveball.constants.Constant$BaseAttribute(1036831949, 0, 1036831949);
        com.zyb.loveball.constants.Constant.line = new com.zyb.loveball.constants.Constant$BaseAttribute(1058642330, 0, 1036831949);
        com.zyb.loveball.constants.Constant.seesaw = new com.zyb.loveball.constants.Constant$BaseAttribute(1036831949, 0, 1036831949);
        com.zyb.loveball.constants.Constant.ground = new com.zyb.loveball.constants.Constant$BaseAttribute(1056964608, 0, 1036831949);
        com.zyb.loveball.constants.Constant.dynamic_object = new com.zyb.loveball.constants.Constant$BaseAttribute(1036831949, 0, 1036831949);
        com.zyb.loveball.constants.Constant.BANNER_AD_TIME = 1133903872;
        com.zyb.loveball.constants.Constant.BANNER_VIDEO_TIME = 1106247680;
        int[] v0_25 = new int[11];
        v0_25 = {0, 230, 200, 150, 0, 0, 0, 70, 100, 0, 0};
        com.zyb.loveball.constants.Constant.rewardNum = v0_25;
        return;
    }

    public Constant()
    {
        return;
    }
}
