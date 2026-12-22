package org.hndteam.deltarune;
 class RunnerKeyboardController$1$2 implements android.widget.TextView$OnEditorActionListener {
    final synthetic org.hndteam.deltarune.RunnerKeyboardController$1 this$1;

    RunnerKeyboardController$1$2(org.hndteam.deltarune.RunnerKeyboardController$1 p1)
    {
        this.this$1 = p1;
        return;
    }

    public boolean onEditorAction(android.widget.TextView p1, int p2, android.view.KeyEvent p3)
    {
        com.yoyogames.runner.RunnerJNILib.KeyEvent(0, 13, 13, 4355);
        com.yoyogames.runner.RunnerJNILib.KeyEvent(1, 13, 13, 4355);
        return 1;
    }
}
