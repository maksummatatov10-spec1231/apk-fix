package org.hndteam.deltarune;
 class RunnerKeyboardController$1$1 implements android.text.TextWatcher {
    final synthetic org.hndteam.deltarune.RunnerKeyboardController$1 this$1;

    RunnerKeyboardController$1$1(org.hndteam.deltarune.RunnerKeyboardController$1 p1)
    {
        this.this$1 = p1;
        return;
    }

    public void afterTextChanged(android.text.Editable p1)
    {
        return;
    }

    public void beforeTextChanged(CharSequence p1, int p2, int p3, int p4)
    {
        return;
    }

    public void onTextChanged(CharSequence p1, int p2, int p3, int p4)
    {
        if (org.hndteam.deltarune.RunnerKeyboardController.access$200(this.this$1.this$0)) {
            int[] v1_3 = p1.toString();
            if (v1_3.length() != 0) {
                int[] v1_1 = org.hndteam.deltarune.RunnerKeyboardController.access$300(v1_3);
                com.yoyogames.runner.RunnerJNILib.OnVirtualKeyboardTextInserted(v1_1, v1_1.length);
                return;
            } else {
                com.yoyogames.runner.RunnerJNILib.OnVirtualKeyboardTextInserted(new int[] {0}), 0);
                return;
            }
        } else {
            return;
        }
    }
}
