package com.zyb.loveball.screens;
public class BaseScreen extends com.zyb.loveball.utils.CocosUtil implements com.badlogic.gdx.Screen {
    protected String TAG;
    private com.badlogic.gdx.scenes.scene2d.Group bannerVideo;
    private int bannerVideoId;
    int checkBannerTime;
    protected com.badlogic.gdx.scenes.scene2d.ui.Label coinLabel;
    protected java.util.Stack dialogs;
    protected com.badlogic.gdx.scenes.scene2d.Group dialogsGroup;
    protected com.zyb.loveball.HelloZombieGame game;
    protected float inTime;
    protected com.badlogic.gdx.scenes.scene2d.Actor layer;
    int logTime;
    protected float outTime;
    private com.zyb.loveball.screens.BaseScreen$PendingAction pendingAction;
    protected Class pendingScreen;
    protected int pendingValue;
    protected boolean screenPaused;
    public boolean showBanner;
    protected com.badlogic.gdx.scenes.scene2d.Stage stage;
    protected com.badlogic.gdx.scenes.scene2d.ui.Label starLabel;
    protected com.zyb.loveball.screens.BaseScreen$ScreenState state;
    protected float stateTime;

    public BaseScreen(com.zyb.loveball.HelloZombieGame p3)
    {
        this.dialogs = new java.util.Stack();
        this.TAG = "";
        this.pendingAction = com.zyb.loveball.screens.BaseScreen$PendingAction.NONE;
        this.pendingValue = 0;
        this.outTime = 1050253722;
        this.inTime = 1050253722;
        this.showBanner = 1;
        this.logTime = 0;
        this.game = p3;
        this.stage = new com.badlogic.gdx.scenes.scene2d.Stage(com.zyb.loveball.HelloZombieGame.getViewport(), com.zyb.loveball.HelloZombieGame.getBatch());
        return;
    }

    private void checkLimitBall()
    {
        com.zyb.loveball.assets.SettingData v0_5 = com.zyb.loveball.assets.Configuration.settingData.getBallId();
        if ((!com.zyb.loveball.assets.Configuration.settingData.isGoodUnlocked(v0_5, 1)) && ((com.zyb.loveball.assets.Configuration.settingData.getBallDeadlineTime(v0_5) - System.currentTimeMillis()) < 1)) {
            com.zyb.loveball.assets.Configuration.settingData.setBallId(1);
        }
        return;
    }

    private com.zyb.loveball.dialogs.BaseDialog$DialogListener getBaseDialogListener()
    {
        return new com.zyb.loveball.screens.BaseScreen$4(this);
    }

    private void initBanner()
    {
        if (this.showBanner) {
            if ((!(this instanceof com.zyb.loveball.GameScreen)) || (com.zyb.loveball.GameInfo.levelData.isBanner())) {
                com.zyb.loveball.HelloZombieGame.launcherListener.showBanner(1);
                return;
            } else {
                com.zyb.loveball.HelloZombieGame.launcherListener.showBanner(0);
                return;
            }
        } else {
            com.zyb.loveball.HelloZombieGame.launcherListener.showBanner(0);
            return;
        }
    }

    private void loadResource()
    {
        com.zyb.loveball.assets.Assets v0_0 = this.pendingScreen;
        if (v0_0 != com.zyb.loveball.screens.ChapterScreen) {
            if (v0_0 == com.zyb.loveball.screens.LevelScreen) {
                com.zyb.loveball.assets.Assets.instance.loadLevelAtlas(com.zyb.loveball.GameInfo.chapter);
            }
            return;
        } else {
            com.zyb.loveball.assets.Assets.instance.loadChaptersAtlas();
            return;
        }
    }

    private void newScene()
    {
        if (!this.TAG.equals("load")) {
            try {
                StringBuilder v1_3 = new StringBuilder("ui/");
                v1_3.append(this.TAG);
                v1_3.append(".json");
                this.scene = this.parseScene(v1_3.toString());
                return;
            } catch (Exception v0_4) {
                v0_4.printStackTrace();
            }
        }
        return;
    }

    public static void resumeFromInterstitialAd()
    {
        com.zyb.loveball.HelloZombieGame.launcherListener.resumeFromInterstitialAd();
        return;
    }

