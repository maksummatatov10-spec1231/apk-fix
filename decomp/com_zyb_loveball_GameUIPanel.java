package com.zyb.loveball;
public class GameUIPanel extends com.zyb.loveball.UIPanel {
    private com.zyb.loveball.animations.CommonAnimation handAnimation;
    boolean handTip;
    com.badlogic.gdx.scenes.scene2d.Group hintBtn;
    com.badlogic.gdx.scenes.scene2d.Group hintCoin;
    com.badlogic.gdx.scenes.scene2d.Actor hintDisable;
    com.badlogic.gdx.scenes.scene2d.Group hintEnable;
    com.badlogic.gdx.scenes.scene2d.Actor hintFree;
    private com.zyb.loveball.GameUIPanel$HintState hintState;
    com.badlogic.gdx.scenes.scene2d.Group hintVideo;
    com.badlogic.gdx.scenes.scene2d.Actor hintVideoGray;
    private com.zyb.loveball.objects.ProgressBar progressBar;
    int star;
    private com.zyb.loveball.animations.CommonAnimation[] starAnimation;

    public GameUIPanel(com.badlogic.gdx.scenes.scene2d.Group p5, com.zyb.loveball.GameScreen p6)
    {
        super(p5, p6);
        super.star = 3;
        super.hintState = com.zyb.loveball.GameUIPanel$HintState.none;
        super.root = ((com.badlogic.gdx.scenes.scene2d.Group) p5.findActor("normal"));
        super.root.setVisible(1);
        super.progressBar = new com.zyb.loveball.objects.ProgressBar(super.root.findActor("progress_bar"), ((com.badlogic.gdx.scenes.scene2d.ui.Label) super.root.findActor("has_remain_percent")));
        int v5_4 = new com.zyb.loveball.animations.CommonAnimation[3];
        super.starAnimation = v5_4;
        int v5_5 = 0;
        while(true) {
            com.badlogic.gdx.scenes.scene2d.Actor v6_2 = super.starAnimation;
            if (v5_5 >= v6_2.length) {
                break;
            }
            v6_2[v5_5] = new com.zyb.loveball.animations.CommonAnimation("animations/star.skel", 1065353216);
            com.badlogic.gdx.scenes.scene2d.Actor v6_3 = super.root;
            com.badlogic.gdx.scenes.scene2d.Group v0_8 = new StringBuilder("star_small_empty");
            v0_8.append(v5_5);
            com.badlogic.gdx.scenes.scene2d.Actor v6_4 = v6_3.findActor(v0_8.toString());
            super.starAnimation[v5_5].setPosition((v6_4.getX() + 1092616192), (v6_4.getY() + 1092616192));
            super.root.addActorAfter(v6_4, super.starAnimation[v5_5]);
            v5_5++;
        }
        super.init();
        return;
    }

    static synthetic void access$000(com.zyb.loveball.GameUIPanel p0)
    {
        p0.hint();
        return;
    }

    private void checkHint()
    {
        this.updateHintBtn();
        if ((!com.zyb.loveball.GameInfo.levelData.isShowHint()) && ((!com.zyb.loveball.GameInfo.hint) && ((com.zyb.loveball.GameInfo.failureTimes != 0) && (this.hintState != com.zyb.loveball.GameUIPanel$HintState.none)))) {
            com.badlogic.gdx.scenes.scene2d.Group v1_4 = ((com.badlogic.gdx.scenes.scene2d.Group) this.root.findActor("btn_hint"));
            ((com.zyb.loveball.animations.CommonAnimation) this.root.findActor("hint_animation")).getState().setAnimation(0, "animation", 1);
            v1_4.addAction(com.badlogic.gdx.scenes.scene2d.actions.Actions.forever(com.badlogic.gdx.scenes.scene2d.actions.Actions.sequence(com.badlogic.gdx.scenes.scene2d.actions.Actions.scaleTo(1065772646, 1065772646, 1053609165), com.badlogic.gdx.scenes.scene2d.actions.Actions.scaleTo(1065353216, 1065353216, 1053609165))));
            return;
        } else {
            return;
        }
    }

