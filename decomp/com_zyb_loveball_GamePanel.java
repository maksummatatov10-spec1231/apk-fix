package com.zyb.loveball;
public class GamePanel extends com.badlogic.gdx.scenes.scene2d.Group {
    com.zyb.loveball.objects.GameBg bg;
    com.badlogic.gdx.utils.Array bodies;
    com.badlogic.gdx.utils.ArrayMap bodyActiveList;
    com.badlogic.gdx.utils.ArrayMap bodyCreateFixtureList;
    com.badlogic.gdx.utils.ArrayMap bodyDestoryFixture;
    java.util.Set bodyRemoveList;
    com.badlogic.gdx.utils.ArrayMap bodyTransformList;
    com.rube.Box2dLoader box2dLoader;
    com.badlogic.gdx.graphics.OrthographicCamera camera;
    float cameraHeight;
    boolean cameraZoomIn;
    float deltaScale;
    com.rube.Drawer drawer;
    private com.zyb.loveball.UIPanel gameUI;
    protected com.zyb.loveball.objects.Hint hint;
    com.badlogic.gdx.math.Vector2 lastZombieBoomPosition;
    com.zyb.loveball.assets.LevelData levelData;
    java.util.Set objectRemoveList;
    private com.zyb.loveball.GamePanel$GameState oldState;
    com.zyb.loveball.PaintController paintController;
    com.zyb.loveball.PaintPanel paintPanel;
    int positionIterations;
    protected com.badlogic.gdx.physics.box2d.Box2DDebugRenderer renderer;
    com.zyb.loveball.objects.Scene scene;
    boolean slowMotion;
    float startTime;
    com.zyb.loveball.GamePanel$GameState state;
    float stepTime;
    boolean success;
    com.badlogic.gdx.math.Vector2 tmpVector2;
    com.badlogic.gdx.math.Vector3 tmpVector3;
    int velocityIterations;
    private long vibrateTime;
    com.badlogic.gdx.physics.box2d.World world;

    public GamePanel(float p2, float p3, com.zyb.loveball.UIPanel p4)
    {
        this.cameraHeight = -1082130432;
        this.bodies = new com.badlogic.gdx.utils.Array();
        this.bodyRemoveList = new java.util.HashSet();
        this.bodyActiveList = new com.badlogic.gdx.utils.ArrayMap();
        this.bodyTransformList = new com.badlogic.gdx.utils.ArrayMap();
        this.bodyCreateFixtureList = new com.badlogic.gdx.utils.ArrayMap();
        this.bodyDestoryFixture = new com.badlogic.gdx.utils.ArrayMap();
        this.objectRemoveList = new java.util.HashSet();
        this.state = com.zyb.loveball.GamePanel$GameState.ready;
        this.oldState = com.zyb.loveball.GamePanel$GameState.ready;
        this.success = 0;
        this.tmpVector3 = new com.badlogic.gdx.math.Vector3();
        this.deltaScale = 1065353216;
        this.startTime = 0;
        this.velocityIterations = 8;
        this.positionIterations = 3;
        this.tmpVector2 = new com.badlogic.gdx.math.Vector2();
        this.levelData = com.zyb.loveball.GameInfo.levelData;
        this.gameUI = p4;
        this.initCamera(p2, p3);
        this.initGame();
        com.zyb.loveball.GamePanel$GameTime.reset();
        if ((!com.zyb.loveball.GameInfo.hint) && (!com.zyb.loveball.GameInfo.levelData.isShowHint())) {
            return;
        } else {
            this.hint();
            return;
        }
    }

    private void box2dDebug(com.badlogic.gdx.graphics.g2d.Batch p4)
    {
        p4.end();
        this.renderer.render(this.world, this.camera.combined);
        p4.begin();
        return;
    }