    private void revive()
    {
        this.setPendingAction(com.zyb.loveball.screens.BaseScreen$PendingAction.NONE);
        com.zyb.loveball.GameInfo.life = (com.zyb.loveball.GameInfo.life + 1);
        this.end(com.zyb.loveball.GameScreen);
        return;
    }

    public static boolean showFullScreenAd(float p4, com.zyb.loveball.listeners.FullScreenListener p5)
    {
        if ((com.zyb.loveball.GameInfo.id > 8) || (com.zyb.loveball.GameInfo.chapter != 1)) {
            if (com.zyb.loveball.assets.Configuration.full_screen_time >= 1109393408) {
                if (com.zyb.loveball.HelloZombieGame.launcherListener.isFullScreenAdReady()) {
                    com.zyb.loveball.HelloZombieGame.launcherListener.showInterstitial(p4, p5);
                    com.zyb.loveball.assets.Configuration.resetFullScreenTime();
                    return 1;
                } else {
                    return 0;
                }
            } else {
                return 0;
            }
        } else {
            return 0;
        }
    }

    private void successCoinGot()
    {
        com.zyb.loveball.utils.FlurryUtils.Ads_Reward("Coin");
        this.setPendingAction(com.zyb.loveball.screens.BaseScreen$PendingAction.NONE);
        com.zyb.loveball.utils.Log.log("BaseScreen", "coin got !!!");
        java.util.Iterator v0_4 = this.dialogs.iterator();
        while (v0_4.hasNext()) {
            com.zyb.loveball.dialogs.SuccessDialog v1_2 = ((com.zyb.loveball.dialogs.BaseDialog) v0_4.next());
            if ((v1_2 instanceof com.zyb.loveball.dialogs.SuccessDialog)) {
                ((com.zyb.loveball.dialogs.SuccessDialog) v1_2).extraCoinGot();
            }
        }
        return;
    }

    private void unlockBall()
    {
        com.zyb.loveball.utils.FlurryUtils.Ads_Reward("Skin_Discount");
        this.setPendingAction(com.zyb.loveball.screens.BaseScreen$PendingAction.NONE);
        String v0_2 = (this.pendingValue / 100000);
        int vtmp1 = com.zyb.loveball.assets.Assets.instance.getGoodsNum(1);
        int v3_1 = (this.pendingValue % 100000);
        if ((v0_2 <= null) || (v0_2 > vtmp1)) {
            v0_2 = com.zyb.loveball.assets.Configuration.checkDiscountBallId(1061158912);
        }
        com.zyb.loveball.assets.Configuration.settingData.cost(v3_1);
        ((com.zyb.loveball.dialogs.UnlockBallDialog) this.showDialog("ui/dialogs/star_unlock_time_limited_skin.json", com.zyb.loveball.dialogs.UnlockBallDialog)).setData(v0_2);
        String v1_5 = new StringBuilder("unlockBall()-----> ");
        v1_5.append(v0_2);
        com.zyb.loveball.utils.Log.log("BaseScreen", v1_5.toString());
        return;
    }

    private void unlockLevel()
    {
        com.zyb.loveball.assets.SettingData v0_0 = this.pendingValue;
        com.zyb.loveball.utils.FlurryUtils.Level_Unlock((v0_0 / 100), (v0_0 % 100));
        this.setPendingAction(com.zyb.loveball.screens.BaseScreen$PendingAction.NONE);
        int v1_5 = new StringBuilder("unlock ");
        v1_5.append((this.pendingValue / 100));
        v1_5.append("  ");
        v1_5.append((this.pendingValue % 100));
        System.out.println(v1_5.toString());
        int v1_2 = this.pendingValue;
        com.zyb.loveball.assets.Configuration.settingData.unlockLevel((v1_2 / 100), (v1_2 % 100), com.zyb.loveball.GameInfo.type);
        return;
    }

    protected boolean back()
    {
        if (this.dialogs.size() > 0) {
            int v0_5 = ((com.zyb.loveball.dialogs.BaseDialog) this.dialogs.peek());
            if (v0_5 != 0) {
                v0_5.close();
                return 0;
            }
        }
        return 1;
    }

