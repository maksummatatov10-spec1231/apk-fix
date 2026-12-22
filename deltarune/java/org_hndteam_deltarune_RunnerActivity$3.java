package org.hndteam.deltarune;
 class RunnerActivity$3 implements java.lang.Runnable {
    final synthetic org.hndteam.deltarune.RunnerActivity this$0;
    final synthetic android.view.Display$Mode val$selectedMode;

    RunnerActivity$3(org.hndteam.deltarune.RunnerActivity p1, android.view.Display$Mode p2)
    {
        this.this$0 = p1;
        this.val$selectedMode = p2;
        return;
    }

    public void run()
    {
        String v0_6 = org.hndteam.deltarune.RunnerActivity.CurrentActivity.getWindow();
        String v1_5 = v0_6.getAttributes();
        androidx.print.PrintHelper$$ExternalSyntheticApiModelOutline0.m(v1_5, androidx.print.PrintHelper$$ExternalSyntheticApiModelOutline0.m(this.val$selectedMode));
        v0_6.setAttributes(v1_5);
        com.yoyogames.runner.RunnerJNILib.mCurrentRefreshRate = Math.round(androidx.print.PrintHelper$$ExternalSyntheticApiModelOutline0.m(this.val$selectedMode));
        com.yoyogames.runner.RunnerJNILib.OnDisplayFrequencyChanged();
        org.hndteam.deltarune.RunnerActivity.CurrentDisplayMode = this.val$selectedMode;
        org.hndteam.deltarune.RunnerActivity.DisplayUpdatePending.set(0);
        String v0_8 = new StringBuilder("Selected activity refresh rate: ");
        v0_8.append(String.valueOf(com.yoyogames.runner.RunnerJNILib.mCurrentRefreshRate));
        android.util.Log.i("yoyo", v0_8.toString());
        return;
    }
}