    private void initCamera(float p4, float p5)
    {
        int v0_1 = new com.badlogic.gdx.graphics.OrthographicCamera(p4, p5);
        this.camera = v0_1;
        v0_1.position.set((this.camera.viewportWidth / 1073741824), (this.camera.viewportHeight / 1073741824), 0);
        if (com.zyb.loveball.GameScreen.gameType != com.zyb.loveball.GameScreen$GameType.NORMAL) {
            if (com.zyb.loveball.GameScreen.gameType == com.zyb.loveball.GameScreen$GameType.HAPPY_GLASS) {
                this.camera.zoom = 1073741824;
            }
        } else {
            this.camera.zoom = 1065353216;
        }
        this.camera.update();
        com.zyb.loveball.utils.Matrix4s.game.set(this.camera.combined);
        return;
    }

    private void preprocess()
    {
        java.util.Set v0_4 = this.bodyRemoveList.iterator();
        while (v0_4.hasNext()) {
            com.badlogic.gdx.physics.box2d.Body v1_1 = ((com.badlogic.gdx.physics.box2d.Body) v0_4.next());
            this.bodies.removeValue(v1_1, 1);
            v1_1.setContactListener(0);
            this.world.destroyBody(v1_1);
        }
        java.util.Set v0_17 = this.bodyActiveList.iterator();
        while (v0_17.hasNext()) {
            com.badlogic.gdx.physics.box2d.Body v1_23 = ((com.badlogic.gdx.utils.ObjectMap$Entry) v0_17.next());
            ((com.badlogic.gdx.physics.box2d.Body) v1_23.key).setActive(((Boolean) v1_23.value).booleanValue());
        }
        java.util.Set v0_2 = this.bodyTransformList.iterator();
        while (v0_2.hasNext()) {
            com.badlogic.gdx.physics.box2d.Body v1_18 = ((com.badlogic.gdx.utils.ObjectMap$Entry) v0_2.next());
            ((com.badlogic.gdx.physics.box2d.Body) v1_18.key).setTransform(((com.badlogic.gdx.math.Vector3) v1_18.value).x, ((com.badlogic.gdx.math.Vector3) v1_18.value).y, ((com.badlogic.gdx.math.Vector3) v1_18.value).z);
        }
        java.util.Set v0_5 = this.bodyCreateFixtureList.iterator();
        while (v0_5.hasNext()) {
            com.badlogic.gdx.physics.box2d.Body v1_14 = ((com.badlogic.gdx.utils.ObjectMap$Entry) v0_5.next());
            ((com.badlogic.gdx.physics.box2d.Body) v1_14.key).createFixture(((com.badlogic.gdx.physics.box2d.FixtureDef) v1_14.value));
        }
        java.util.Set v0_7 = this.bodyDestoryFixture.iterator();
        while (v0_7.hasNext()) {
            com.badlogic.gdx.physics.box2d.Body v1_10 = ((com.badlogic.gdx.utils.ObjectMap$Entry) v0_7.next());
            ((com.badlogic.gdx.physics.box2d.Body) v1_10.key).destroyFixture(((com.badlogic.gdx.physics.box2d.Fixture) v1_10.value));
        }
        java.util.Set v0_9 = this.objectRemoveList.iterator();
        while (v0_9.hasNext()) {
            com.badlogic.gdx.physics.box2d.Body v1_8 = ((com.badlogic.gdx.physics.box2d.Body) v0_9.next());
            this.paintPanel.removeObject(v1_8);
            this.scene.removeObject(v1_8);
            this.destroyBody(v1_8);
        }
        this.bodyActiveList.clear();
        this.bodyRemoveList.clear();
        this.bodyTransformList.clear();
        this.bodyCreateFixtureList.clear();
        this.bodyDestoryFixture.clear();
        this.objectRemoveList.clear();
        return;
    }

    private void success()
    {
        if (this.state != com.zyb.loveball.GamePanel$GameState.success) {
            this.state = com.zyb.loveball.GamePanel$GameState.success;
            this.gameUI.success();
            com.zyb.loveball.utils.Log.log("GamePanel", "success");
            return;
        } else {
            return;
        }
    }

