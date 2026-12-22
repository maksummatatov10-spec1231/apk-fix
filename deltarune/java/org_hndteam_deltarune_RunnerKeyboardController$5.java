package org.hndteam.deltarune;
 class RunnerKeyboardController$5 implements java.lang.Runnable {
    final synthetic org.hndteam.deltarune.RunnerKeyboardController this$0;
    final synthetic int val$_autoCapitalizationType;
    final synthetic int[] val$_inputString;
    final synthetic int val$_keyboardType;
    final synthetic boolean val$_predictiveTextEnabled;
    final synthetic int val$_returnKeyType;
    final synthetic boolean val$_toggleOn;

    RunnerKeyboardController$5(org.hndteam.deltarune.RunnerKeyboardController p1, boolean p2, int p3, int p4, boolean p5, int p6, int[] p7)
    {
        this.this$0 = p1;
        this.val$_toggleOn = p2;
        this.val$_keyboardType = p3;
        this.val$_autoCapitalizationType = p4;
        this.val$_predictiveTextEnabled = p5;
        this.val$_returnKeyType = p6;
        this.val$_inputString = p7;
        return;
    }

    public void run()
    {
        if (this.val$_toggleOn != 1) {
            org.hndteam.deltarune.RunnerKeyboardController.access$000(this.this$0).clearFocus();
            org.hndteam.deltarune.RunnerKeyboardController.access$1000(this.this$0).hideSoftInputFromWindow(org.hndteam.deltarune.RunnerKeyboardController.access$000(this.this$0).getWindowToken(), 0, org.hndteam.deltarune.RunnerKeyboardController.access$900(this.this$0));
        } else {
            android.view.inputmethod.InputMethodManager v0_5;
            switch (this.val$_keyboardType) {
                case 0:
                    v0_5 = 1;
                    break;
                case 1:
                default:
                    v0_5 = 0;
                    break;
                case 2:
                    v0_5 = 16;
                    break;
                case 3:
                    v0_5 = 32;
                    break;
                case 4:
                    v0_5 = 2;
                    break;
                case 5:
                    v0_5 = 3;
                    break;
                case 6:
                    v0_5 = 96;
                    break;
            }
            boolean v5_0 = this.val$_autoCapitalizationType;
            if (v5_0 == 1) {
                v0_5 |= 8192;
            } else {
                if (v5_0 == 2) {
                    v0_5 |= 16384;
                } else {
                    if (v5_0 == 3) {
                        v0_5 |= 4096;
                    }
                }
            }
            if (!this.val$_predictiveTextEnabled) {
                org.hndteam.deltarune.RunnerKeyboardController$KeyboardResultReceiver v3_8;
                if (!android.os.Build.MANUFACTURER.equalsIgnoreCase("HTC")) {
                    v3_8 = 524432;
                } else {
                    v3_8 = 524288;
                }
                v0_5 |= v3_8;
            }
            int v4_2 = 838860805;
            int v6 = 838860802;
            String v7 = 0;
            switch (this.val$_returnKeyType) {
                case 1:
                    v7 = "Go";
                    v4_2 = 838860802;
                    break;
                case 2:
                    v7 = "Google";
                    v4_2 = 838860803;
                    break;
                case 3:
                    v7 = "Join";
                    break;
                case 4:
                    v7 = "Next";
                    break;
                case 5:
                    v7 = "Route";
                    break;
                case 7:
                    v4_2 = 838860804;
                    break;
                case 8:
                    v7 = "Yahoo";
                    break;
                case 9:
                    v4_2 = 838860806;
                    break;
                case 10:
                    v7 = "Continue";
                    break;
                case 11:
                    v7 = "Emergency Call";
                    break;
                default:
                    v4_2 = 838860800;
            }
            org.hndteam.deltarune.RunnerKeyboardController$KeyboardResultReceiver v3_11 = (-98305 & v4_2);
            org.hndteam.deltarune.RunnerKeyboardController.access$502(this.this$0, this.val$_keyboardType);
            org.hndteam.deltarune.RunnerKeyboardController.access$602(this.this$0, this.val$_returnKeyType);
            org.hndteam.deltarune.RunnerKeyboardController.access$702(this.this$0, this.val$_autoCapitalizationType);
            org.hndteam.deltarune.RunnerKeyboardController.access$802(this.this$0, this.val$_predictiveTextEnabled);
            org.hndteam.deltarune.RunnerKeyboardController.access$000(this.this$0).setImeOptions(v3_11);
            org.hndteam.deltarune.RunnerKeyboardController.access$000(this.this$0).setImeActionLabel(v7, v3_11);
            org.hndteam.deltarune.RunnerKeyboardController.access$000(this.this$0).setInputType(v0_5);
            org.hndteam.deltarune.RunnerKeyboardController.access$000(this.this$0).requestFocus();
            this.this$0.SetInputString(this.val$_inputString, 1);
            org.hndteam.deltarune.RunnerKeyboardController.access$1000(this.this$0).showSoftInput(org.hndteam.deltarune.RunnerKeyboardController.access$000(this.this$0), 0, org.hndteam.deltarune.RunnerKeyboardController.access$900(this.this$0));
        }
        return;
    }
}
