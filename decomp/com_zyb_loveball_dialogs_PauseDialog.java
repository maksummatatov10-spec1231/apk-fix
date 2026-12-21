package com.zyb.loveball.dialogs;
public class PauseDialog extends com.zyb.loveball.dialogs.BaseDialog {
    com.zyb.loveball.dialogs.PauseDialog$PauseDialogListener pauseDialogListener;

    public PauseDialog()
    {
        return;
    }

    protected void initButtons()
    {
        super.initButtons();
        this.group.findActor("btn_continue", com.badlogic.gdx.scenes.scene2d.Touchable.enabled).addListener(new com.zyb.loveball.dialogs.PauseDialog$1(this));
        this.group.findActor("btn_home", com.badlogic.gdx.scenes.scene2d.Touchable.enabled).addListener(new com.zyb.loveball.dialogs.PauseDialog$2(this));
        this.group.findActor("btn_menu", com.badlogic.gdx.scenes.scene2d.Touchable.enabled).addListener(new com.zyb.loveball.dialogs.PauseDialog$3(this));
        this.group.findActor("btn_sound", com.badlogic.gdx.scenes.scene2d.Touchable.enabled).addListener(new com.zyb.loveball.dialogs.PauseDialog$4(this));
        this.group.findActor("btn_music", com.badlogic.gdx.scenes.scene2d.Touchable.enabled).addListener(new com.zyb.loveball.dialogs.PauseDialog$5(this));
        return;
    }

    public void setPauseDialogListener(com.zyb.loveball.dialogs.PauseDialog$PauseDialogListener p1)
    {
        this.pauseDialogListener = p1;
        return;
    }

    public void update()
    {
        super.update();
        ((com.badlogic.gdx.scenes.scene2d.Group) this.group.findActor("btn_music")).findActor("btn_music").setVisible(com.zyb.loveball.assets.Configuration.settingData.isMusic());
        ((com.badlogic.gdx.scenes.scene2d.Group) this.group.findActor("btn_sound")).findActor("btn_sound").setVisible(com.zyb.loveball.assets.Configuration.settingData.isSound());
        return;
    }
}