    private void updateState(float p6)
    {
        if (this.state == com.zyb.loveball.GamePanel$GameState.gaming) {
            com.zyb.loveball.GamePanel$GameTime.gameTime = (com.zyb.loveball.GamePanel$GameTime.gameTime + p6);
        }
        if ((com.zyb.loveball.GameScreen.gameType == com.zyb.loveball.GameScreen$GameType.HAPPY_GLASS) && (((1106247680 - com.zyb.loveball.GamePanel$GameTime.gameTime) >= 1077936128) && ((1106247680 - com.zyb.loveball.GamePanel$GameTime.gameTime) <= 1077936128))) {
            this.gameUI.countdown(1, 3);
        }
        if (!this.paintPanel.painting) {
            com.zyb.loveball.GamePanel$GameTime.unActiveTime = (com.zyb.loveball.GamePanel$GameTime.unActiveTime + p6);
        }
        com.zyb.loveball.UIPanel v0_10 = this.gameUI;
        if ((v0_10 != null) && (v0_10.noviceCourse != null)) {
            this.gameUI.noviceCourse.noviceCourseCheck(com.zyb.loveball.GamePanel$GameTime.unActiveTime, this.state);
        }
        if ((com.zyb.loveball.GamePanel$GameTime.unActiveTime <= com.zyb.loveball.constants.Constant.handSecond) || ((com.zyb.loveball.GameInfo.hint) || ((this.state != com.zyb.loveball.GamePanel$GameState.ready) && (this.state != com.zyb.loveball.GamePanel$GameState.gaming)))) {
            com.zyb.loveball.UIPanel v0_19 = this.gameUI;
            if (v0_19 != null) {
                v0_19.showHand(0);
            }
        } else {
            this.gameUI.showHand(1);
        }
        if ((!com.zyb.loveball.GameInfo.levelData.isShowHint()) && ((com.zyb.loveball.GameInfo.failureTimes != 0) && ((this.hint.isShowHint()) && ((this.state == com.zyb.loveball.GamePanel$GameState.gaming) || (this.state == com.zyb.loveball.GamePanel$GameState.ready))))) {
            com.zyb.loveball.GamePanel$GameTime.hintTime = (com.zyb.loveball.GamePanel$GameTime.hintTime + p6);
            if (com.zyb.loveball.GamePanel$GameTime.hintTime > 1077936128) {
                this.gameUI.showSkip(1);
                com.zyb.loveball.GamePanel$GameTime.hintTime = 0;
            }
        }
        if (this.state == com.zyb.loveball.GamePanel$GameState.end) {
            com.zyb.loveball.GamePanel$GameTime.stateTime = (com.zyb.loveball.GamePanel$GameTime.stateTime + p6);
            if (com.zyb.loveball.GamePanel$GameTime.stateTime >= com.zyb.loveball.GamePanel$GameTime.endDelay) {
                if (!this.success) {
                    this.failure();
                } else {
                    this.success();
                }
                com.zyb.loveball.GamePanel$GameTime.stateTime = 0;
            }
        }
        return;
    }

    private void updateWorld(float p4)
    {
        if ((this.state == com.zyb.loveball.GamePanel$GameState.gaming) || (this.state == com.zyb.loveball.GamePanel$GameState.end)) {
            int v4_2;
            this.preprocess();
            com.zyb.loveball.objects.Scene v0_12 = (this.stepTime + p4);
            this.stepTime = v0_12;
            if (!this.slowMotion) {
                v4_2 = 1015580809;
            } else {
                v4_2 = 998803593;
            }
            if (v0_12 <= (1073741824 * v4_2)) {
                this.velocityIterations = 8;
                this.positionIterations = 3;
            } else {
                this.velocityIterations = 4;
                this.positionIterations = 1;
            }
            while(true) {
                com.zyb.loveball.objects.Scene v0_6 = this.stepTime;
                if (v0_6 < v4_2) {
                    break;
                }
                this.stepTime = (v0_6 - v4_2);
                this.world.step(v4_2, this.velocityIterations, this.positionIterations);
                this.scene.updateWorld(v4_2);
            }
        }
        return;
    }

