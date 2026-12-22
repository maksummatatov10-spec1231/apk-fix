package org.hndteam.deltarune;
 class RunnerActivity$2 extends android.content.BroadcastReceiver {
    final synthetic org.hndteam.deltarune.RunnerActivity this$0;

    RunnerActivity$2(org.hndteam.deltarune.RunnerActivity p1)
    {
        this.this$0 = p1;
        return;
    }

    public void onReceive(android.content.Context p2, android.content.Intent p3)
    {
        boolean v2_0 = p3.getAction();
        p3.getParcelableExtra("android.bluetooth.device.extra.DEVICE");
        if (!"android.bluetooth.device.action.ACL_CONNECTED".equals(v2_0)) {
            if ("android.bluetooth.device.action.ACL_DISCONNECTED".equals(v2_0)) {
                com.yoyogames.runner.RunnerJNILib.onGamepadChange();
            }
        } else {
            com.yoyogames.runner.RunnerJNILib.onGamepadChange();
        }
        return;
    }
}
