package com.llx.hpwheels;
 class AndroidLauncher$2 implements android.view.View$OnSystemUiVisibilityChangeListener {
    final synthetic com.llx.hpwheels.AndroidLauncher this$0;

    AndroidLauncher$2(com.llx.hpwheels.AndroidLauncher p1)
    {
        this.this$0 = p1;
        return;
    }

    public void onSystemUiVisibilityChange(int p1)
    {
        if ((p1 & 4) == 0) {
            com.llx.hpwheels.AndroidLauncher.access$000(this.this$0);
        }
        return;
    }
}
