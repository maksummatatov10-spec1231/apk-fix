package com.zyb.loveball;
public class GameScreen extends com.zyb.loveball.screens.BaseScreen {
    public static boolean canShowFullAds = False;
    public static com.zyb.loveball.GameScreen$GameType gameType;
    private com.zyb.loveball.CircleLayer circleLayer;
    private int errorNum;
    com.zyb.loveball.GamePanel gamePanel;
    com.zyb.loveball.dialogs.SuccessBonusBaseDialog successBonusBaseDialog;
    com.zyb.loveball.dialogs.SuccessDialog successDialog;
    com.zyb.loveball.UIPanel uiPanel;

    static GameScreen()
    {
        com.zyb.loveball.GameScreen.gameType = com.zyb.loveball.GameScreen$GameType.NORMAL;
        return;
    }

    public GameScreen(com.zyb.loveball.HelloZombieGame p2)
    {
        super(p2);
        super.errorNum = 0;
        super.TAG = "game";
        super.inTime = 1056964608;
        com.zyb.loveball.GameScreen.canShowFullAds = 0;
        return;
    }

    static synthetic void access$000(com.zyb.loveball.GameScreen p0)
    {
        p0.pauseGame();
        return;
    }

    static synthetic int access$102(com.zyb.loveball.GameScreen p0, int p1)
    {
        p0.pendingValue = p1;
        return p1;
    }

    static synthetic com.zyb.loveball.animations.CommonAnimation access$200(com.zyb.loveball.GameScreen p0, int p1, boolean p2)
    {
        return p0.coinGot(p1, p2);
    }

    static synthetic void access$300(com.zyb.loveball.GameScreen p0, int p1, boolean p2)
    {
        p0.limitGoods(p1, p2);
        return;
    }

    static synthetic com.zyb.loveball.animations.CommonAnimation access$400(com.zyb.loveball.GameScreen p0, int p1, boolean p2)
    {
        return p0.coinGot(p1, p2);
    }

    static synthetic void access$500(com.zyb.loveball.GameScreen p0, int p1, boolean p2)
    {
        p0.limitGoods(p1, p2);
        return;
    }

    static synthetic com.zyb.loveball.animations.CommonAnimation access$600(com.zyb.loveball.GameScreen p0, int p1, boolean p2)
    {
        return p0.coinGot(p1, p2);
    }

    static synthetic void access$700(com.zyb.loveball.GameScreen p0, int p1, boolean p2)
    {
        p0.limitGoods(p1, p2);
        return;
    }

    private void pauseGame()
    {
        if ((this.state != com.zyb.loveball.screens.BaseScreen$ScreenState.end) && ((this.state != com.zyb.loveball.screens.BaseScreen$ScreenState.show) && ((this.getPendingAction() == com.zyb.loveball.screens.BaseScreen$PendingAction.NONE) && (this.gamePanel.pause())))) {
            this.showPauseDialog();
        }
        return;
    }

    private void showPauseDialog()
    {
        ((com.zyb.loveball.dialogs.PauseDialog) this.showDialog("ui/dialogs/pause.json", com.zyb.loveball.dialogs.PauseDialog)).setPauseDialogListener(new com.zyb.loveball.GameScreen$7(this));
        return;
    }

    protected boolean back()
    {
        com.zyb.loveball.utils.Log.log("GameScreen", "back()");
        if (this.dialogs.size() <= 0) {
            com.zyb.loveball.utils.Log.log("GameScreen", "back()--->pause");
            this.pause();
        } else {
            int v0_3 = ((com.zyb.loveball.dialogs.BaseDialog) this.dialogs.peek());
            if (v0_3 != 0) {
                if ((!(v0_3 instanceof com.zyb.loveball.dialogs.FailureDialog)) && ((!(v0_3 instanceof com.zyb.loveball.dialogs.SuccessDialog)) && (!(v0_3 instanceof com.zyb.loveball.dialogs.SuccessBonusBaseDialog)))) {
                    v0_3.close();
                }
                return 0;
            }
        }
        return 1;
    }

    public void dispose()
    {
        super.dispose();
        this.gamePanel.dispose();
        this.gamePanel = 0;
        this.uiPanel = 0;
        return;
    }

    public void end(Class p3)
    {
        super.end(p3);
        this.outTime = 1061997773;
        this.layer.remove();
        this.stage.addActor(this.circleLayer);
        this.circleLayer.setOutTime((this.outTime - 1045220557));
        this.circleLayer.close(new com.zyb.loveball.GameScreen$14(this));
        return;
    }