    public void activeBody(com.badlogic.gdx.physics.box2d.Body p2, boolean p3)
    {
        if (this.world.isLocked()) {
            this.bodyActiveList.put(p2, Boolean.valueOf(p3));
            return;
        } else {
            p2.setActive(p3);
            return;
        }
    }

    public com.badlogic.gdx.physics.box2d.Body createBody(com.badlogic.gdx.physics.box2d.BodyDef p2)
    {
        com.badlogic.gdx.physics.box2d.Body v2_1 = this.world.createBody(p2);
        this.bodies.add(v2_1);
        return v2_1;
    }

    public void createFixture(com.badlogic.gdx.physics.box2d.Body p2, com.badlogic.gdx.physics.box2d.FixtureDef p3)
    {
        if (this.world.isLocked()) {
            this.bodyCreateFixtureList.put(p2, p3);
            return;
        } else {
            p2.createFixture(p3);
            return;
        }
    }

    public void destoryFixture(com.badlogic.gdx.physics.box2d.Body p2, com.badlogic.gdx.physics.box2d.Fixture p3)
    {
        if (this.world.isLocked()) {
            this.bodyDestoryFixture.put(p2, p3);
            return;
        } else {
            p2.destroyFixture(p3);
            return;
        }
    }

    public void destroyBody(com.badlogic.gdx.physics.box2d.Body p2)
    {
        if (p2 != null) {
            if (this.world.isLocked()) {
                this.bodyRemoveList.add(p2);
                return;
            } else {
                this.world.destroyBody(p2);
                return;
            }
        } else {
            return;
        }
    }

    public void dispose()
    {
        com.zyb.loveball.utils.Log.log("GamePanel", "dispose()");
        this.scene.dispose();
        com.rube.Box2dLoader v0_5 = this.world;
        if (v0_5 != null) {
            v0_5.dispose();
            this.world = 0;
        }
        com.rube.Box2dLoader v0_1 = this.paintController;
        if (v0_1 != null) {
            v0_1.remove();
        }
        this.bodies.clear();
        this.scene = 0;
        this.gameUI = 0;
        this.box2dLoader.dispose();
        return;
    }

    public void draw(com.badlogic.gdx.graphics.g2d.Batch p3, float p4)
    {
        int v0_3 = com.badlogic.gdx.Gdx.graphics.getDeltaTime();
        this.updateGame(v0_3);
        p3.setProjectionMatrix(this.camera.combined);
        if (this.cameraZoomIn) {
            this.zoomIn(v0_3);
        }
        this.bg.draw(p3, p4);
        this.scene.draw(p3, p4);
        this.paintPanel.draw(p3);
        if (!this.paintPanel.painting) {
            boolean v4_4 = this.gameUI;
            if (v4_4) {
                v4_4.magnifier(0);
            }
        } else {
            boolean v4_5 = this.gameUI;
            if (v4_5) {
                v4_5.magnifier(1);
            }
        }
        p3.setProjectionMatrix(com.zyb.loveball.utils.Matrix4s.ui);
        if (com.zyb.loveball.assets.Configuration.box2dDebug) {
            this.box2dDebug(p3);
        }
        return;
    }

    public void drawMagnifier(com.badlogic.gdx.graphics.g2d.Batch p3)
    {
        this.bg.draw(p3, 1065353216);
        this.scene.draw(p3, 1065353216);
        this.paintPanel.draw(p3);
        return;
    }

    public void end(boolean p2)
    {
        this.end(p2, -1082130432);
        return;
    }