    private int checkStarUnlock()
    {
        com.zyb.loveball.assets.Configuration.settingData.setStar(com.zyb.loveball.GameInfo.chapter, com.zyb.loveball.GameInfo.id, com.zyb.loveball.GameInfo.star, com.zyb.loveball.GameInfo.type);
        int v0_3 = com.zyb.loveball.assets.Configuration.settingData.getStarTotal();
        int v1_1 = com.zyb.loveball.assets.Assets.instance.getGoodsNum(1);
        int v3_0 = 1;
        while (v3_0 <= v1_1) {
            if (!com.zyb.loveball.assets.Configuration.settingData.isGoodUnlocked(v3_0, 1)) {
                int v4_3 = com.zyb.loveball.assets.Assets.instance.getGoodData(v3_0, 1);
                if ((v4_3.getCondition() == 1) && (v0_3 >= v4_3.getCoin())) {
                    return v3_0;
                }
            }
            v3_0++;
        }
        return -1;
    }

    private void hideButton()
    {
        this.root.findActor("btn_hint").setVisible(0);
        this.root.findActor("btn_pause").setVisible(0);
        return;
    }

    private void hideCourse()
    {
        com.badlogic.gdx.scenes.scene2d.Actor v0_1 = this.root.findActor("course_object");
        if (v0_1 != null) {
            v0_1.remove();
            return;
        } else {
            return;
        }
    }

    private void hint()
    {
        if (!com.zyb.loveball.GameInfo.hint) {
            if (this.hintState != com.zyb.loveball.GameUIPanel$HintState.free) {
                if (this.hintState != com.zyb.loveball.GameUIPanel$HintState.video) {
                    this.screen.showMessage("The video ad is not ready!");
                } else {
                    if (!com.zyb.loveball.assets.Configuration.settingData.isFirstWatchVideo()) {
                        this.screen.setPendingAction(com.zyb.loveball.screens.BaseScreen$PendingAction.HINT);
                        com.zyb.loveball.HelloZombieGame.launcherListener.playUnityAds();
                        com.zyb.loveball.utils.FlurryUtils.level_HintAD(com.zyb.loveball.GameInfo.chapter, com.zyb.loveball.GameInfo.id);
                    } else {
                        com.zyb.loveball.assets.Configuration.settingData.setFirstWatchVideo(0);
                        this.screen.showHintConfirmDialog();
                    }
                }
            } else {
                com.zyb.loveball.assets.Configuration.settingData.cost(com.zyb.loveball.GameInfo.levelData.getHintPrice());
                this.gamePanel.hint();
                com.zyb.loveball.utils.FlurryUtils.level_HintCoin(com.zyb.loveball.GameInfo.chapter, com.zyb.loveball.GameInfo.id);
            }
            this.updateHintBtn();
            this.showHand(0);
            this.hintAniReset();
            return;
        } else {
            return;
        }
    }

    private void hintAniReset()
    {
        com.badlogic.gdx.utils.Array v0_6 = ((com.zyb.loveball.animations.CommonAnimation) this.root.findActor("hint_animation"));
        v0_6.getState().clearTracks();
        v0_6.getSkeleton().setToSetupPose();
        v0_6.getState().setAnimation(0, "animation2", 1);
        this.root.findActor("btn_hint").getActions().clear();
        return;
    }

    private void init()
    {
        if (this.screen.getClass() != this.screen.getGame().getPreScreen()) {
            com.zyb.loveball.GameInfo.reset();
        }
        this.hintBtn = ((com.badlogic.gdx.scenes.scene2d.Group) this.root.findActor("btn_hint"));
        this.hintVideo = ((com.badlogic.gdx.scenes.scene2d.Group) this.root.findActor("video"));
        this.hintVideoGray = this.root.findActor("video_gray");
        this.hintCoin = ((com.badlogic.gdx.scenes.scene2d.Group) this.root.findActor("coin"));
        this.hintEnable = ((com.badlogic.gdx.scenes.scene2d.Group) this.root.findActor("hint_enable"));
        this.hintDisable = this.root.findActor("hint_disable");
        this.hintFree = this.root.findActor("free");
        int v0_22 = ((com.badlogic.gdx.scenes.scene2d.ui.Label) this.hintCoin.findActor("hint_value"));
        float v1_11 = new StringBuilder();
        v1_11.append(com.zyb.loveball.GameInfo.levelData.getHintPrice());
        v1_11.append("");
        v0_22.setText(v1_11.toString());
        int v0_25 = ((com.badlogic.gdx.scenes.scene2d.Group) this.root.findActor("bottom"));
        if (v0_25 != 0) {
            v0_25.setY((1145569280 - com.zyb.loveball.HelloZombieGame.getViewport().getWorldHeight()));
        }
        int v0_28 = ((com.badlogic.gdx.scenes.scene2d.Group) this.root.findActor("center"));
        if (v0_28 != 0) {
            v0_28.setY(((1145569280 - com.zyb.loveball.HelloZombieGame.getViewport().getWorldHeight()) / 1073741824));
        }
        this.initButtons();
        this.showSkip(0);
        return;
    }