    protected com.zyb.loveball.animations.CommonAnimation coinGot(int p5, boolean p6)
    {
        com.zyb.loveball.utils.Log.log("BaseScreen", "coin got !!!");
        com.zyb.loveball.assets.Configuration.settingData.addCoin(p5);
        com.zyb.loveball.animations.CommonAnimation v5_2 = new com.zyb.loveball.animations.CommonAnimation("animations/jinbi_fly.skel", 1056964608);
        com.badlogic.gdx.scenes.scene2d.Group v6_1 = com.zyb.loveball.utils.LayerUtils.createLayer();
        this.dialogsGroup.addActor(v6_1);
        v6_1.addAction(com.badlogic.gdx.scenes.scene2d.actions.Actions.sequence(com.badlogic.gdx.scenes.scene2d.actions.Actions.delay(1071225242), com.badlogic.gdx.scenes.scene2d.actions.Actions.fadeOut(1050253722), com.badlogic.gdx.scenes.scene2d.actions.Actions.removeActor(), com.badlogic.gdx.scenes.scene2d.actions.Actions.run(new com.zyb.loveball.screens.BaseScreen$6(this, v5_2))));
        v5_2.getState().setTimeScale(1065353216);
        v5_2.setPosition(0, ((float) ((com.zyb.loveball.assets.Configuration.height + -800) / 2)));
        v5_2.getState().setAnimation(0, "animation", 0);
        this.dialogsGroup.addActor(v5_2);
        return v5_2;
    }

    protected void coinGot()
    {
        this.setPendingAction(com.zyb.loveball.screens.BaseScreen$PendingAction.NONE);
        com.zyb.loveball.utils.FlurryUtils.Ads_Reward("Coin");
        this.coinGot(this.pendingValue, 0);
        return;
    }

    public void dispose()
    {
        int v0_0 = this.stage;
        if (v0_0 != 0) {
            v0_0.dispose();
            this.stage = 0;
        }
        return;
    }

    public void end(Class p3)
    {
        if ((this.state != com.zyb.loveball.screens.BaseScreen$ScreenState.end) && (p3 != null)) {
            com.badlogic.gdx.scenes.scene2d.actions.SequenceAction v0_7 = new StringBuilder("end()----> ");
            v0_7.append(p3);
            com.zyb.loveball.utils.Log.log("BaseScreen", v0_7.toString());
            this.stateTime = 0;
            this.pendingScreen = p3;
            this.state = com.zyb.loveball.screens.BaseScreen$ScreenState.end;
            com.zyb.loveball.HelloZombieGame.clearInputProcessor();
            this.layer.setColor(0, 0, 0, 0);
            this.stage.addActor(this.layer);
            this.layer.getActions().clear();
            this.layer.addAction(com.badlogic.gdx.scenes.scene2d.actions.Actions.sequence(com.badlogic.gdx.scenes.scene2d.actions.Actions.fadeIn(this.outTime)));
            this.loadResource();
            this.checkLimitBall();
            return;
        } else {
            return;
        }
    }

    public com.zyb.loveball.HelloZombieGame getGame()
    {
        return this.game;
    }

    public com.zyb.loveball.screens.BaseScreen$PendingAction getPendingAction()
    {
        return this.pendingAction;
    }

    public void handlePendingAction(boolean p5)
    {
        int v0_4 = new StringBuilder("handle pending action :");
        v0_4.append(this.pendingAction);
        v0_4.append("   done ---> ");
        v0_4.append(p5);
        com.zyb.loveball.utils.Log.log("BaseScreen", v0_4.toString());
        if (p5 == 0) {
            this.setPendingAction(com.zyb.loveball.screens.BaseScreen$PendingAction.NONE);
        }
        int v0_3 = new StringBuilder("handle pending action :");
        v0_3.append(this.pendingAction);
        v0_3.append("   done ---> ");
        v0_3.append(p5);
        com.zyb.loveball.utils.Log.log("BaseScreen", v0_3.toString());
        switch (com.zyb.loveball.screens.BaseScreen$7.$SwitchMap$com$zyb$loveball$screens$BaseScreen$PendingAction[this.pendingAction.ordinal()]) {
            case 1:
                this.coinGot();
                return;
            case 2:
                this.unlockBall();
                return;
            case 3:
                this.revive();
                return;
            case 4:
                this.successCoinGot();
                return;
            case 5:
                this.unlockLevel();
                return;
            case 6:
                this.limitGoods();
                return;
            default:
                return;
        }
    }

    public void hide()
    {
        return;
    }