    public void end(boolean p4, float p5)
    {
        if (this.state != com.zyb.loveball.GamePanel$GameState.end) {
            com.zyb.loveball.utils.Log.log("GamePanel", "end()");
            com.zyb.loveball.HelloZombieGame.pauseInputProcessor();
            this.success = p4;
            this.state = com.zyb.loveball.GamePanel$GameState.end;
            if (p4 == null) {
                com.zyb.loveball.GamePanel$GameTime.endDelay = 1069547520;
            } else {
                this.gameUI.hideButtons();
                if (com.zyb.loveball.GameInfo.type == 0) {
                    this.cameraZoomIn = 1;
                }
                com.zyb.loveball.UIPanel v4_4 = com.zyb.loveball.assets.Configuration.settingData.getBallId();
                if ((v4_4 != 2) && (v4_4 != 3)) {
                    if (com.zyb.loveball.GameInfo.type == 0) {
                        this.slowMotion = 1;
                    }
                    com.zyb.loveball.GamePanel$GameTime.endDelay = 1069547520;
                } else {
                    com.zyb.loveball.GamePanel$GameTime.endDelay = 1075000115;
                }
                this.gameUI.screenShot();
            }
            if (p5 != -1082130432) {
                com.zyb.loveball.GamePanel$GameTime.endDelay = p5;
            }
            this.gameUI.end();
            this.paintPanel.end();
            return;
        } else {
            return;
        }
    }

    public void endNoDelay(boolean p2)
    {
        this.end(p2, 1036831949);
        return;
    }

    public void failure()
    {
        com.zyb.loveball.utils.Log.log("GamePanel", "failure");
        if (this.state != com.zyb.loveball.GamePanel$GameState.failure) {
            this.state = com.zyb.loveball.GamePanel$GameState.failure;
            this.gameUI.failure(0);
            return;
        } else {
            return;
        }
    }

    public com.badlogic.gdx.math.Vector2 gamePanelCameraPositionToZoom1(com.badlogic.gdx.math.Vector2 p6)
    {
        this.tmpVector2.x = (1077936128 - (this.camera.zoom * 1077936128));
        this.tmpVector2.y = ((1084227584 - (this.camera.zoom * 1084227584)) - (((this.camera.zoom - 1065353216) * (this.camera.viewportHeight - 1092616192)) / 1073741824));
        this.tmpVector2.x = ((p6.x - this.tmpVector2.x) / this.camera.zoom);
        this.tmpVector2.y = ((p6.y - this.tmpVector2.y) / this.camera.zoom);
        return this.tmpVector2;
    }

    public com.zyb.loveball.objects.Ball getBall()
    {
        return this.scene.getBall();
    }

    public com.zyb.loveball.objects.GameBg getBg()
    {
        return this.bg;
    }

    public com.rube.Box2dLoader getBox2dLoader()
    {
        return this.box2dLoader;
    }

    public com.badlogic.gdx.graphics.OrthographicCamera getCamera()
    {
        return this.camera;
    }

    public com.rube.Drawer getDrawer()
    {
        return this.drawer;
    }

    public float getHintLength()
    {
        return this.hint.getHintLength();
    }

    public com.badlogic.gdx.math.Vector2 getHintLinePosition()
    {
        int v0_1 = new com.badlogic.gdx.math.Vector2();
        if (!this.hint.isShowHint()) {
            return 0;
        } else {
            v0_1.set(this.hint.getHintLine().getVertexes().get(0), this.hint.getHintLine().getVertexes().get(1));
            return v0_1;
        }
    }

    public com.badlogic.gdx.math.Vector3 getHintLineScreenPosition()
    {
        com.badlogic.gdx.math.Vector3 v0_0 = this.getHintLinePosition();
        com.badlogic.gdx.math.Vector3 v1_1 = new com.badlogic.gdx.math.Vector3();
        if (v0_0 == null) {
            v1_1.set(0, 0, 0);
        } else {
            v1_1.set(v0_0, 0);
        }
        return this.camera.project(v1_1);
    }

    public com.badlogic.gdx.math.Vector2 getLastZombieBoomPosition()
    {
        com.badlogic.gdx.math.Vector2 v0_0 = this.lastZombieBoomPosition;
        if (v0_0 == null) {
            v0_0 = new com.badlogic.gdx.math.Vector2(0, 0);
        }
        return v0_0;
    }

