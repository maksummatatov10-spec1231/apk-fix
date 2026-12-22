package org.hndteam.deltarune;
 class RunnerKeyboardController$1 implements java.lang.Runnable {
    final synthetic org.hndteam.deltarune.RunnerKeyboardController this$0;
    final synthetic org.hndteam.deltarune.RunnerKeyboardController val$keyboardController;

    RunnerKeyboardController$1(org.hndteam.deltarune.RunnerKeyboardController p1, org.hndteam.deltarune.RunnerKeyboardController p2)
    {
        this.this$0 = p1;
        this.val$keyboardController = p2;
        return;
    }

    public void run()
    {
        org.hndteam.deltarune.RunnerKeyboardController v2_0 = this.this$0;
        org.hndteam.deltarune.RunnerKeyboardController.access$002(this.this$0, new org.hndteam.deltarune.RunnerKeyboardController$KeyboardInputEditText(v2_0, org.hndteam.deltarune.RunnerKeyboardController.access$100(v2_0), this.val$keyboardController));
        org.hndteam.deltarune.RunnerKeyboardController.access$000(this.this$0).addTextChangedListener(new org.hndteam.deltarune.RunnerKeyboardController$1$1(this));
        org.hndteam.deltarune.RunnerKeyboardController.access$000(this.this$0).setOnEditorActionListener(new org.hndteam.deltarune.RunnerKeyboardController$1$2(this));
        int[] v0_5 = new android.widget.RelativeLayout$LayoutParams(1, 1);
        v0_5.leftMargin = -1;
        v0_5.topMargin = -1;
        org.hndteam.deltarune.RunnerKeyboardController.access$000(this.this$0).setLayoutParams(v0_5);
        org.hndteam.deltarune.RunnerKeyboardController.access$000(this.this$0).setFocusable(1);
        org.hndteam.deltarune.RunnerKeyboardController.access$000(this.this$0).setFocusableInTouchMode(1);
        org.hndteam.deltarune.RunnerKeyboardController.access$000(this.this$0).setSingleLine(1);
        org.hndteam.deltarune.RunnerKeyboardController.access$000(this.this$0).setBackgroundColor(0);
        org.hndteam.deltarune.RunnerKeyboardController.access$000(this.this$0).setTextColor(0);
        org.hndteam.deltarune.RunnerKeyboardController.access$000(this.this$0).setCursorVisible(0);
        int[] v0_20 = ((android.view.ViewGroup) org.hndteam.deltarune.RunnerKeyboardController.access$400(this.this$0));
        v0_20.setDescendantFocusability(131072);
        v0_20.setFocusableInTouchMode(1);
        v0_20.addView(org.hndteam.deltarune.RunnerKeyboardController.access$000(this.this$0));
        this.this$0.SetInputString(new int[] {0}), 1);
        return;
    }
}
