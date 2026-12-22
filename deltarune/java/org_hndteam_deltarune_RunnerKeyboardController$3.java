package org.hndteam.deltarune;
 class RunnerKeyboardController$3 extends org.hndteam.deltarune.RunnerKeyboardController$KeyboardResultReceiver {
    final synthetic org.hndteam.deltarune.RunnerKeyboardController this$0;

    RunnerKeyboardController$3(org.hndteam.deltarune.RunnerKeyboardController p1, org.hndteam.deltarune.RunnerKeyboardController p2)
    {
        this.this$0 = p1;
        super(p1, p2);
        return;
    }

    protected void onReceiveResult(int p1, android.os.Bundle p2)
    {
        super.onReceiveResult(p1, p2);
        this.m_keyboardController.VirtualKeyboardReportStatus();
        return;
    }
}
