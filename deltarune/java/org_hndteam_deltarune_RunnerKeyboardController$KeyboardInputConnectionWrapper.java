package org.hndteam.deltarune;
 class RunnerKeyboardController$KeyboardInputConnectionWrapper extends android.view.inputmethod.InputConnectionWrapper {
    protected android.view.inputmethod.InputConnection m_inputConnection;
    protected org.hndteam.deltarune.RunnerKeyboardController m_keyboardController;
    final synthetic org.hndteam.deltarune.RunnerKeyboardController this$0;

    public RunnerKeyboardController$KeyboardInputConnectionWrapper(org.hndteam.deltarune.RunnerKeyboardController p1, android.view.inputmethod.InputConnection p2, boolean p3, org.hndteam.deltarune.RunnerKeyboardController p4)
    {
        this.this$0 = p1;
        super(p2, p3);
        super.m_keyboardController = p4;
        super.m_inputConnection = p2;
        return;
    }

    public boolean setComposingRegion(int p5, int p6)
    {
        if (p5 > 0) {
            String v0_2;
            String v0_4 = this.getExtractedText(new android.view.inputmethod.ExtractedTextRequest(), 0);
            if ((v0_4 == null) || (v0_4.text == null)) {
                v0_2 = "";
            } else {
                v0_2 = v0_4.text.toString();
            }
            boolean v1_0 = v0_2.length();
            if (v1_0) {
                p5 = Math.min(p5, (v1_0 - 1));
                while (p5 > 0) {
                    boolean v1_3 = v0_2.charAt((p5 - 1));
                    String v3 = Character.toString(v1_3);
                    if ((Character.isWhitespace(v1_3) == 1) || (java.util.regex.Pattern.matches("\\p{Punct}", v3) == 1)) {
                        break;
                    }
                    p5--;
                }
            }
        }
        return super.setComposingRegion(p5, p6);
    }

    public void setTarget(android.view.inputmethod.InputConnection p1)
    {
        super.setTarget(p1);
        this.m_inputConnection = p1;
        return;
    }
}