    private void initHandTipAni()
    {
        this.handAnimation = new com.zyb.loveball.animations.CommonAnimation("animations/dianji.skel", 1056964608);
        this.root.addActor(this.handAnimation);
        com.zyb.loveball.animations.CommonAnimation v0_1 = this.root.findActor("btn_hint");
        this.handAnimation.setPosition(v0_1.getX(), v0_1.getY());
        this.handAnimation.setxOffset((v0_1.getWidth() / 1073741824));
        this.handAnimation.setyOffset((v0_1.getHeight() / 1073741824));
        this.handAnimation.setVisible(0);
        return;
    }

    private void initPlayMethodCourse()
    {
        com.badlogic.gdx.scenes.scene2d.Group v0_5 = this.gamePanel.getZombieScreenPosition();
        com.badlogic.gdx.scenes.scene2d.Group v1_1 = this.screen.parseScene("ui/objects/course_object.json");
        com.badlogic.gdx.scenes.scene2d.Group v0_1 = this.screen.screenToStageCoordinates(v0_5.x, v0_5.y);
        v1_1.setPosition((v0_1.x + 1101004800), (v0_1.y + 1112014848));
        v1_1.setTouchable(com.badlogic.gdx.scenes.scene2d.Touchable.disabled);
        v1_1.setName("course_object");
        ((com.badlogic.gdx.scenes.scene2d.Group) this.root.findActor("bottom")).addActor(v1_1);
        return;
    }

    private declared_synchronized void updateHintBtn()
    {
        if (this.gamePanel.getState() != com.zyb.loveball.GamePanel$GameState.end) {
            if (!com.zyb.loveball.GameInfo.hint) {
                this.hintDisable.setVisible(0);
                this.hintEnable.setVisible(1);
                this.hintBtn.setTouchable(com.badlogic.gdx.scenes.scene2d.Touchable.enabled);
            } else {
                this.hintDisable.setVisible(1);
                this.hintEnable.setVisible(0);
                this.hintBtn.setTouchable(com.badlogic.gdx.scenes.scene2d.Touchable.disabled);
            }
            this.hintEnable.findActor("hint_animation").setVisible(1);
            if (com.zyb.loveball.GameInfo.levelData.getHintPrice() != 0) {
                this.hintVideo.setVisible(1);
                this.hintCoin.setVisible(0);
                this.hintFree.setVisible(0);
                com.zyb.loveball.assets.Configuration.videoAdReady = com.zyb.loveball.HelloZombieGame.launcherListener.isVideoAdReady();
                if (!com.zyb.loveball.assets.Configuration.videoAdReady) {
                    this.hintVideoGray.setVisible(1);
                    this.hintVideo.setTouchable(com.badlogic.gdx.scenes.scene2d.Touchable.childrenOnly);
                    this.hintState = com.zyb.loveball.GameUIPanel$HintState.none;
                    this.hintEnable.findActor("hint_animation").setVisible(0);
                } else {
                    this.hintVideoGray.setVisible(0);
                    this.hintVideo.setTouchable(com.badlogic.gdx.scenes.scene2d.Touchable.enabled);
                    this.hintState = com.zyb.loveball.GameUIPanel$HintState.video;
                }
            } else {
                this.hintVideo.setVisible(0);
                this.hintCoin.setVisible(0);
                this.hintFree.setVisible(1);
                this.hintState = com.zyb.loveball.GameUIPanel$HintState.free;
            }
            return;
        } else {
            return;
        }
    }

    public void end()
    {
        this.showHand(0);
        this.hintAniReset();
        return;
    }