    public void handlePendingAction(boolean p4)
    {
        com.zyb.loveball.utils.Log.log("GameScreen", "handlePendingAction()");
        super.handlePendingAction(p4);
        int v4_13 = com.zyb.loveball.GameScreen$15.$SwitchMap$com$zyb$loveball$screens$BaseScreen$PendingAction[this.getPendingAction().ordinal()];
        if (v4_13 == 1) {
            this.gamePanel.hint();
            com.zyb.loveball.utils.FlurryUtils.Ads_Reward("Hint");
            this.setPendingAction(com.zyb.loveball.screens.BaseScreen$PendingAction.NONE);
            return;
        } else {
            if (v4_13 == 2) {
                this.end(com.zyb.loveball.GameScreen);
                this.setPendingAction(com.zyb.loveball.screens.BaseScreen$PendingAction.NONE);
                return;
            } else {
                if (v4_13 == 3) {
                    this.gamePanel.paintPanel.clearLines();
                    this.setPendingAction(com.zyb.loveball.screens.BaseScreen$PendingAction.NONE);
                    return;
                } else {
                    if (v4_13 == 4) {
                        if (this.pendingValue != 2) {
                            if (this.pendingValue != 3) {
                                if (this.pendingValue != 4) {
                                    this.showBonusTurntableDialog();
                                    return;
                                } else {
                                    this.showBonusBoxDialog();
                                    return;
                                }
                            } else {
                                this.showBonusCardDialog();
                                return;
                            }
                        } else {
                            this.showBonusTurntableDialog();
                            return;
                        }
                    } else {
                        if (v4_13 == 5) {
                            this.secondBonus();
                            return;
                        } else {
                            return;
                        }
                    }
                }
            }
        }
    }

    protected void initButtons()
    {
        super.initButtons();
        this.uiPanel.getRoot().findActor("btn_retry", com.badlogic.gdx.scenes.scene2d.Touchable.enabled).addListener(new com.zyb.loveball.GameScreen$1(this));
        this.uiPanel.getRoot().findActor("btn_pause", com.badlogic.gdx.scenes.scene2d.Touchable.enabled).addListener(new com.zyb.loveball.GameScreen$2(this));
        if (!com.zyb.loveball.assets.Configuration.debug) {
            this.findActor("debug").setVisible(0);
            return;
        } else {
            this.findActor("debug").setVisible(1);
            this.findActor("btn_pre", com.badlogic.gdx.scenes.scene2d.Touchable.enabled).addListener(new com.zyb.loveball.GameScreen$3(this));
            this.findActor("btn_next", com.badlogic.gdx.scenes.scene2d.Touchable.enabled).addListener(new com.zyb.loveball.GameScreen$4(this));
            this.findActor("test_hint", com.badlogic.gdx.scenes.scene2d.Touchable.enabled).addListener(new com.zyb.loveball.GameScreen$5(this));
            return;
        }
    }

    public void nextLevel()
    {
        if (com.zyb.loveball.GameInfo.type != 0) {
            if (com.zyb.loveball.GameInfo.type == 1) {
                if ((com.zyb.loveball.GameInfo.chapter == (com.zyb.loveball.constants.Constant.HAPPY_GLASS_CHAPTER_NUN + 1000)) && (com.zyb.loveball.GameInfo.id == 10)) {
                    this.end(com.zyb.loveball.screens.MenuScreen);
                    return;
                } else {
                    com.zyb.loveball.GameInfo.nextLevel(com.zyb.loveball.GameInfo.type);
                    this.end(com.zyb.loveball.GameScreen);
                }
            }
            return;
        } else {
            if ((com.zyb.loveball.GameInfo.chapter == com.zyb.loveball.constants.Constant.CHAPTER_NUN) && (com.zyb.loveball.GameInfo.id == 10)) {
                this.end(com.zyb.loveball.screens.ChapterScreen);
                return;
            } else {
                com.zyb.loveball.GameInfo.nextLevel(com.zyb.loveball.GameInfo.type);
                this.end(com.zyb.loveball.GameScreen);
                return;
            }
        }
    }

    protected void nextTouched()
    {
        this.nextLevel();
        return;
    }

    protected void out()
    {
        super.out();
        return;
    }

    public void pause()
    {
        com.zyb.loveball.utils.Log.log("GameScreen", "pause()");
        this.pauseGame();
        return;
    }

    protected void removeDialog()
    {
        super.removeDialog();
        if (this.dialogs.empty()) {
            this.gamePanel.resume();
        }
        return;
    }