    public com.zyb.loveball.PaintPanel getPaintPanel()
    {
        return this.paintPanel;
    }

    public com.zyb.loveball.objects.Scene getScene()
    {
        return this.scene;
    }

    public com.zyb.loveball.GamePanel$GameState getState()
    {
        return this.state;
    }

    public com.badlogic.gdx.physics.box2d.World getWorld()
    {
        return this.world;
    }

    public com.zyb.loveball.objects.Zombie getZombie()
    {
        return this.scene.getZombie();
    }

    public com.badlogic.gdx.math.Vector3 getZombieScreenPosition()
    {
        com.badlogic.gdx.math.Vector3 v0_3 = this.scene.getZombie().getPosition();
        com.badlogic.gdx.math.Vector3 v1_1 = new com.badlogic.gdx.math.Vector3();
        v1_1.set(v0_3, 0);
        return this.camera.project(v1_1);
    }

    public void hint()
    {
        this.hint.hint();
        com.zyb.loveball.GameInfo.hint = 1;
        com.zyb.loveball.GamePanel$GameTime.unActiveTime = 0;
        com.zyb.loveball.UIPanel v0_3 = this.gameUI;
        if (v0_3 != null) {
            v0_3.showHand(0);
        }
        return;
    }

    protected void initGame()
    {
        this.world = new com.badlogic.gdx.physics.box2d.World(new com.badlogic.gdx.math.Vector2(0, -1055077171), 1);
        com.badlogic.gdx.physics.box2d.World.setVelocityThreshold(0);
        this.drawer = new com.rube.Drawer();
        com.zyb.loveball.objects.Hint v0_3 = new com.rube.Box2dLoader();
        this.box2dLoader = v0_3;
        v0_3.setHook(v0_3.getHook());
        this.bg = new com.zyb.loveball.objects.GameBg(this.camera);
        this.paintPanel = new com.zyb.loveball.PaintPanel(this);
        this.scene = new com.zyb.loveball.objects.Scene(this);
        this.world.getBodies(this.bodies);
        this.world.setContactListener(new com.zyb.loveball.WorldContactHandler());
        if (com.zyb.loveball.assets.Configuration.box2dDebug) {
            this.renderer = new com.badlogic.gdx.physics.box2d.Box2DDebugRenderer();
        }
        this.paintController = new com.zyb.loveball.PaintController();
        System.out.println("paintController!!");
        this.hint = this.paintPanel.hint;
        return;
    }

    public float inkLeftPercent()
    {
        return this.paintPanel.pen.inkLeftPercent();
    }

    public boolean isInBodies(float p6, float p7)
    {
        java.util.Iterator v0_1 = this.bodies.iterator();
        while (v0_1.hasNext()) {
            com.badlogic.gdx.physics.box2d.Body v1_0 = ((com.badlogic.gdx.physics.box2d.Body) v0_1.next());
            if (v1_0.isActive()) {
                java.util.Iterator v2_2 = v1_0.getFixtureList().iterator();
                while (v2_2.hasNext()) {
                    if ((((com.badlogic.gdx.physics.box2d.Fixture) v2_2.next()).testPoint(p6, p7)) && ((this.scene.getName(v1_0) == null) || (!this.scene.getName(v1_0).equals("fan")))) {
                        return 1;
                    }
                }
            }
        }
        return 0;
    }

    public void paintEnd()
    {
        if ((com.zyb.loveball.GameInfo.challenge) && (!this.paintPanel.pen.canWrite())) {
            this.gameUI.countdown(1, 5);
        }
        return;
    }

    public boolean pause()
    {
        if ((this.state != com.zyb.loveball.GamePanel$GameState.gaming) && (this.state != com.zyb.loveball.GamePanel$GameState.ready)) {
            return 0;
        } else {
            this.oldState = this.state;
            this.state = com.zyb.loveball.GamePanel$GameState.pause;
            return 1;
        }
    }

    public void removeObject(com.badlogic.gdx.physics.box2d.Body p2)
    {
        this.objectRemoveList.add(p2);
        return;
    }

