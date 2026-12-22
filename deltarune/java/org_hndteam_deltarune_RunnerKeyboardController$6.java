package org.hndteam.deltarune;
 class RunnerKeyboardController$6 implements java.lang.Runnable {
    final synthetic org.hndteam.deltarune.RunnerKeyboardController this$0;
    final synthetic int val$_resultCode;

    RunnerKeyboardController$6(org.hndteam.deltarune.RunnerKeyboardController p1, int p2)
    {
        this.this$0 = p1;
        this.val$_resultCode = p2;
        return;
    }

    public void run()
    {
        org.hndteam.deltarune.RunnerKeyboardController v0_0 = this.val$_resultCode;
        if (v0_0 != 3) {
            if (v0_0 != 2) {
                this.this$0.VirtualKeyboardReportStatus();
            } else {
                org.hndteam.deltarune.RunnerKeyboardController.access$1000(this.this$0).hideSoftInputFromWindow(org.hndteam.deltarune.RunnerKeyboardController.access$000(this.this$0).getWindowToken(), 0, org.hndteam.deltarune.RunnerKeyboardController.access$1100(this.this$0));
            }
        } else {
            org.hndteam.deltarune.RunnerKeyboardController.access$1000(this.this$0).showSoftInput(org.hndteam.deltarune.RunnerKeyboardController.access$000(this.this$0), 0, org.hndteam.deltarune.RunnerKeyboardController.access$1100(this.this$0));
        }
        return;
    }
}