    public void initAnimation()
    {
        if ((!com.zyb.loveball.assets.Configuration.poor) && (!(this instanceof com.zyb.loveball.GameScreen))) {
            com.esotericsoftware.spine.AnimationState v0_4 = new com.zyb.loveball.animations.CommonAnimation("animations/pot.skel", 1060320051);
            v0_4.setColor(1065353216, 1065353216, 1065353216, 1058642330);
            this.groups[this.BOTTOM].addActorAfter(this.findActor("tree"), v0_4);
            v0_4.setPosition(1135149056, 1117126656);
            v0_4.getState().setAnimation(0, "1", 1);
        }
        return;
    }

    protected void initButtons()
    {
        com.badlogic.gdx.scenes.scene2d.Actor v0_2 = this.findActor("money", com.badlogic.gdx.scenes.scene2d.Touchable.enabled);
        if (v0_2 != null) {
            v0_2.addListener(new com.zyb.loveball.screens.BaseScreen$2(this));
        }
        com.badlogic.gdx.scenes.scene2d.Actor v0_1 = this.findActor("btn_back", com.badlogic.gdx.scenes.scene2d.Touchable.enabled);
        if (v0_1 != null) {
            v0_1.addListener(new com.zyb.loveball.screens.BaseScreen$3(this));
        }
        return;
    }

    protected void initDebug()
    {
        com.zyb.loveball.HelloZombieGame.addInputProcessor(new com.zyb.loveball.screens.BaseScreen$1(this));
        return;
    }

    public void layout()
    {
        float v0_2 = this.stage.getHeight();
        if (v0_2 > 1145569280) {
            this.findActor("bg").setHeight((v0_2 + 1073741824));
            float v0_1 = (v0_2 - 1145569280);
            this.groups[this.TOP].setY(v0_1);
            float v0_3 = (v0_1 / 1073741824);
            this.groups[this.CENTER].setY(v0_3);
            this.dialogsGroup.setY(v0_3);
            return;
        } else {
            return;
        }
    }

    protected void limitGoods()
    {
        this.setPendingAction(com.zyb.loveball.screens.BaseScreen$PendingAction.NONE);
        com.zyb.loveball.utils.FlurryUtils.Ads_Reward("Skin_Limit_Time");
        this.limitGoods(this.pendingValue, 0);
        return;
    }

    protected void limitGoods(int p2, boolean p3)
    {
        if (p2 > 100) {
            if ((p2 <= 100) || (p2 > 1000)) {
                com.zyb.loveball.assets.Configuration.settingData.setZombieDeadline((p2 + -1000));
            } else {
                com.zyb.loveball.assets.Configuration.settingData.setBallDeadline((p2 - 100));
            }
        } else {
            com.zyb.loveball.assets.Configuration.settingData.setPenDeadline(p2);
        }
        ((com.zyb.loveball.dialogs.LimitGoodsDialog) this.showDialog("ui/dialogs/banner_unlock_time_limited_skin.json", com.zyb.loveball.dialogs.LimitGoodsDialog)).setData(p2);
        return;
    }

