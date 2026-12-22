package org.hndteam.deltarune;
 class DemoRenderer$1 implements java.lang.Runnable {
    final synthetic org.hndteam.deltarune.DemoRenderer this$0;

    DemoRenderer$1(org.hndteam.deltarune.DemoRenderer p1)
    {
        this.this$0 = p1;
        return;
    }

    public void run()
    {
        android.app.AlertDialog v0_1 = new android.app.AlertDialog$Builder(com.yoyogames.runner.RunnerJNILib.ms_context);
        android.app.AlertDialog$Builder v1_5 = new StringBuilder("Unable to find library for this devices architecture, which is ");
        v1_5.append(System.getProperty("os.arch"));
        v1_5.append(", ensure you have included the correct architecture in your APK");
        v0_1.setMessage(v1_5.toString()).setCancelable(0).setPositiveButton("OK", new org.hndteam.deltarune.DemoRenderer$1$1(this));
        v0_1.create().show();
        return;
    }
}