    public boolean resume()
    {
        if (this.state != com.zyb.loveball.GamePanel$GameState.pause) {
            return 0;
        } else {
            this.state = this.oldState;
            return 1;
        }
    }

    public void setLastZombieBoomPosition(com.badlogic.gdx.math.Vector2 p1)
    {
        this.lastZombieBoomPosition = p1;
        return;
    }

    protected void setParent(com.badlogic.gdx.scenes.scene2d.Group p2)
    {
        super.setParent(p2);
        if (p2 != null) {
            p2.addActor(this.paintController);
            this.paintController.setListener(new com.zyb.loveball.GamePanel$1(this));
            return;
        } else {
            return;
        }
    }

    public void start()
    {
        if (this.state == com.zyb.loveball.GamePanel$GameState.ready) {
            this.state = com.zyb.loveball.GamePanel$GameState.gaming;
        }
        return;
    }

    public void transformBody(com.badlogic.gdx.physics.box2d.Body p3, float p4, float p5, float p6)
    {
        this.bodyTransformList.put(p3, new com.badlogic.gdx.math.Vector3(p4, p5, p6));
        return;
    }

    public void updateGame(float p3)
    {
        if (this.slowMotion) {
            p3 /= 1082130432;
            if (com.zyb.loveball.GamePanel$GameTime.unActiveTime >= 1050253722) {
                this.slowMotion = 0;
            }
        }
        this.updateWorld(p3);
        this.hint.updateHint();
        this.updateState(p3);
        this.scene.updateUI(p3);
        return;
    }

    public void updateUI()
    {
        this.gameUI.update();
        if ((com.zyb.loveball.GameInfo.challenge) && (!this.paintPanel.pen.canWrite())) {
            this.gameUI.countdown(1, 5);
        }
        return;
    }

    public void updateWorldPosition(com.badlogic.gdx.math.Vector2 p2)
    {
        this.gameUI.updateWorldPosition(p2);
        return;
    }

    public void vibrate()
    {
        com.badlogic.gdx.Input v0_0 = System.currentTimeMillis();
        if ((v0_0 - this.vibrateTime) >= 200) {
            this.vibrateTime = v0_0;
            com.badlogic.gdx.Gdx.input.vibrate(100);
            return;
        } else {
            return;
        }
    }

    protected void zoomIn(float p10)
    {
        if ((com.zyb.loveball.GameInfo.type == 0) || (com.zyb.loveball.GameInfo.type != 1)) {
            com.badlogic.gdx.graphics.OrthographicCamera v0_5 = 1065353216;
        } else {
            v0_5 = 1073741824;
        }
        com.badlogic.gdx.graphics.OrthographicCamera v4_1 = (1077936128 - (v0_5 * 1077936128));
        float v6_2 = ((1084227584 - (v0_5 * 1084227584)) - (((v0_5 - 1065353216) * (this.getCamera().viewportHeight - 1092616192)) / 1073741824));
        float v2_7 = ((this.getCamera().viewportHeight * v0_5) + v6_2);
        float v1_7 = Math.max(Math.min((((this.getCamera().viewportWidth * v0_5) + v4_1) - 1069547520), this.getLastZombieBoomPosition().x), (v4_1 + 1069547520));
        float v2_10 = Math.max(Math.min((v2_7 - 1075838976), (this.getLastZombieBoomPosition().y + 1056964608)), (v6_2 + 1075838976));
        if (this.camera.zoom <= 1056964608) {
            this.cameraZoomIn = 0;
            return;
        } else {
            com.badlogic.gdx.graphics.OrthographicCamera v4_7 = this.camera;
            int v7_7 = 1045220557;
            v4_7.zoom = (v4_7.zoom - (((v0_5 - 1056964608) * p10) / 1045220557));
            this.camera.translate((((v1_7 - 1077936128) * p10) / v7_7), (((v2_10 - 1084227584) * p10) / v7_7));
            this.camera.update();
            return;
        }
    }
}
