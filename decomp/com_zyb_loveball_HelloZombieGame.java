package com.zyb.loveball;
public class HelloZombieGame extends com.badlogic.gdx.Game {
    private static com.badlogic.gdx.graphics.g2d.Batch batch;
    private static org.freyja.libgdx.cocostudio.ui.CocoStudioUIEditor cocoStudioUIEditor;
    private static com.badlogic.gdx.graphics.glutils.FrameBuffer frameBuffer;
    public static com.zyb.loveball.utils.ImageRelate imageUtil;
    private static com.badlogic.gdx.InputMultiplexer inputMultiplexer;
    private static com.badlogic.gdx.utils.Json json;
    public static com.zyb.loveball.LauncherListener launcherListener;
    private static com.badlogic.gdx.graphics.glutils.ShapeRenderer shapeRenderer;
    private static com.esotericsoftware.spine.SkeletonBinary skeletonBinary;
    private static com.esotericsoftware.spine.SkeletonJson skeletonJson;
    private static com.esotericsoftware.spine.SkeletonRenderer skeletonRenderer;
    private static com.badlogic.gdx.utils.viewport.Viewport viewport;
    private boolean autoPauseInput;
    private int pendingActionState;
    private Class preScreen;

    public HelloZombieGame(com.zyb.loveball.LauncherListener p2)
    {
        this.autoPauseInput = 0;
        com.zyb.loveball.HelloZombieGame.launcherListener = p2;
        return;
    }

    static synthetic com.badlogic.gdx.InputMultiplexer access$000()
    {
        return com.zyb.loveball.HelloZombieGame.inputMultiplexer;
    }

    public static void addInputProcessor(com.badlogic.gdx.InputProcessor p1)
    {
        com.zyb.loveball.HelloZombieGame.inputMultiplexer.addProcessor(p1);
        return;
    }

    public static void clearInputProcessor()
    {
        com.badlogic.gdx.Gdx.app.postRunnable(new com.zyb.loveball.HelloZombieGame$1());
        return;
    }

    public static com.badlogic.gdx.graphics.g2d.Batch getBatch()
    {
        if (com.zyb.loveball.HelloZombieGame.batch == null) {
            com.zyb.loveball.HelloZombieGame.batch = new com.badlogic.gdx.graphics.g2d.CpuPolygonSpriteBatch();
        }
        return com.zyb.loveball.HelloZombieGame.batch;
    }

    public static org.freyja.libgdx.cocostudio.ui.CocoStudioUIEditor getCocoStudioUIEditor()
    {
        if (com.zyb.loveball.HelloZombieGame.cocoStudioUIEditor == null) {
            String v0_4 = new java.util.HashSet();
            v0_4.add(com.zyb.loveball.assets.Assets.instance.ui);
            v0_4.add(com.zyb.loveball.assets.Assets.instance.game);
            java.util.HashMap v1_1 = new java.util.HashMap();
            org.freyja.libgdx.cocostudio.ui.CocoStudioUIEditor v2_0 = 0;
            while (v2_0 < com.zyb.loveball.assets.Assets.instance.fonts.length) {
                int v3_5 = new StringBuilder("font/");
                v3_5.append(com.zyb.loveball.assets.Assets.FONT_NAME[v2_0]);
                v1_1.put(v3_5.toString(), com.zyb.loveball.assets.Assets.instance.fonts[v2_0]);
                v2_0++;
            }
            org.freyja.libgdx.cocostudio.ui.CocoStudioUIEditor v2_2 = new org.freyja.libgdx.cocostudio.ui.CocoStudioUIEditor(0, v1_1, 0, v0_4);
            com.zyb.loveball.HelloZombieGame.cocoStudioUIEditor = v2_2;
            v2_2.setDirName("ui/");
        }
        return com.zyb.loveball.HelloZombieGame.cocoStudioUIEditor;
    }

    public static com.badlogic.gdx.graphics.glutils.FrameBuffer getFrameBuffer()
    {
        if (!com.zyb.loveball.assets.Configuration.poor) {
            if (com.zyb.loveball.HelloZombieGame.frameBuffer == null) {
                com.zyb.loveball.utils.Log.log("HelloZombie", "getFrameBuffer()---> new frame buffer");
                com.zyb.loveball.HelloZombieGame.frameBuffer = new com.badlogic.gdx.graphics.glutils.FrameBuffer(com.badlogic.gdx.graphics.Pixmap$Format.RGBA8888, com.zyb.loveball.assets.Configuration.width, com.zyb.loveball.assets.Configuration.height, 0);
            }
            return com.zyb.loveball.HelloZombieGame.frameBuffer;
        } else {
            return 0;
        }
    }

    public static com.badlogic.gdx.utils.Json getJson()
    {
        if (com.zyb.loveball.HelloZombieGame.json == null) {
            com.zyb.loveball.HelloZombieGame.json = new com.badlogic.gdx.utils.Json();
        }
        return com.zyb.loveball.HelloZombieGame.json;
    }