    public void failure(boolean p2)
    {
        super.failure(p2);
        com.zyb.loveball.assets.Configuration.retry_times_full_screen = (com.zyb.loveball.assets.Configuration.retry_times_full_screen + 1);
        if (!com.zyb.loveball.screens.BaseScreen.showFullScreenAd(0, new com.zyb.loveball.GameUIPanel$5(this))) {
            this.screen.end(com.zyb.loveball.GameScreen);
        }
        com.zyb.loveball.GameInfo.failureTimes = (com.zyb.loveball.GameInfo.failureTimes + 1);
        com.zyb.loveball.utils.FlurryUtils.level_Fail(com.zyb.loveball.GameInfo.chapter, com.zyb.loveball.GameInfo.id);
        if (com.zyb.loveball.assets.Configuration.settingData.isFirstPlay()) {
            com.zyb.loveball.utils.FlurryUtils.level_FirstRestart(com.zyb.loveball.GameInfo.chapter, com.zyb.loveball.GameInfo.id);
        }
        return;
    }

    protected void initButtons()
    {
        super.initButtons();
        this.hintBtn.addListener(new com.zyb.loveball.GameUIPanel$1(this));
        this.root.findActor("btn_skip", com.badlogic.gdx.scenes.scene2d.Touchable.enabled).addListener(new com.zyb.loveball.GameUIPanel$2(this));
        com.zyb.loveball.animations.CommonAnimation v0_3 = ((com.badlogic.gdx.scenes.scene2d.ui.Label) this.root.findActor("level_label"));
        if (com.zyb.loveball.GameInfo.type != 0) {
            v0_3.setText("");
        } else {
            com.badlogic.gdx.scenes.scene2d.Group v1_7 = new StringBuilder("Level ");
            v1_7.append(com.zyb.loveball.GameInfo.chapter);
            v1_7.append("-");
            v1_7.append(com.zyb.loveball.GameInfo.id);
            v0_3.setText(v1_7.toString());
        }
        v0_3.setY((v0_3.getY() + 1101004800));
        this.root.findActor("btn_skip").setY((this.root.findActor("btn_skip").getY() + 1101004800));
        if (com.zyb.loveball.GameInfo.levelData.isBanner()) {
            v0_3.setY((v0_3.getY() + 1114636288));
            this.root.findActor("btn_skip").setY((this.root.findActor("btn_skip").getY() + 1116471296));
        }
        com.zyb.loveball.animations.CommonAnimation v0_8 = new com.zyb.loveball.animations.CommonAnimation("animations/tishi.skel", 1056964608);
        v0_8.setPosition(((this.hintEnable.getWidth() / 1073741824) - 1077936128), ((this.hintEnable.getHeight() / 1073741824) + 1050253722));
        v0_8.setName("hint_animation");
        this.hintEnable.addActor(v0_8);
        this.hintAniReset();
        return;
    }

    public void screenShot()
    {
        this.root.addAction(com.badlogic.gdx.scenes.scene2d.actions.Actions.sequence(com.badlogic.gdx.scenes.scene2d.actions.Actions.delay(1028443341), com.badlogic.gdx.scenes.scene2d.actions.Actions.run(new com.zyb.loveball.GameUIPanel$3(this))));
        return;
    }

    public void setGamePanel(com.zyb.loveball.GamePanel p3)
    {
        super.setGamePanel(p3);
        if (((com.zyb.loveball.GameInfo.chapter > 1) || (com.zyb.loveball.GameInfo.id >= 3)) && ((!com.zyb.loveball.assets.Configuration.settingData.isInkProgressCourse()) || ((!com.zyb.loveball.assets.Configuration.settingData.isHintCourse()) || ((!com.zyb.loveball.assets.Configuration.settingData.isRetryCourse()) || (!com.zyb.loveball.assets.Configuration.settingData.isNetCourse()))))) {
            System.out.println("new course");
            this.noviceCourse = new com.zyb.loveball.objects.NoviceCourse(this.screen, this.root);
            this.noviceCourse.setPosition(0, ((float) (com.zyb.loveball.assets.Configuration.height - 100)));
            if (com.zyb.loveball.assets.Configuration.poor) {
                ((com.badlogic.gdx.scenes.scene2d.Group) this.root.findActor("bottom")).addActor(this.noviceCourse);
            } else {
                ((com.badlogic.gdx.scenes.scene2d.Group) this.root.findActor("bottom")).addActorBefore(this.magnifierUtil, this.noviceCourse);
            }
        }
        if (com.zyb.loveball.GameInfo.course) {
            this.initPlayMethodCourse();
            this.hideButton();
        }
        this.checkHint();
        return;
    }

