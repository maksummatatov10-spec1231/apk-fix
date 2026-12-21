package com.zyb.loveball.constants;
public class GoodsCost {
    public static final int[] ball;
    public static final int[] pen;

    static GoodsCost()
    {
        int[] v1 = new int[8];
        v1 = {0, 100, 200, 500, 1000, 2000, 5000, 10000};
        com.zyb.loveball.constants.GoodsCost.pen = v1;
        int[] v0_1 = new int[8];
        v0_1 = {0, 100, 200, 500, 1000, 2000, 5000, 10000};
        com.zyb.loveball.constants.GoodsCost.ball = v0_1;
        return;
    }

    public GoodsCost()
    {
        return;
    }
}
