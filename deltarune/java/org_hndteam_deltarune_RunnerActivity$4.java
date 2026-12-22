package org.hndteam.deltarune;
 class RunnerActivity$4 implements android.view.View$OnSystemUiVisibilityChangeListener {
    final synthetic org.hndteam.deltarune.RunnerActivity this$0;

    RunnerActivity$4(org.hndteam.deltarune.RunnerActivity p1)
    {
        this.this$0 = p1;
        return;
    }

    public void onSystemUiVisibilityChange(int p1)
    {
        this.this$0.setupUiVisibility();
        this.this$0.setupUiVisibilityDelayed();
        return;
    }
}
