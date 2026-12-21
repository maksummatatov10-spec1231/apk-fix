package com.zyb.loveball.dialogs;
public class HintConfirmDialog extends com.zyb.loveball.dialogs.BaseDialog {
    com.zyb.loveball.dialogs.HintConfirmDialog$HintConfirmDialogListener hintConfirmDialogListener;

    public HintConfirmDialog()
    {
        return;
    }

    protected void initButtons()
    {
        super.initButtons();
        this.group.findActor("btn_yes", com.badlogic.gdx.scenes.scene2d.Touchable.enabled).addListener(new com.zyb.loveball.dialogs.HintConfirmDialog$1(this));
        this.group.findActor("btn_no", com.badlogic.gdx.scenes.scene2d.Touchable.enabled).addListener(new com.zyb.loveball.dialogs.HintConfirmDialog$2(this));
        return;
    }

    public void setHintConfirmDialogListener(com.zyb.loveball.dialogs.HintConfirmDialog$HintConfirmDialogListener p1)
    {
        this.hintConfirmDialogListener = p1;
        return;
    }

    public void show(com.badlogic.gdx.scenes.scene2d.Group p1)
    {
        super.show(p1);
        return;
    }

    public void update()
    {
        super.update();
        if (!com.zyb.loveball.assets.Configuration.videoAdReady) {
            this.group.findActor("btn_yes").setTouchable(com.badlogic.gdx.scenes.scene2d.Touchable.disabled);
            this.group.findActor("btn_gray").setVisible(1);
            return;
        } else {
            this.group.findActor("btn_yes").setTouchable(com.badlogic.gdx.scenes.scene2d.Touchable.enabled);
            this.group.findActor("btn_gray").setVisible(0);
            return;
        }
    }
}