    public static com.badlogic.gdx.graphics.glutils.ShapeRenderer getShapeRenderer()
    {
        if (com.zyb.loveball.HelloZombieGame.shapeRenderer == null) {
            com.badlogic.gdx.graphics.glutils.ShapeRenderer v0_4 = new com.badlogic.gdx.graphics.glutils.ShapeRenderer();
            com.zyb.loveball.HelloZombieGame.shapeRenderer = v0_4;
            v0_4.setAutoShapeType(1);
            com.zyb.loveball.HelloZombieGame.shapeRenderer.setColor(com.badlogic.gdx.graphics.Color.BLACK);
            com.zyb.loveball.HelloZombieGame.shapeRenderer.setAutoShapeType(1);
        }
        return com.zyb.loveball.HelloZombieGame.shapeRenderer;
    }

    public static com.esotericsoftware.spine.SkeletonBinary getSkeletonBinary()
    {
        if (com.zyb.loveball.HelloZombieGame.skeletonBinary == null) {
            com.zyb.loveball.HelloZombieGame.skeletonBinary = new com.esotericsoftware.spine.SkeletonBinary(new com.zyb.loveball.spine.MAtlasAttachmentLoader(com.zyb.loveball.assets.Assets.instance.animation));
        }
        return com.zyb.loveball.HelloZombieGame.skeletonBinary;
    }

    public static com.esotericsoftware.spine.SkeletonJson getSkeletonJson()
    {
        if (com.zyb.loveball.HelloZombieGame.skeletonJson == null) {
            com.zyb.loveball.HelloZombieGame.skeletonJson = new com.esotericsoftware.spine.SkeletonJson(new com.zyb.loveball.spine.MAtlasAttachmentLoader(com.zyb.loveball.assets.Assets.instance.animation));
        }
        return com.zyb.loveball.HelloZombieGame.skeletonJson;
    }

    public static com.esotericsoftware.spine.SkeletonRenderer getSkeletonRenderer()
    {
        if (com.zyb.loveball.HelloZombieGame.skeletonRenderer == null) {
            com.zyb.loveball.HelloZombieGame.skeletonRenderer = new com.esotericsoftware.spine.SkeletonRenderer();
        }
        return com.zyb.loveball.HelloZombieGame.skeletonRenderer;
    }

    public static com.badlogic.gdx.utils.viewport.Viewport getViewport()
    {
        return com.zyb.loveball.HelloZombieGame.viewport;
    }

    public static void pauseInputProcessor()
    {
        com.badlogic.gdx.Gdx.input.setInputProcessor(0);
        return;
    }

    public static void resumeInputProcessor()
    {
        com.badlogic.gdx.Gdx.input.setInputProcessor(com.zyb.loveball.HelloZombieGame.inputMultiplexer);
        return;
    }

    public void create()
    {
        com.zyb.loveball.assets.Configuration.prepare();
        com.zyb.loveball.audio.AudioProcess.prepare();
        com.zyb.loveball.GameInfo.init();
        com.zyb.loveball.assets.Assets.prepare();
        com.zyb.loveball.HelloZombieGame.inputMultiplexer = new com.badlogic.gdx.InputMultiplexer();
        if ((((float) com.badlogic.gdx.Gdx.graphics.getWidth()) / ((float) com.badlogic.gdx.Gdx.graphics.getHeight())) <= 1058642330) {
            com.zyb.loveball.HelloZombieGame.viewport = new com.badlogic.gdx.utils.viewport.ExtendViewport(1139802112, 1145569280, 1139802112, 1151500288);
        } else {
            com.zyb.loveball.HelloZombieGame.viewport = new com.badlogic.gdx.utils.viewport.StretchViewport(1139802112, 1145569280);
        }
        com.zyb.loveball.HelloZombieGame.viewport.update(com.badlogic.gdx.Gdx.graphics.getWidth(), (com.badlogic.gdx.Gdx.graphics.getHeight() - com.zyb.loveball.assets.Configuration.safeAreaTop));
        this.setScreen(new com.zyb.loveball.screens.LoadScreen(this));
        com.badlogic.gdx.Gdx.input.setCatchBackKey(1);
        this.update();
        com.zyb.loveball.assets.Configuration.width = ((int) com.zyb.loveball.HelloZombieGame.viewport.getWorldWidth());
        com.zyb.loveball.assets.Configuration.height = ((int) com.zyb.loveball.HelloZombieGame.viewport.getWorldHeight());
        return;
    }

    public void dispose()
    {
        com.zyb.loveball.utils.Log.log("HelloZombieGame", "dispose()");
        com.badlogic.gdx.Screen v0_5 = com.zyb.loveball.HelloZombieGame.batch;
        if (v0_5 != null) {
            v0_5.dispose();
            com.zyb.loveball.HelloZombieGame.batch = 0;
        }
        com.badlogic.gdx.Screen v0_6 = com.zyb.loveball.HelloZombieGame.shapeRenderer;
        if (v0_6 != null) {
            v0_6.dispose();
            com.zyb.loveball.HelloZombieGame.shapeRenderer = 0;
        }
        com.badlogic.gdx.Screen v0_1 = com.zyb.loveball.HelloZombieGame.frameBuffer;
        if (v0_1 != null) {
            v0_1.dispose();
            com.zyb.loveball.HelloZombieGame.frameBuffer = 0;
        }
        com.zyb.loveball.HelloZombieGame.skeletonJson = 0;
        com.badlogic.gdx.Screen v0_2 = com.zyb.loveball.HelloZombieGame.shapeRenderer;
        if (v0_2 != null) {
            v0_2.dispose();
            com.zyb.loveball.HelloZombieGame.shapeRenderer = 0;
        }
        if (this.screen != null) {
            this.screen.dispose();
        }
        return;
    }

