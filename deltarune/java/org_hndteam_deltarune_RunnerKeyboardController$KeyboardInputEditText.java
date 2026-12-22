package org.hndteam.deltarune;
 class RunnerKeyboardController$KeyboardInputEditText extends androidx.appcompat.widget.AppCompatEditText {
    protected org.hndteam.deltarune.RunnerKeyboardController m_keyboardController;
    final synthetic org.hndteam.deltarune.RunnerKeyboardController this$0;

    public RunnerKeyboardController$KeyboardInputEditText(org.hndteam.deltarune.RunnerKeyboardController p1, android.content.Context p2, org.hndteam.deltarune.RunnerKeyboardController p3)
    {
        this.this$0 = p1;
        super(p2);
        super.m_keyboardController = p3;
        return;
    }

    public boolean isSuggestionsEnabled()
    {
        boolean v0_0 = this.m_keyboardController;
        if (!v0_0) {
            return super.isSuggestionsEnabled();
        } else {
            return v0_0.GetPredictiveTextEnabled();
        }
    }

    public boolean onCheckIsTextEditor()
    {
        return 1;
    }

    public android.view.inputmethod.InputConnection onCreateInputConnection(android.view.inputmethod.EditorInfo p5)
    {
        return new org.hndteam.deltarune.RunnerKeyboardController$KeyboardInputConnectionWrapper(this.this$0, super.onCreateInputConnection(p5), 1, this.m_keyboardController);
    }

    public boolean onKeyPreIme(int p3, android.view.KeyEvent p4)
    {
        if ((p4.getAction() == 1) && ((p3 == 4) || ((p3 == 97) && ((p4.getSource() & 1025) == 1025)))) {
            this.this$0.VirtualKeyboardHide();
        }
        return 0;
    }
}
