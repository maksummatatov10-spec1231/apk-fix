package com.zyb.loveball.dialogs;
public class FailureDialog extends com.zyb.loveball.dialogs.BaseDialog {
    com.zyb.loveball.dialogs.FailureDialog$ReviveDialogListener reviveDialogListener;

    public FailureDialog()
    {
        return;
    }

    protected void initButtons()
    {
        this.group.findActor("btn_no", com.badlogic.gdx.scenes.scene2d.Touchable.enabled).addListener(new com.zyb.loveball.dialogs.FailureDialog$1(this));
        this.group.findActor("btn_yes", com.badlogic.gdx.scenes.scene2d.Touchable.enabled).addListener(new com.zyb.loveball.dialogs.FailureDialog$2(this));
        return;
    }

    protected void layout()
    {
        super.layout();
        this.group.setY((((com.zyb.loveball.HelloZombieGame.getViewport().getWorldHeight() - 1145569280) / 1073741824) + this.group.getY()));
        return;
    }

    public void load(com.badlogic.gdx.scenes.scene2d.Group p1)
    {
        super.load(p1);
        return;
    }

    public void setReviveDialogListener(com.zyb.loveball.dialogs.FailureDialog$ReviveDialogListener p1)
    {
        this.reviveDialogListener = p1;
        return;
    }

    public void show(com.badlogic.gdx.scenes.scene2d.Group p2)
    {
        super.show(p2);
        p2.addActor(this.group);
        this.group.setTouchable(com.badlogic.gdx.scenes.scene2d.Touchable.enabled);
        com.zyb.loveball.HelloZombieGame.resumeInputProcessor();
        String v2_1 = this.group.findActor("coin_font");
        if (v2_1 != null) {
            this.coinLabel = ((com.badlogic.gdx.scenes.scene2d.ui.Label) v2_1);
            com.zyb.loveball.utils.Log.log("SuccessDialog", "find coin label");
        }
        this.update();
        return;
    }
}