    public void resume()
    {
        com.zyb.loveball.utils.Log.log("GameScreen", "resume()");
        super.resume();
        if (this.dialogs.size() == 0) {
            this.gamePanel.resume();
        }
        return;
    }

    public com.badlogic.gdx.math.Vector2 screenToStageCoordinates(float p4, float p5)
    {
        return this.stage.screenToStageCoordinates(new com.badlogic.gdx.math.Vector2(p4, (((float) com.badlogic.gdx.Gdx.graphics.getBackBufferHeight()) - p5)));
    }

    protected void secondBonus()
    {
        this.setPendingAction(com.zyb.loveball.screens.BaseScreen$PendingAction.NONE);
        com.zyb.loveball.dialogs.SuccessBonusBoxDialog v0_6 = this.successBonusBaseDialog;
        if ((v0_6 == null) || (!(v0_6 instanceof com.zyb.loveball.dialogs.SuccessBonusTurntableDialog))) {
            if ((v0_6 == null) || (!(v0_6 instanceof com.zyb.loveball.dialogs.SuccessBonusCardDialog))) {
                if ((v0_6 != null) && ((v0_6 instanceof com.zyb.loveball.dialogs.SuccessBonusBoxDialog))) {
                    com.zyb.loveball.utils.FlurryUtils.Ads_Reward("Box");
                    ((com.zyb.loveball.dialogs.SuccessBonusBoxDialog) this.successBonusBaseDialog).flopAll();
                }
                return;
            } else {
                com.zyb.loveball.utils.FlurryUtils.Ads_Reward("Card");
                ((com.zyb.loveball.dialogs.SuccessBonusCardDialog) this.successBonusBaseDialog).flopAll();
                return;
            }
        } else {
            com.zyb.loveball.utils.FlurryUtils.Ads_Reward("Wheel");
            this.successBonusBaseDialog.begin();
            return;
        }
    }

    public void show()
    {
        super.show();
        com.zyb.loveball.GameInfo.start();
        if (!com.zyb.loveball.GameInfo.challenge) {
            this.uiPanel = new com.zyb.loveball.GameUIPanel(this.scene, this);
        } else {
            this.uiPanel = new com.zyb.loveball.ChallengeUIPanel(this.scene, this);
        }
        this.gamePanel = new com.zyb.loveball.GamePanel((this.stage.getCamera().viewportWidth * 1011666125), (this.stage.getCamera().viewportHeight * 1011666125), this.uiPanel);
        this.stage.addActor(this.gamePanel);
        this.stage.addActor(this.scene);
        this.uiPanel.setGamePanel(this.gamePanel);
        this.scene.setTouchable(com.badlogic.gdx.scenes.scene2d.Touchable.childrenOnly);
        this.initButtons();
        this.layer.remove();
        com.zyb.loveball.utils.Matrix4s.ui.set(this.stage.getCamera().combined);
        this.circleLayer = new com.zyb.loveball.CircleLayer((this.inTime * 1073741824));
        com.badlogic.gdx.scenes.scene2d.Stage v0_14 = this.gamePanel.getZombieScreenPosition();
        com.badlogic.gdx.scenes.scene2d.Stage v0_17 = this.screenToStageCoordinates(v0_14.x, v0_14.y);
        this.circleLayer.open((v0_17.x - 1092616192), (v0_17.y + 1112014848));
        this.stage.addActor(this.circleLayer);
        return;
    }

    protected void showBonusBoxDialog()
    {
        this.setPendingAction(com.zyb.loveball.screens.BaseScreen$PendingAction.NONE);
        com.zyb.loveball.utils.FlurryUtils.Ads_Reward("Box");
        com.zyb.loveball.dialogs.SuccessBonusBoxDialog v0_4 = ((com.zyb.loveball.dialogs.SuccessBonusBoxDialog) this.showDialog("ui/dialogs/box_bonus.json", com.zyb.loveball.dialogs.SuccessBonusBoxDialog));
        this.successBonusBaseDialog = v0_4;
        com.zyb.loveball.GameScreen$13 v1_0 = this.successDialog;
        if (v1_0 != null) {
            v1_0.setVisible(0);
        }
        v0_4.setSuccessBonusBaseDialogListener(new com.zyb.loveball.GameScreen$13(this));
        return;
    }