    public void loadFromJson(String p5)
    {
        com.badlogic.gdx.scenes.scene2d.Group v1_4 = new StringBuilder("ui/");
        v1_4.append(p5);
        v1_4.append(".json");
        com.badlogic.gdx.scenes.scene2d.ui.Label v5_2 = ((org.freyja.libgdx.cocostudio.ui.model.CCExport) com.zyb.loveball.assets.Assets.instance.assetManager.get(v1_4.toString()));
        if (v5_2 != null) {
            try {
                this.scene = com.zyb.loveball.HelloZombieGame.getCocoStudioUIEditor().createGroup(v5_2);
            } catch (com.badlogic.gdx.scenes.scene2d.ui.Label v5_4) {
                v5_4.printStackTrace();
                this.newScene();
            }
        } else {
            this.newScene();
        }
        this.scene.setTransform(0);
        this.scene.setTouchable(com.badlogic.gdx.scenes.scene2d.Touchable.enabled);
        com.badlogic.gdx.scenes.scene2d.ui.Label v5_7 = 0;
        while (v5_7 < this.GROUP_NAME.length) {
            this.groups[v5_7] = ((com.badlogic.gdx.scenes.scene2d.Group) this.scene.findActor(this.GROUP_NAME[v5_7]));
            if (this.groups[v5_7] == null) {
                this.groups[v5_7] = new com.badlogic.gdx.scenes.scene2d.Group();
                this.scene.addActor(this.groups[v5_7]);
            }
            this.groups[v5_7].setTouchable(com.badlogic.gdx.scenes.scene2d.Touchable.childrenOnly);
            this.groups[v5_7].setTransform(0);
            v5_7++;
        }
        com.badlogic.gdx.scenes.scene2d.ui.Label v5_10 = ((com.badlogic.gdx.scenes.scene2d.Group) this.findActor("dialogs"));
        this.dialogsGroup = v5_10;
        v5_10.setZIndex(this.scene.getChildren().size);
        this.dialogsGroup.setTouchable(com.badlogic.gdx.scenes.scene2d.Touchable.childrenOnly);
        this.layout();
        com.badlogic.gdx.scenes.scene2d.ui.Label v5_13 = this.findActor("coin_font");
        if (v5_13 != null) {
            this.coinLabel = ((com.badlogic.gdx.scenes.scene2d.ui.Label) v5_13);
        }
        com.badlogic.gdx.scenes.scene2d.ui.Label v5_16 = this.findActor("star_font");
        if (v5_16 != null) {
            this.starLabel = ((com.badlogic.gdx.scenes.scene2d.ui.Label) v5_16);
        }
        return;
    }

    protected void out()
    {
        com.zyb.loveball.HelloZombieGame v0_1 = new StringBuilder("out() ---> ");
        v0_1.append(this.pendingScreen);
        com.zyb.loveball.utils.Log.log("BaseScreen", v0_1.toString());
        com.zyb.loveball.HelloZombieGame v0_9 = this.pendingScreen;
        if (v0_9 != com.zyb.loveball.screens.MenuScreen) {
            if (v0_9 != com.zyb.loveball.GameScreen) {
                if (v0_9 != com.zyb.loveball.screens.ChapterScreen) {
                    if (v0_9 != com.zyb.loveball.screens.LevelScreen) {
                        if (v0_9 != com.zyb.loveball.screens.ChallengeScreen) {
                            if (v0_9 == com.zyb.loveball.screens.StoreScreen) {
                                this.game.setScreen(new com.zyb.loveball.screens.StoreScreen(this.game));
                            }
                        } else {
                            this.game.setScreen(new com.zyb.loveball.screens.ChallengeScreen(this.game));
                        }
                    } else {
                        this.game.setScreen(new com.zyb.loveball.screens.LevelScreen(this.game));
                    }
                } else {
                    this.game.setScreen(new com.zyb.loveball.screens.ChapterScreen(this.game));
                }
            } else {
                this.game.setScreen(new com.zyb.loveball.GameScreen(this.game));
            }
        } else {
            this.game.setScreen(new com.zyb.loveball.screens.MenuScreen(this.game));
        }
        this.dispose();
        return;
    }

    public com.badlogic.gdx.scenes.scene2d.Group parseScene(String p2)
    {
        return org.freyja.libgdx.cocostudio.ui.parser.group.CCScene.parse(com.zyb.loveball.HelloZombieGame.getCocoStudioUIEditor(), p2);
    }

    public void pause()
    {
        this.screenPaused = 1;
        return;
    }

    public void playVideoReward(com.zyb.loveball.screens.BaseScreen$PendingAction p1, int p2)
    {
        this.setPendingAction(p1);
        this.pendingValue = p2;
        com.zyb.loveball.HelloZombieGame.launcherListener.playUnityAds();
        return;
    }

    protected void removeDialog()
    {
        if (!this.dialogs.empty()) {
            this.dialogs.pop();
            this.update();
        }
        return;
    }

