package com.zyb.loveball.assets;
public class Assets {
    public static String[] FONT_NAME;
    public static com.zyb.loveball.assets.Assets instance;
    public com.badlogic.gdx.graphics.g2d.TextureAtlas animation;
    public com.badlogic.gdx.assets.AssetManager assetManager;
    public com.badlogic.gdx.assets.AssetManager assetManagerLocal;
    public com.zyb.loveball.loader.ChapterDataLoader$ChaptersData chaptersData;
    public com.badlogic.gdx.graphics.g2d.BitmapFont[] fonts;
    public com.badlogic.gdx.graphics.g2d.TextureAtlas game;
    private com.zyb.loveball.loader.GoodDataLoader$GoodsData goodsData;
    public com.zyb.loveball.loader.LevelDataLoader$LevelsData levelsData;
    public String prefix;
    public com.badlogic.gdx.graphics.g2d.TextureAtlas ui;

    static Assets()
    {
        com.zyb.loveball.assets.Assets.FONT_NAME = new String[] {"comic.fnt", "comicbd.fnt"});
        return;
    }

    private Assets()
    {
        com.badlogic.gdx.assets.AssetManager v0_6 = new com.badlogic.gdx.graphics.g2d.BitmapFont[com.zyb.loveball.assets.Assets.FONT_NAME.length];
        this.fonts = v0_6;
        this.prefix = "image/";
        if (com.badlogic.gdx.Gdx.app.getType() != com.badlogic.gdx.Application$ApplicationType.Android) {
            this.prefix = "desktop/";
        }
        com.badlogic.gdx.assets.AssetManager v0_3 = new com.badlogic.gdx.assets.AssetManager();
        this.assetManager = v0_3;
        v0_3.setLoader(com.zyb.loveball.loader.ChapterDataLoader$ChaptersData, new com.zyb.loveball.loader.ChapterDataLoader(this.assetManager.getFileHandleResolver()));
        this.assetManager.setLoader(com.zyb.loveball.loader.LevelDataLoader$LevelsData, new com.zyb.loveball.loader.LevelDataLoader(this.assetManager.getFileHandleResolver()));
        this.assetManager.setLoader(org.freyja.libgdx.cocostudio.ui.model.CCExport, new com.zyb.loveball.loader.CocosUILoader(this.assetManager.getFileHandleResolver()));
        this.assetManager.setLoader(com.zyb.loveball.loader.GoodDataLoader$GoodsData, new com.zyb.loveball.loader.GoodDataLoader(this.assetManager.getFileHandleResolver()));
        this.assetManagerLocal = new com.badlogic.gdx.assets.AssetManager(new com.badlogic.gdx.assets.loaders.resolvers.LocalFileHandleResolver());
        return;
    }

    public static void dispose()
    {
        com.zyb.loveball.utils.Log.log("Assets", "dispose");
        return;
    }

    private void init()
    {
        if (com.zyb.loveball.assets.Configuration.poor) {
            this.assetManager.setLoader(com.badlogic.gdx.graphics.Texture, new com.zyb.loveball.loader.texture.MiniTextureLoader(this.assetManager.getFileHandleResolver()));
            this.assetManagerLocal.setLoader(com.badlogic.gdx.graphics.Texture, new com.zyb.loveball.loader.texture.MiniTextureLoader(this.assetManagerLocal.getFileHandleResolver()));
            this.assetManager.setLoader(com.badlogic.gdx.graphics.g2d.TextureAtlas, new com.zyb.loveball.loader.texture.MiniTextureAtlasLoader(this.assetManager.getFileHandleResolver()));
            this.assetManagerLocal.setLoader(com.badlogic.gdx.graphics.g2d.TextureAtlas, new com.zyb.loveball.loader.texture.MiniTextureAtlasLoader(this.assetManagerLocal.getFileHandleResolver()));
        }
        return;
    }

    private void loadData()
    {
        this.loadWorldConfig();
        this.assetManager.load("data/chapter.csv", com.zyb.loveball.loader.ChapterDataLoader$ChaptersData);
        this.assetManager.load("data/normal_stage.csv", com.zyb.loveball.loader.LevelDataLoader$LevelsData);
        this.assetManager.load("data/skin.csv", com.zyb.loveball.loader.GoodDataLoader$GoodsData);
        return;
    }

    private void loadScenes()
    {
        this.assetManager.load("ui/game.json", org.freyja.libgdx.cocostudio.ui.model.CCExport);
        this.assetManager.load("ui/chapter.json", org.freyja.libgdx.cocostudio.ui.model.CCExport);
        this.assetManager.load("ui/level.json", org.freyja.libgdx.cocostudio.ui.model.CCExport);
        this.assetManager.load("ui/menu.json", org.freyja.libgdx.cocostudio.ui.model.CCExport);
        this.assetManager.load("ui/challenge.json", org.freyja.libgdx.cocostudio.ui.model.CCExport);
        this.assetManager.load("ui/store.json", org.freyja.libgdx.cocostudio.ui.model.CCExport);
        return;
    }

    private void loadWorldConfig()
    {
        Exception v0_2 = new com.zyb.loveball.utils.CsvReader(com.badlogic.gdx.Gdx.files.internal("data/world_config.csv").read(), java.nio.charset.Charset.defaultCharset());
        try {
            v0_2.skipLine();
            v0_2.readHeaders();
        } catch (Exception v0_1) {
            v0_1.printStackTrace();
            return;
        }
        while (v0_2.readRecord()) {
            com.zyb.loveball.constants.Constant$BaseAttribute v1_3 = v0_2.get("id");
            if (v1_3 != null) {
                if (!v1_3.equals("")) {
                    com.zyb.loveball.constants.Constant$BaseAttribute v1_5;
                    switch (v1_3.hashCode()) {
                        case -1237460601:
                            if (!v1_3.equals("ground")) {
                                v1_5 = -1;
                            } else {
                                v1_5 = 3;
                            }
                        case -906216778:
                            if (!v1_3.equals("seesaw")) {
                            } else {
                                v1_5 = 5;
                            }
                            break;
                        case -696355290:
                            if (!v1_3.equals("zombie")) {
                            } else {
                                v1_5 = 1;
                            }
                            break;
                        case 3016191:
                            if (!v1_3.equals("ball")) {
                            } else {
                                v1_5 = 0;
                            }
                            break;
                        case 3321844:
                            if (!v1_3.equals("line")) {
                            } else {
                                v1_5 = 2;
                            }
                            break;
                        case 325667647:
                            if (!v1_3.equals("dynamic_object")) {
                            } else {
                                v1_5 = 4;
                            }
                            break;
                        default:
                    }
                    if (v1_5 == null) {
                        this.parseAttribute(v0_2, com.zyb.loveball.constants.Constant.ball);
                    } else {
                        if (v1_5 == 1) {
                            this.parseAttribute(v0_2, com.zyb.loveball.constants.Constant.zombie);
                        } else {
                            if (v1_5 == 2) {
                                this.parseAttribute(v0_2, com.zyb.loveball.constants.Constant.line);
                            } else {
                                if (v1_5 == 3) {
                                    this.parseAttribute(v0_2, com.zyb.loveball.constants.Constant.ground);
                                } else {
                                    if (v1_5 == 4) {
                                        this.parseAttribute(v0_2, com.zyb.loveball.constants.Constant.dynamic_object);
                                    } else {
                                        if (v1_5 == 5) {
                                            this.parseAttribute(v0_2, com.zyb.loveball.constants.Constant.seesaw);
                                        } else {
                                        }
                                    }
                                }
                            }
                        }
                    }
                } else {
                }
            }
        }
        return;
    }

    private void parseAttribute(com.zyb.loveball.utils.CsvReader p4, com.zyb.loveball.constants.Constant$BaseAttribute p5)
    {
        try {
            boolean v0_4 = p4.get("density");
        } catch (float v4_2) {
            v4_2.printStackTrace();
            return;
        }
        if ((v0_4) && (!v0_4.equals(""))) {
            p5.density = Float.parseFloat(v0_4);
        }
        boolean v0_2 = p4.get("restitution");
        if ((v0_2) && (!v0_2.equals(""))) {
            p5.restitution = Float.parseFloat(v0_2);
        }
        float v4_1 = p4.get("friction");
        if ((v4_1 == 0) || (v4_1.equals(""))) {
            return;
        } else {
            p5.friction = Float.parseFloat(v4_1);
            return;
        }
    }

    public static void prepare()
    {
        void v0_1 = new com.zyb.loveball.assets.Assets();
        com.zyb.loveball.assets.Assets.instance = v0_1;
        v0_1.init();
        return;
    }

    public com.zyb.loveball.assets.GoodData getGoodData(int p2, int p3)
    {
        if (p3 != 1) {
            if (p3 == 2) {
                p2 += 1000;
            }
        } else {
            p2 += 100;
        }
        return ((com.zyb.loveball.assets.GoodData) this.goodsData.get(Integer.valueOf(p2)));
    }

    public int getGoodsNum(int p2)
    {
        if (p2 != 0) {
            if (p2 != 1) {
                if (p2 != 2) {
                    return 0;
                } else {
                    return this.goodsData.zombieNum;
                }
            } else {
                return this.goodsData.ballNum;
            }
        } else {
            return this.goodsData.penNum;
        }
    }

    public void load()
    {
        int v0_0 = this.assetManager;
        com.badlogic.gdx.assets.AssetManager v1_4 = new StringBuilder();
        v1_4.append(this.prefix);
        v1_4.append("game_.atlas");
        v0_0.load(v1_4.toString(), com.badlogic.gdx.graphics.g2d.TextureAtlas);
        int v0_1 = this.assetManager;
        com.badlogic.gdx.assets.AssetManager v1_2 = new StringBuilder();
        v1_2.append(this.prefix);
        v1_2.append("ui_.atlas");
        v0_1.load(v1_2.toString(), com.badlogic.gdx.graphics.g2d.TextureAtlas);
        int v0_2 = this.assetManager;
        com.badlogic.gdx.assets.AssetManager v1_6 = new StringBuilder();
        v1_6.append(this.prefix);
        v1_6.append("animation_.atlas");
        v0_2.load(v1_6.toString(), com.badlogic.gdx.graphics.g2d.TextureAtlas);
        this.loadScenes();
        this.loadData();
        this.loadChaptersAtlas();
        int v0_3 = 0;
        while (v0_3 < this.fonts.length) {
            com.badlogic.gdx.assets.AssetManager v1_10 = this.assetManager;
            String v2_8 = new StringBuilder("font/");
            v2_8.append(com.zyb.loveball.assets.Assets.FONT_NAME[v0_3]);
            v1_10.load(v2_8.toString(), com.badlogic.gdx.graphics.g2d.BitmapFont);
            v0_3++;
        }
        return;
    }

    public void loadChaptersAtlas()
    {
        com.badlogic.gdx.assets.AssetManager v0_0 = this.assetManager;
        String v1_4 = new StringBuilder();
        v1_4.append(this.prefix);
        v1_4.append("chapters_.atlas");
        if (!v0_0.isLoaded(v1_4.toString())) {
            com.badlogic.gdx.assets.AssetManager v0_2 = this.assetManager;
            String v1_2 = new StringBuilder();
            v1_2.append(this.prefix);
            v1_2.append("chapters_.atlas");
            v0_2.load(v1_2.toString(), com.badlogic.gdx.graphics.g2d.TextureAtlas);
            return;
        } else {
            return;
        }
    }

    public void loadFinish()
    {
        com.zyb.loveball.loader.GoodDataLoader$GoodsData v0_0 = this.assetManager;
        String v1_3 = new StringBuilder();
        v1_3.append(this.prefix);
        v1_3.append("game_.atlas");
        this.game = ((com.badlogic.gdx.graphics.g2d.TextureAtlas) v0_0.get(v1_3.toString(), com.badlogic.gdx.graphics.g2d.TextureAtlas));
        com.zyb.loveball.loader.GoodDataLoader$GoodsData v0_3 = this.assetManager;
        String v1_2 = new StringBuilder();
        v1_2.append(this.prefix);
        v1_2.append("ui_.atlas");
        this.ui = ((com.badlogic.gdx.graphics.g2d.TextureAtlas) v0_3.get(v1_2.toString(), com.badlogic.gdx.graphics.g2d.TextureAtlas));
        com.zyb.loveball.loader.GoodDataLoader$GoodsData v0_6 = this.assetManager;
        String v1_6 = new StringBuilder();
        v1_6.append(this.prefix);
        v1_6.append("animation_.atlas");
        this.animation = ((com.badlogic.gdx.graphics.g2d.TextureAtlas) v0_6.get(v1_6.toString(), com.badlogic.gdx.graphics.g2d.TextureAtlas));
        com.zyb.loveball.loader.GoodDataLoader$GoodsData v0_9 = 0;
        while(true) {
            String v1_8 = this.fonts;
            if (v0_9 >= v1_8.length) {
                break;
            }
            Class v2_12 = this.assetManager;
            String v3_1 = new StringBuilder("font/");
            v3_1.append(com.zyb.loveball.assets.Assets.FONT_NAME[v0_9]);
            v1_8[v0_9] = ((com.badlogic.gdx.graphics.g2d.BitmapFont) v2_12.get(v3_1.toString()));
            v0_9++;
        }
        this.levelsData = ((com.zyb.loveball.loader.LevelDataLoader$LevelsData) com.zyb.loveball.assets.Assets.instance.assetManager.get("data/normal_stage.csv", com.zyb.loveball.loader.LevelDataLoader$LevelsData));
        this.chaptersData = ((com.zyb.loveball.loader.ChapterDataLoader$ChaptersData) com.zyb.loveball.assets.Assets.instance.assetManager.get("data/chapter.csv", com.zyb.loveball.loader.ChapterDataLoader$ChaptersData));
        this.goodsData = ((com.zyb.loveball.loader.GoodDataLoader$GoodsData) com.zyb.loveball.assets.Assets.instance.assetManager.get("data/skin.csv", com.zyb.loveball.loader.GoodDataLoader$GoodsData));
        return;
    }

    public void loadLevelAtlas(int p4)
    {
        com.badlogic.gdx.assets.AssetManager v0 = this.assetManager;
        Class v1_2 = new StringBuilder();
        v1_2.append(this.prefix);
        v1_2.append("chapter_");
        v1_2.append(p4);
        v1_2.append("_.atlas");
        v0.load(v1_2.toString(), com.badlogic.gdx.graphics.g2d.TextureAtlas);
        return;
    }

    public void unloadChaptersAtlas()
    {
        com.badlogic.gdx.assets.AssetManager v0_0 = this.assetManager;
        String v1_4 = new StringBuilder();
        v1_4.append(this.prefix);
        v1_4.append("chapters_.atlas");
        if (v0_0.isLoaded(v1_4.toString())) {
            com.badlogic.gdx.assets.AssetManager v0_2 = this.assetManager;
            String v1_2 = new StringBuilder();
            v1_2.append(this.prefix);
            v1_2.append("chapters_.atlas");
            v0_2.unload(v1_2.toString());
        }
        return;
    }

    public void unloadLevelAtlas(int p6)
    {
        com.badlogic.gdx.assets.AssetManager v0_0 = this.assetManager;
        StringBuilder v1_4 = new StringBuilder();
        v1_4.append(this.prefix);
        v1_4.append("chapter_");
        v1_4.append(p6);
        v1_4.append("_.atlas");
        if (v0_0.isLoaded(v1_4.toString())) {
            com.badlogic.gdx.assets.AssetManager v0_2 = this.assetManager;
            StringBuilder v1_3 = new StringBuilder();
            v1_3.append(this.prefix);
            v1_3.append("chapter_");
            v1_3.append(p6);
            v1_3.append("_.atlas");
            v0_2.unload(v1_3.toString());
        }
        return;
    }
}
