package com.llx.hpwheels;
public class DoodleHelperAndroid extends com.zyb.loveball.DoodleHelper {

    public DoodleHelperAndroid()
    {
        return;
    }

    public void showBanner(boolean p1)
    {
        com.doodlemobile.helper.DoodleAds.showBanner(p1);
        return;
    }

    public void showInterstitial()
    {
        com.doodlemobile.helper.DoodleAds.showInterstitial();
        return;
    }
}
