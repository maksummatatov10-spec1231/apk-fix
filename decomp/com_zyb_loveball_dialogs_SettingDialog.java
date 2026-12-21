package com.zyb.loveball.dialogs;
public class SettingDialog extends com.zyb.loveball.dialogs.BaseDialog {
    com.badlogic.gdx.scenes.scene2d.Actor btnMusic;
    com.badlogic.gdx.scenes.scene2d.Actor btnNotification;
    com.badlogic.gdx.scenes.scene2d.Actor btnSound;
    private boolean notificationOn;

    public SettingDialog()
    {
        return;
    }

    protected void initButtons()
    {
        super.initButtons();
        this.group.findActor("btn_language", com.badlogic.gdx.scenes.scene2d.Touchable.enabled).addListener(new com.zyb.loveball.dialogs.SettingDialog$1(this));
        this.group.findActor("btn_rate", com.badlogic.gdx.scenes.scene2d.Touchable.enabled).addListener(new com.zyb.loveball.dialogs.SettingDialog$2(this));
        this.group.findActor("btn_sound", com.badlogic.gdx.scenes.scene2d.Touchable.enabled).addListener(new com.zyb.loveball.dialogs.SettingDialog$3(this));
        this.group.findActor("btn_music", com.badlogic.gdx.scenes.scene2d.Touchable.enabled).addListener(new com.zyb.loveball.dialogs.SettingDialog$4(this));
        com.badlogic.gdx.scenes.scene2d.Actor v0_7 = this.group.findActor("btn_notification");
        v0_7.setOrigin(1);
        v0_7.setTouchable(com.badlogic.gdx.scenes.scene2d.Touchable.enabled);
        v0_7.addListener(new com.zyb.loveball.dialogs.SettingDialog$5(this));
        return;
    }

    public void load(com.badlogic.gdx.scenes.scene2d.Group p3)
    {
        super.load(p3);
        this.notificationOn = com.zyb.loveball.assets.Configuration.settingData.isNotification();
        boolean v0_1 = ((com.badlogic.gdx.scenes.scene2d.Group) p3.findActor("btn_sound")).findActor("btn_sound");
        this.btnSound = v0_1;
        v0_1.setVisible(com.zyb.loveball.assets.Configuration.settingData.isSound());
        boolean v0_3 = ((com.badlogic.gdx.scenes.scene2d.Group) p3.findActor("btn_music")).findActor("btn_music");
        this.btnMusic = v0_3;
        v0_3.setVisible(com.zyb.loveball.assets.Configuration.settingData.isMusic());
        com.badlogic.gdx.scenes.scene2d.Actor v3_3 = ((com.badlogic.gdx.scenes.scene2d.Group) p3.findActor("btn_notification")).findActor("btn_notification");
        this.btnNotification = v3_3;
        v3_3.setVisible(com.zyb.loveball.assets.Configuration.settingData.isNotification());
        return;
    }
}