    protected void showBonusCardDialog()
    {
        this.setPendingAction(com.zyb.loveball.screens.BaseScreen$PendingAction.NONE);
        com.zyb.loveball.utils.FlurryUtils.Ads_Reward("Card");
        com.zyb.loveball.dialogs.SuccessBonusCardDialog v0_4 = ((com.zyb.loveball.dialogs.SuccessBonusCardDialog) this.showDialog("ui/dialogs/card_bonus.json", com.zyb.loveball.dialogs.SuccessBonusCardDialog));
        this.successBonusBaseDialog = v0_4;
        com.zyb.loveball.GameScreen$12 v1_0 = this.successDialog;
        if (v1_0 != null) {
            v1_0.setVisible(0);
        }
        v0_4.setSuccessBonusBaseDialogListener(new com.zyb.loveball.GameScreen$12(this));
        return;
    }

    protected void showBonusTurntableDialog()
    {
        this.setPendingAction(com.zyb.loveball.screens.BaseScreen$PendingAction.NONE);
        com.zyb.loveball.utils.FlurryUtils.Ads_Reward("Wheel");
        com.zyb.loveball.dialogs.SuccessBonusTurntableDialog v0_4 = ((com.zyb.loveball.dialogs.SuccessBonusTurntableDialog) this.showDialog("ui/dialogs/turntable.json", com.zyb.loveball.dialogs.SuccessBonusTurntableDialog));
        this.successBonusBaseDialog = v0_4;
        com.zyb.loveball.GameScreen$11 v1_0 = this.successDialog;
        if (v1_0 != null) {
            v1_0.setVisible(0);
        }
        v0_4.setSuccessBonusBaseDialogListener(new com.zyb.loveball.GameScreen$11(this));
        return;
    }

    public com.zyb.loveball.dialogs.BaseDialog showDialog(String p2, Class p3)
    {
        this.gamePanel.pause();
        return super.showDialog(p2, p3);
    }

    public void showFailureDialog()
    {
        ((com.zyb.loveball.dialogs.FailureDialog) ((com.zyb.loveball.GameScreen) this.game.getScreen()).showDialog("ui/dialogs/revive.json", com.zyb.loveball.dialogs.FailureDialog)).setReviveDialogListener(new com.zyb.loveball.GameScreen$10(this));
        return;
    }

    public void showHintConfirmDialog()
    {
        ((com.zyb.loveball.dialogs.HintConfirmDialog) this.showDialog("ui/dialogs/hint_confirm.json", com.zyb.loveball.dialogs.HintConfirmDialog)).setHintConfirmDialogListener(new com.zyb.loveball.GameScreen$8(this));
        return;
    }

    public void showRateDialog()
    {
        ((com.zyb.loveball.GameScreen) this.game.getScreen()).showDialog("ui/dialogs/rate.json", com.zyb.loveball.dialogs.RateDialog);
        return;
    }

    public void showSuccessDialog()
    {
        com.zyb.loveball.dialogs.SuccessDialog v0_4 = ((com.zyb.loveball.dialogs.SuccessDialog) ((com.zyb.loveball.GameScreen) this.game.getScreen()).showDialog("ui/dialogs/success.json", com.zyb.loveball.dialogs.SuccessDialog));
        this.successDialog = v0_4;
        v0_4.setSuccessDialogListener(new com.zyb.loveball.GameScreen$9(this));
        return;
    }

    protected void start()
    {
        super.start();
        return;
    }

    public void success()
    {
        try {
            this.showSuccessDialog();
        } catch (int v0_1) {
            v0_1.printStackTrace();
            int v0_3 = (this.errorNum + 1);
            this.errorNum = v0_3;
            if (v0_3 >= 2) {
                this.end(com.zyb.loveball.screens.MenuScreen);
            } else {
                com.badlogic.gdx.Gdx.app.postRunnable(new com.zyb.loveball.GameScreen$6(this));
            }
            return;
        }
        if (com.zyb.loveball.assets.Configuration.isShowRate()) {
            this.showRateDialog();
        }
        com.zyb.loveball.utils.FlurryUtils.level_Win(com.zyb.loveball.GameInfo.chapter, com.zyb.loveball.GameInfo.id);
        if (com.zyb.loveball.GameInfo.star == 3) {
            com.zyb.loveball.utils.FlurryUtils.level_3Stars(com.zyb.loveball.GameInfo.chapter, com.zyb.loveball.GameInfo.id);
        }
        com.zyb.loveball.GameInfo.reset();
        return;
    }

    public void update()
    {
        super.update();
        com.zyb.loveball.UIPanel v0 = this.uiPanel;
        if (v0 != null) {
            v0.update();
        }
        return;
    }
}
