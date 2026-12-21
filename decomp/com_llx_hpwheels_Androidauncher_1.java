package com.llx.hpwheels;
 class AndroidLauncher$1 implements com.zyb.loveball.utils.FlurryUtils$FlurryListener {
    final synthetic com.llx.hpwheels.AndroidLauncher this$0;

    AndroidLauncher$1(com.llx.hpwheels.AndroidLauncher p1)
    {
        this.this$0 = p1;
        return;
    }

    public void logEvent(String p3, java.util.Map p4)
    {
        try {
            com.flurry.android.FlurryAgent.logEvent(p3, p4);
            StringBuilder v1_1 = new StringBuilder();
            v1_1.append(p3);
            v1_1.append(" ----> ");
            v1_1.append(p4);
            android.util.Log.i("FlurryAgent", v1_1.toString());
            return;
        } catch (Exception v3_1) {
            v3_1.printStackTrace();
            return;
        }
    }
}