    public void render(float p6)
    {
        float v0_0 = this.stage;
        if (v0_0 != 0) {
            v0_0.act();
        }
        float v0_5 = this.stage;
        if (v0_5 != 0) {
            v0_5.draw();
        }
        if (!this.screenPaused) {
            this.stateTime = (this.stateTime + com.badlogic.gdx.Gdx.graphics.getDeltaTime());
        }
        float v0_3 = (this.logTime + 1);
        this.logTime = v0_3;
        if (v0_3 > 600) {
            com.zyb.loveball.screens.BaseScreen$ScreenState v1_3 = new StringBuilder("render()----> stateTime = ");
            v1_3.append(this.stateTime);
            v1_3.append("  state = ");
            v1_3.append(this.state);
            v1_3.append("  assetManager update ");
            v1_3.append(com.zyb.loveball.assets.Assets.instance.assetManager.update());
            com.badlogic.gdx.Gdx.app.log("BaseScreen", v1_3.toString());
            this.logTime = 0;
        }
        if ((this.state == com.zyb.loveball.screens.BaseScreen$ScreenState.end) && ((com.zyb.loveball.assets.Assets.instance.assetManager.update(10)) && (this.stateTime > (this.outTime + 1017370378)))) {
            this.state = com.zyb.loveball.screens.BaseScreen$ScreenState.out;
            this.out();
        }
        if ((this.state == com.zyb.loveball.screens.BaseScreen$ScreenState.show) && (this.stateTime > (this.inTime + 1017370378))) {
            this.start();
        }
        this.checkBannerTime = (this.checkBannerTime + 1);
        if ((this.state == com.zyb.loveball.screens.BaseScreen$ScreenState.start) && (this.checkBannerTime > 10)) {
            this.checkBannerTime = 0;
        }
        com.zyb.loveball.assets.Configuration.banner_time = (com.zyb.loveball.assets.Configuration.banner_time + p6);
        return;
    }

    public void resize(int p1, int p2)
    {
        return;
    }

    public void resume()
    {
        this.update();
        this.screenPaused = 0;
        return;
    }

    public void setPendingAction(com.zyb.loveball.screens.BaseScreen$PendingAction p2)
    {
        this.pendingAction = p2;
        this.game.setPendingActionState(0);
        return;
    }

    public void show()
    {
        com.zyb.loveball.HelloZombieGame.getViewport().update(com.badlogic.gdx.Gdx.graphics.getWidth(), (com.badlogic.gdx.Gdx.graphics.getHeight() - com.zyb.loveball.assets.Configuration.safeAreaTop));
        this.state = com.zyb.loveball.screens.BaseScreen$ScreenState.show;
        this.layer = com.zyb.loveball.utils.LayerUtils.createLayer();
        this.loadFromJson(this.TAG);
        if (this.scene != null) {
            this.stage.addActor(this.scene);
        }
        if (!this.TAG.equals("load")) {
            this.scene.addActor(this.layer);
            this.layer.setColor(0, 0, 0, 1065353216);
            this.layer.addAction(com.badlogic.gdx.scenes.scene2d.actions.Actions.sequence(com.badlogic.gdx.scenes.scene2d.actions.Actions.fadeOut(this.inTime), com.badlogic.gdx.scenes.scene2d.actions.Actions.removeActor()));
        } else {
            this.start();
        }
        String v0_12 = this.findActor("bg");
        v0_12.setScaleY(1067030938);
        if ((v0_12 != null) && (!(this instanceof com.zyb.loveball.GameScreen))) {
            com.zyb.loveball.ui.Grid v2_9 = new com.zyb.loveball.ui.Grid();
            v2_9.setSize(1139802112, 1148846080);
            this.scene.addActorAfter(v0_12, v2_9);
        }
        this.initAnimation();
        String v0_14 = new StringBuilder("show()");
        v0_14.append(this.getClass());
        com.zyb.loveball.utils.Log.log("BaseScreen", v0_14.toString());
        this.stateTime = 0;
        if (!com.zyb.loveball.assets.Configuration.settingData.isBaseLevelAllPassed()) {
            this.showBanner = 0;
            com.zyb.loveball.utils.Log.log("BaseScreen", "show banner false");
        }
        return;
    }

    public void showCoinDialog()
    {
        ((com.zyb.loveball.dialogs.CoinDialog) this.showDialog("ui/dialogs/coin.json", com.zyb.loveball.dialogs.CoinDialog)).setCoinDialogListener(new com.zyb.loveball.screens.BaseScreen$5(this));
        return;
    }

    public com.zyb.loveball.dialogs.BaseDialog showDialog(String p2, Class p3)
    {
        return this.showDialog(p2, p3, 0);
    }

