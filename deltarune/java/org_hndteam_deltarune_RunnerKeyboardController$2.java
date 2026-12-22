package org.hndteam.deltarune;
 class RunnerKeyboardController$2 extends org.hndteam.deltarune.RunnerKeyboardController$KeyboardResultReceiver {
    final synthetic org.hndteam.deltarune.RunnerKeyboardController this$0;

    RunnerKeyboardController$2(org.hndteam.deltarune.RunnerKeyboardController p1, org.hndteam.deltarune.RunnerKeyboardController p2)
    {
        this.this$0 = p1;
        super(p1, p2);
        return;
    }

    protected void onReceiveResult(int p2, android.os.Bundle p3)
    {
        super.onReceiveResult(p2, p3);
        if (p2 == null) {
            this.m_keyboardController.SetVirtualKeyboardActive(1);
        } else {
            if (p2 != 1) {
                if (p2 == 2) {
                } else {
                    if (p2 != 3) {
                        this.m_keyboardController.UpdateKeyboardStatusFromIMMResult(p2);
                        this.m_keyboardController.VirtualKeyboardReportStatus();
                        return;
                    }
                }
            }
            this.m_keyboardController.SetVirtualKeyboardActive(0);
        }
        this.m_keyboardController.UpdateKeyboardStatusFromIMMResult(p2);
        this.m_keyboardController.VirtualKeyboardReportStatus();
        return;
    }
}