    public void showHand(boolean p5)
    {
        if (p5 != this.handTip) {
            if (p5 == null) {
                com.esotericsoftware.spine.AnimationState v5_10 = this.handAnimation;
                if (v5_10 != null) {
                    v5_10.getState().setAnimation(0, "3", 0);
                }
                this.handTip = 0;
                return;
            } else {
                if ((!com.zyb.loveball.GameInfo.levelData.isShowHint()) && (this.hintState != com.zyb.loveball.GameUIPanel$HintState.none)) {
                    if (this.handAnimation == null) {
                        this.initHandTipAni();
                    }
                    this.handAnimation.setVisible(1);
                    this.handAnimation.getState().setAnimation(0, "1", 0);
                    this.handAnimation.getState().addAnimation(0, "2", 1, 1056964608);
                    this.handTip = 1;
                    return;
                }
            }
        }
        return;
    }

    public void showSkip(boolean p3)
    {
        this.root.findActor("btn_skip").setVisible(p3);
        return;
    }

    public void success()
    {
        if (!com.zyb.loveball.assets.Configuration.effectiveBoot) {
            com.zyb.loveball.assets.Configuration.effectiveBoot = 1;
            com.zyb.loveball.assets.Configuration.settingData.addEffectiveBootTimesPerDay();
        }
        if ((com.zyb.loveball.GameInfo.levelData.isRateLevel()) && ((!this.gamePanel.hint.isUseHint()) && ((com.zyb.loveball.GameInfo.star == 3) && (com.zyb.loveball.GameInfo.levelFileName <= 1000)))) {
            com.zyb.loveball.assets.Configuration.settingData.setHardLevel3StarNoHint(com.zyb.loveball.GameInfo.levelFileName);
        }
        com.zyb.loveball.assets.SettingData v0_8 = this.checkStarUnlock();
        if (v0_8 != -1) {
            int v1_6 = ((com.zyb.loveball.dialogs.UnlockBallDialog) this.screen.showDialog("ui/dialogs/star_unlock_time_limited_skin.json", com.zyb.loveball.dialogs.UnlockBallDialog));
            v1_6.setData(v0_8);
            v1_6.setUnlockBallDialogListener(new com.zyb.loveball.GameUIPanel$4(this));
            return;
        } else {
            this.screen.success();
            return;
        }
    }

    public void update()
    {
        if (this.gamePanel != null) {
            com.esotericsoftware.spine.AnimationState v0_1 = this.gamePanel.inkLeftPercent();
            this.progressBar.update(v0_1);
            if (v0_1 < 0) {
                v0_1 = 0;
            }
            com.esotericsoftware.spine.AnimationState v0_2 = ((double) v0_1);
            if (v0_2 < 4604480259023595110) {
                com.esotericsoftware.spine.AnimationState v2_2 = this.star;
                if (v2_2 == 3) {
                    this.star = (v2_2 - 1);
                    this.starAnimation[2].getState().setAnimation(0, "animation", 0);
                }
            }
            if (v0_2 < 4600877379321698714) {
                com.esotericsoftware.spine.AnimationState v0_5 = this.star;
                if (v0_5 == 2) {
                    this.star = (v0_5 - 1);
                    this.starAnimation[1].getState().setAnimation(0, "animation", 0);
                }
            }
            com.zyb.loveball.GameInfo.star = this.star;
            this.updateHintBtn();
            return;
        } else {
            return;
        }
    }

    public void updateWorldPosition(com.badlogic.gdx.math.Vector2 p2)
    {
        super.updateWorldPosition(p2);
        if ((this.noviceCourse != null) && (this.noviceCourse.courseState == com.zyb.loveball.objects.NoviceCourse$CourseState.ink_progress_course)) {
            this.noviceCourse.setNone();
        }
        if (com.zyb.loveball.GameInfo.course) {
            this.hideCourse();
        }
        return;
    }
}
