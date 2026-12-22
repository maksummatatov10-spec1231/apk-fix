package org.hndteam.deltarune;
public final enum class DemoRenderer$eState extends java.lang.Enum {
    private static final synthetic org.hndteam.deltarune.DemoRenderer$eState[] $VALUES;
    public static final enum org.hndteam.deltarune.DemoRenderer$eState APKExpansionDownload;
    public static final enum org.hndteam.deltarune.DemoRenderer$eState DoStartup;
    public static final enum org.hndteam.deltarune.DemoRenderer$eState InitRunner;
    public static final enum org.hndteam.deltarune.DemoRenderer$eState Process;
    public static final enum org.hndteam.deltarune.DemoRenderer$eState Splash;
    public static final enum org.hndteam.deltarune.DemoRenderer$eState Splash2;
    public static final enum org.hndteam.deltarune.DemoRenderer$eState Startup;
    public static final enum org.hndteam.deltarune.DemoRenderer$eState WaitForDoStartup;
    public static final enum org.hndteam.deltarune.DemoRenderer$eState WaitOnTimer;

    private static synthetic org.hndteam.deltarune.DemoRenderer$eState[] $values()
    {
        org.hndteam.deltarune.DemoRenderer$eState[] v0_1 = new org.hndteam.deltarune.DemoRenderer$eState[9];
        v0_1[0] = org.hndteam.deltarune.DemoRenderer$eState.Startup;
        v0_1[1] = org.hndteam.deltarune.DemoRenderer$eState.Splash;
        v0_1[2] = org.hndteam.deltarune.DemoRenderer$eState.Splash2;
        v0_1[3] = org.hndteam.deltarune.DemoRenderer$eState.APKExpansionDownload;
        v0_1[4] = org.hndteam.deltarune.DemoRenderer$eState.InitRunner;
        v0_1[5] = org.hndteam.deltarune.DemoRenderer$eState.WaitForDoStartup;
        v0_1[6] = org.hndteam.deltarune.DemoRenderer$eState.WaitOnTimer;
        v0_1[7] = org.hndteam.deltarune.DemoRenderer$eState.DoStartup;
        v0_1[8] = org.hndteam.deltarune.DemoRenderer$eState.Process;
        return v0_1;
    }

    static DemoRenderer$eState()
    {
        org.hndteam.deltarune.DemoRenderer$eState.Startup = new org.hndteam.deltarune.DemoRenderer$eState("Startup", 0);
        org.hndteam.deltarune.DemoRenderer$eState.Splash = new org.hndteam.deltarune.DemoRenderer$eState("Splash", 1);
        org.hndteam.deltarune.DemoRenderer$eState.Splash2 = new org.hndteam.deltarune.DemoRenderer$eState("Splash2", 2);
        org.hndteam.deltarune.DemoRenderer$eState.APKExpansionDownload = new org.hndteam.deltarune.DemoRenderer$eState("APKExpansionDownload", 3);
        org.hndteam.deltarune.DemoRenderer$eState.InitRunner = new org.hndteam.deltarune.DemoRenderer$eState("InitRunner", 4);
        org.hndteam.deltarune.DemoRenderer$eState.WaitForDoStartup = new org.hndteam.deltarune.DemoRenderer$eState("WaitForDoStartup", 5);
        org.hndteam.deltarune.DemoRenderer$eState.WaitOnTimer = new org.hndteam.deltarune.DemoRenderer$eState("WaitOnTimer", 6);
        org.hndteam.deltarune.DemoRenderer$eState.DoStartup = new org.hndteam.deltarune.DemoRenderer$eState("DoStartup", 7);
        org.hndteam.deltarune.DemoRenderer$eState.Process = new org.hndteam.deltarune.DemoRenderer$eState("Process", 8);
        org.hndteam.deltarune.DemoRenderer$eState.$VALUES = org.hndteam.deltarune.DemoRenderer$eState.$values();
        return;
    }

    private DemoRenderer$eState(String p1, int p2)
    {
        super(p1, p2);
        return;
    }

    public static org.hndteam.deltarune.DemoRenderer$eState valueOf(String p1)
    {
        return ((org.hndteam.deltarune.DemoRenderer$eState) Enum.valueOf(org.hndteam.deltarune.DemoRenderer$eState, p1));
    }

    public static org.hndteam.deltarune.DemoRenderer$eState[] values()
    {
        return ((org.hndteam.deltarune.DemoRenderer$eState[]) org.hndteam.deltarune.DemoRenderer$eState.$VALUES.clone());
    }
}
