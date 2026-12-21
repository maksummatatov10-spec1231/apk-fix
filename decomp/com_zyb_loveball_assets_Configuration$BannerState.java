package com.zyb.loveball.assets;
public final enum class Configuration$BannerState extends java.lang.Enum {
    private static final synthetic com.zyb.loveball.assets.Configuration$BannerState[] $VALUES;
    public static final enum com.zyb.loveball.assets.Configuration$BannerState ad;
    public static final enum com.zyb.loveball.assets.Configuration$BannerState none;
    public static final enum com.zyb.loveball.assets.Configuration$BannerState video;

    private static synthetic com.zyb.loveball.assets.Configuration$BannerState[] $values()
    {
        com.zyb.loveball.assets.Configuration$BannerState[] v0_1 = new com.zyb.loveball.assets.Configuration$BannerState[3];
        v0_1[0] = com.zyb.loveball.assets.Configuration$BannerState.none;
        v0_1[1] = com.zyb.loveball.assets.Configuration$BannerState.ad;
        v0_1[2] = com.zyb.loveball.assets.Configuration$BannerState.video;
        return v0_1;
    }

    static Configuration$BannerState()
    {
        com.zyb.loveball.assets.Configuration$BannerState.none = new com.zyb.loveball.assets.Configuration$BannerState("none", 0);
        com.zyb.loveball.assets.Configuration$BannerState.ad = new com.zyb.loveball.assets.Configuration$BannerState("ad", 1);
        com.zyb.loveball.assets.Configuration$BannerState.video = new com.zyb.loveball.assets.Configuration$BannerState("video", 2);
        com.zyb.loveball.assets.Configuration$BannerState.$VALUES = com.zyb.loveball.assets.Configuration$BannerState.$values();
        return;
    }

    private Configuration$BannerState(String p1, int p2)
    {
        super(p1, p2);
        return;
    }

    public static com.zyb.loveball.assets.Configuration$BannerState valueOf(String p1)
    {
        return ((com.zyb.loveball.assets.Configuration$BannerState) Enum.valueOf(com.zyb.loveball.assets.Configuration$BannerState, p1));
    }

    public static com.zyb.loveball.assets.Configuration$BannerState[] values()
    {
        return ((com.zyb.loveball.assets.Configuration$BannerState[]) com.zyb.loveball.assets.Configuration$BannerState.$VALUES.clone());
    }
}
