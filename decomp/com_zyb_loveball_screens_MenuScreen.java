package com.zyb.loveball.screens;
public class MenuScreen extends com.zyb.loveball.screens.BaseScreen {

    public MenuScreen(com.zyb.loveball.HelloZombieGame p1)
    {
        super(p1);
        super.TAG = "menu";
        return;
    }

    protected boolean back()
    {
        if ((super.back()) && (this.getPendingAction() == com.zyb.loveball.screens.BaseScreen$PendingAction.NONE)) {
            com.zyb.loveball.utils.Log.log("MenuScreen", "exit");
            com.badlogic.gdx.Gdx.app.exit();
        }
        return 0;
    }

    public void dispose()
    {
        super.dispose();
        return;
    }

    public void initAnimation()
    {
        com.badlogic.gdx.scenes.scene2d.actions.RepeatAction v1_7;
        super.initAnimation();
        this.findActor("label_play").setTouchable(com.badlogic.gdx.scenes.scene2d.Touchable.disabled);
        com.badlogic.gdx.scenes.scene2d.actions.RepeatAction v1_11 = com.zyb.loveball.assets.Configuration.settingData.getBallId();
        if (v1_11 != 1) {
            String v6_1 = new StringBuilder("animations/boom");
            v6_1.append(v1_11);
            v6_1.append(".skel");
            v1_7 = new com.zyb.loveball.animations.CommonAnimation(v6_1.toString(), 1056964608);
        } else {
            v1_7 = new com.zyb.loveball.animations.CommonAnimation("animations/boom.skel", 1056964608);
        }
        this.groups[this.BOTTOM].addActor(v1_7);
        v1_7.getState().setTimeScale(1058642330);
        String v6_5 = this.findActor("title").getY(1);
        v1_7.setPosition(1134067712, (1124073472 + v6_5));
        if (!com.zyb.loveball.assets.Configuration.settingData.isLevelUnLocked(1, 2, 0)) {
            v1_7.setPosition(1134067712, (v6_5 + 1111490560));
        } else {
            v1_7.addAction(com.badlogic.gdx.scenes.scene2d.actions.Actions.moveBy(0, -1029701632, 1069547520, com.badlogic.gdx.math.Interpolation.bounceOut));
            this.findActor("title").setScale(1036831949);
            this.findActor("title").addAction(com.badlogic.gdx.scenes.scene2d.actions.Actions.scaleTo(1065353216, 1065353216, 1060320051, com.badlogic.gdx.math.Interpolation.elasticOut));
        }
        v1_7.getState().setAnimation(0, "idle", 1);
        if (!com.zyb.loveball.assets.Configuration.poor) {
            String v6_14 = new StringBuilder("animations/zombie");
            v6_14.append(com.zyb.loveball.assets.Configuration.settingData.getZombieId());
            v6_14.append(".skel");
            com.zyb.loveball.animations.CommonAnimation v5_12 = new com.zyb.loveball.animations.CommonAnimation(v6_14.toString(), 1056964608);
            this.groups[this.CENTER].addActor(v5_12);
            v5_12.setPosition(1131413504, 1139310592);
            v5_12.getState().setAnimation(0, "move", 1);
            v5_12.addListener(new com.zyb.loveball.screens.MenuScreen$6(this, v1_7));
            this.findActor("btn_start").addAction(com.badlogic.gdx.scenes.scene2d.actions.Actions.forever(com.badlogic.gdx.scenes.scene2d.actions.Actions.rotateBy(1135869952, 1100480512)));
            this.findActor("label_play").addAction(com.badlogic.gdx.scenes.scene2d.actions.Actions.forever(com.badlogic.gdx.scenes.scene2d.actions.Actions.sequence(com.badlogic.gdx.scenes.scene2d.actions.Actions.scaleTo(1066192077, 1066192077, 1056964608), com.badlogic.gdx.scenes.scene2d.actions.Actions.scaleTo(1064514355, 1064514355, 1056964608))));
            return;
        } else {
            return;
        }
    }

    protected void initButtons()
    {
        super.initButtons();
        this.findActor("btn_start", com.badlogic.gdx.scenes.scene2d.Touchable.enabled).addListener(new com.zyb.loveball.screens.MenuScreen$1(this));
        this.findActor("btn_start_two", com.badlogic.gdx.scenes.scene2d.Touchable.enabled).addListener(new com.zyb.loveball.screens.MenuScreen$2(this));
        this.findActor("btn_level", com.badlogic.gdx.scenes.scene2d.Touchable.enabled).addListener(new com.zyb.loveball.screens.MenuScreen$3(this));
        this.findActor("btn_setting", com.badlogic.gdx.scenes.scene2d.Touchable.enabled).addListener(new com.zyb.loveball.screens.MenuScreen$4(this));
        this.findActor("btn_skin_game", com.badlogic.gdx.scenes.scene2d.Touchable.enabled).addListener(new com.zyb.loveball.screens.MenuScreen$5(this));
        return;
    }

    public void layout()
    {
        super.layout();
        com.badlogic.gdx.scenes.scene2d.Actor v0_1 = this.findActor("title");
        v0_1.setY(((v0_1.getY(1) * ((float) com.zyb.loveball.assets.Configuration.height)) / 1145569280), 1);
        return;
    }

    public void render(float p1)
    {
        super.render(p1);
        return;
    }

    public void show()
    {
        super.show();
        if (!com.zyb.loveball.assets.Configuration.settingData.isChapterUnLocked(3)) {
            this.findActor("btn_start_two").setVisible(0);
        } else {
            this.findActor("btn_start_two").setVisible(1);
        }
        if (!com.zyb.loveball.assets.Configuration.settingData.isLevelUnLocked(1, 2, 0)) {
            this.findActor("money").setVisible(0);
            this.findActor("center_hide_group").setVisible(0);
        }
        return;
    }

    protected void start()
    {
        super.start();
        this.initButtons();
        if (com.badlogic.gdx.Gdx.app.getType() != com.badlogic.gdx.Application$ApplicationType.iOS) {
            com.zyb.loveball.audio.AudioProcess.playMusicLoop("bgm");
        }
        return;
    }
}