    public int getPendingActionState()
    {
        return this.pendingActionState;
    }

    public Class getPreScreen()
    {
        return this.preScreen;
    }

    public void handlePendingAction(boolean p4)
    {
        try {
            StringBuilder v2_1 = new StringBuilder("handlePendingAction()----> pendingAction : ");
            v2_1.append(((com.zyb.loveball.screens.BaseScreen) this.screen).getPendingAction());
            v2_1.append("  done : ");
            v2_1.append(p4);
            com.zyb.loveball.utils.Log.log("HelloZombieGame", v2_1.toString());
        } catch (com.badlogic.gdx.Application v4_3) {
            v4_3.printStackTrace();
            return;
        }
        if (p4 == null) {
            this.pendingActionState = -1;
        } else {
            this.pendingActionState = 1;
        }
        com.badlogic.gdx.Gdx.app.postRunnable(new com.zyb.loveball.HelloZombieGame$2(this));
        return;
    }

    public void pause()
    {
        com.zyb.loveball.utils.Log.log("HelloZombieGame", "pause()");
        super.pause();
        int v0_5 = com.zyb.loveball.HelloZombieGame.frameBuffer;
        if (v0_5 != 0) {
            v0_5.dispose();
            com.zyb.loveball.HelloZombieGame.frameBuffer = 0;
        }
        com.zyb.loveball.assets.Configuration.saveData();
        if (com.badlogic.gdx.Gdx.input.getInputProcessor() == null) {
            this.autoPauseInput = 0;
            return;
        } else {
            com.zyb.loveball.HelloZombieGame.pauseInputProcessor();
            this.autoPauseInput = 1;
            return;
        }
    }

    public void render()
    {
        com.badlogic.gdx.Gdx.gl.glClearColor(0, 0, 0, 1065353216);
        if (!com.zyb.loveball.assets.Configuration.poor) {
            int v1_2;
            if (!com.badlogic.gdx.Gdx.graphics.getBufferFormat().coverageSampling) {
                v1_2 = 0;
            } else {
                v1_2 = 32768;
            }
            com.badlogic.gdx.Gdx.gl.glClear((v1_2 | 16640));
        } else {
            com.badlogic.gdx.Gdx.gl.glClear(16384);
        }
        super.render();
        com.zyb.loveball.audio.AudioProcess.update();
        com.zyb.loveball.assets.Configuration.full_screen_time = (com.zyb.loveball.assets.Configuration.full_screen_time + com.badlogic.gdx.Gdx.graphics.getDeltaTime());
        return;
    }

    public void resize(int p3, int p4)
    {
        super.resize(p3, p4);
        com.zyb.loveball.HelloZombieGame.viewport.update(com.badlogic.gdx.Gdx.graphics.getWidth(), (com.badlogic.gdx.Gdx.graphics.getHeight() - com.zyb.loveball.assets.Configuration.safeAreaTop));
        com.zyb.loveball.assets.Configuration.width = ((int) com.zyb.loveball.HelloZombieGame.viewport.getWorldWidth());
        com.zyb.loveball.assets.Configuration.height = ((int) com.zyb.loveball.HelloZombieGame.viewport.getWorldHeight());
        return;
    }

    public void resume()
    {
        super.resume();
        if (this.autoPauseInput) {
            com.zyb.loveball.HelloZombieGame.resumeInputProcessor();
        }
        return;
    }

    public void setPendingActionState(int p1)
    {
        this.pendingActionState = p1;
        return;
    }

    public void setScreen(com.badlogic.gdx.Screen p2)
    {
        if (this.getScreen() != null) {
            this.preScreen = this.getScreen().getClass();
        }
        super.setScreen(p2);
        com.zyb.loveball.assets.Configuration.saveData();
        this.update();
        return;
    }

    public void unityAdReady(boolean p2)
    {
        if (p2 != null) {
            com.zyb.loveball.utils.FlurryUtils.Ads_Reward("Ready");
        }
        com.zyb.loveball.assets.Configuration.videoAdReady = p2;
        com.badlogic.gdx.Gdx.app.postRunnable(new com.zyb.loveball.HelloZombieGame$3(this));
        return;
    }

    public void update()
    {
        com.zyb.loveball.assets.Configuration.videoAdReady = com.zyb.loveball.HelloZombieGame.launcherListener.isVideoAdReady();
        com.zyb.loveball.screens.BaseScreen v0_2 = this.getScreen();
        if (v0_2 != null) {
            ((com.zyb.loveball.screens.BaseScreen) v0_2).update();
        }
        return;
    }
}