    public com.zyb.loveball.dialogs.BaseDialog showDialog(String p1, Class p2, com.zyb.loveball.dialogs.BaseDialog$DialogListener p3)
    {
        try {
            com.zyb.loveball.dialogs.BaseDialog v2_2 = ((com.zyb.loveball.dialogs.BaseDialog) p2.newInstance());
            v2_2.load(this.parseScene(p1));
            v2_2.setBaseListener(this.getBaseDialogListener());
            this.dialogs.push(v2_2);
            v2_2.show(this.dialogsGroup);
            v2_2.update();
            return v2_2;
        } catch (int v1_2) {
            v1_2.printStackTrace();
            return 0;
        }
    }

    public void showMessage(String p6)
    {
        if (this.dialogsGroup.findActor(p6) == null) {
            com.badlogic.gdx.scenes.scene2d.Group v0_3 = this.parseScene("ui/objects/text_hint.json");
            v0_3.setY(1137180672);
            com.badlogic.gdx.scenes.scene2d.actions.AlphaAction v1_1 = ((com.badlogic.gdx.scenes.scene2d.ui.Label) v0_3.findActor("hint_label"));
            float v3 = v1_1.getX(1);
            v1_1.setWidth(1135869952);
            v1_1.setX(v3, 1);
            v1_1.setWrap(1);
            v1_1.setText(p6);
            v0_3.setName(p6);
            this.dialogsGroup.addActor(v0_3);
            v0_3.addAction(com.badlogic.gdx.scenes.scene2d.actions.Actions.sequence(com.badlogic.gdx.scenes.scene2d.actions.Actions.delay(1073741824), com.badlogic.gdx.scenes.scene2d.actions.Actions.fadeOut(1050253722), com.badlogic.gdx.scenes.scene2d.actions.Actions.removeActor()));
            return;
        } else {
            return;
        }
    }

    protected void start()
    {
        if (this.state != com.zyb.loveball.screens.BaseScreen$ScreenState.start) {
            com.badlogic.gdx.scenes.scene2d.Actor v0_6 = new StringBuilder("start()--->");
            v0_6.append(this.getClass());
            v0_6.append("   gra:");
            v0_6.append(com.badlogic.gdx.Gdx.graphics.getWidth());
            v0_6.append("  ");
            v0_6.append(com.badlogic.gdx.Gdx.graphics.getHeight());
            com.zyb.loveball.utils.Log.log("BaseScreen", v0_6.toString());
            this.state = com.zyb.loveball.screens.BaseScreen$ScreenState.start;
            com.zyb.loveball.HelloZombieGame.addInputProcessor(this.stage);
            com.zyb.loveball.HelloZombieGame.resumeInputProcessor();
            this.initDebug();
            com.badlogic.gdx.scenes.scene2d.Actor v0_5 = this.layer;
            if (v0_5 != null) {
                v0_5.remove();
            }
            this.initBanner();
            return;
        } else {
            return;
        }
    }

    public void update()
    {
        com.badlogic.gdx.scenes.scene2d.ui.Label v0_5 = new StringBuilder("update() --->");
        v0_5.append(this.getClass());
        com.zyb.loveball.utils.Log.log("BaseScreen()", v0_5.toString());
        if (this.game.getPendingActionState() != 1) {
            if (this.game.getPendingActionState() == -1) {
                this.handlePendingAction(0);
            }
        } else {
            this.handlePendingAction(1);
        }
        com.badlogic.gdx.scenes.scene2d.ui.Label v0_8 = this.dialogs.iterator();
        while (v0_8.hasNext()) {
            ((com.zyb.loveball.dialogs.BaseDialog) v0_8.next()).update();
        }
        com.badlogic.gdx.scenes.scene2d.ui.Label v0_9 = this.coinLabel;
        if (v0_9 != null) {
            v0_9.setText(com.zyb.loveball.assets.Configuration.numType.format(((long) com.zyb.loveball.assets.Configuration.settingData.getCoin())));
        }
        com.badlogic.gdx.scenes.scene2d.ui.Label v0_10 = this.starLabel;
        if (v0_10 != null) {
            String v1_8 = new StringBuilder();
            v1_8.append(com.zyb.loveball.assets.Configuration.settingData.getStarTotal());
            v1_8.append("/");
            v1_8.append(((com.zyb.loveball.constants.Constant.CHAPTER_NUN + com.zyb.loveball.constants.Constant.HAPPY_GLASS_CHAPTER_NUN) * 30));
            v0_10.setText(v1_8.toString());
        }
        return;
    }
}
