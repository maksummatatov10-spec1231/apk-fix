package org.hndteam.deltarune;
 class RunnerKeyboardController$KeyboardLayoutListener implements android.view.ViewTreeObserver$OnGlobalLayoutListener {
    protected org.hndteam.deltarune.RunnerKeyboardController m_keyboardController;
    final synthetic org.hndteam.deltarune.RunnerKeyboardController this$0;

    RunnerKeyboardController$KeyboardLayoutListener(org.hndteam.deltarune.RunnerKeyboardController p1, org.hndteam.deltarune.RunnerKeyboardController p2)
    {
        this.this$0 = p1;
        this.m_keyboardController = p2;
        return;
    }

    public void onGlobalLayout()
    {
        this.m_keyboardController.OnActivityLayoutChanged();
        return;
    }
}
