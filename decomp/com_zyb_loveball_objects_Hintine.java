package com.zyb.loveball.objects;
public class HintLine {
    com.badlogic.gdx.graphics.g2d.NinePatch ninePatch;
    com.badlogic.gdx.utils.FloatArray vertexes;
    boolean visible;

    public HintLine()
    {
        this.vertexes = new com.badlogic.gdx.utils.FloatArray();
        com.badlogic.gdx.graphics.g2d.NinePatch v1_5 = new StringBuilder();
        v1_5.append(com.zyb.loveball.assets.Assets.instance.getGoodData(com.zyb.loveball.assets.Configuration.settingData.getPenId(), 0).getResources());
        v1_5.append("_line");
        com.badlogic.gdx.graphics.g2d.TextureAtlas$AtlasRegion v0_2 = com.zyb.loveball.assets.Assets.instance.game.findRegion(v1_5.toString());
        if (v0_2 == null) {
            v0_2 = com.zyb.loveball.assets.Assets.instance.game.findRegion("pen_lanqianbi_line");
        }
        this.ninePatch = new com.badlogic.gdx.graphics.g2d.NinePatch(v0_2, 8, 8, 0, 0);
        return;
    }

    public void draw(com.badlogic.gdx.graphics.g2d.Batch p13, float p14)
    {
        if (this.visible) {
            int v14_1 = 0;
            while (v14_1 < ((this.vertexes.size / 2) - 1)) {
                com.badlogic.gdx.graphics.g2d.Batch v2_0 = (v14_1 * 2);
                this.ninePatch.draw(p13, (this.vertexes.get(v2_0) - 1090519040), (this.vertexes.get((v2_0 + 1)) - 1090519040), 1090519040, 1090519040, 1098907648, 1098907648, 994352038, 994352038, 0);
                v14_1++;
            }
        }
        return;
    }

    public com.badlogic.gdx.utils.FloatArray getVertexes()
    {
        return this.vertexes;
    }

    public void setHintVertexes(float[] p12)
    {
        this.vertexes.clear();
        float v12_1 = com.zyb.loveball.utils.MathUtil.cubicSplineInterpolation(new com.badlogic.gdx.utils.FloatArray(p12));
        this.vertexes.add(v12_1.get(0));
        this.vertexes.add(v12_1.get(1));
        float v0_2 = 0;
        int v3_0 = 2;
        while ((v3_0 < v12_1.size) && (v12_1.size > 2)) {
            float v4_3 = (v12_1.get(v3_0) - v12_1.get((v3_0 - 2)));
            int v5_2 = (v3_0 + 1);
            float v6_1 = (v12_1.get(v5_2) - v12_1.get((v3_0 - 1)));
            float v7_6 = ((float) Math.sqrt(((double) ((v4_3 * v4_3) + (v6_1 * v6_1)))));
            v0_2 += v7_6;
            while (v0_2 >= 1036831949) {
                v0_2 -= 1036831949;
                com.badlogic.gdx.utils.FloatArray v9_2 = (v12_1.get(v3_0) - ((v4_3 / v7_6) * v0_2));
                float v8_3 = (v12_1.get(v5_2) - ((v6_1 / v7_6) * v0_2));
                this.vertexes.add(v9_2);
                this.vertexes.add(v8_3);
            }
            v3_0 += 2;
        }
        this.vertexes.add(v12_1.get((v12_1.size - 2)));
        this.vertexes.add(v12_1.get((v12_1.size - 1)));
        return;
    }

    public void setVisible(boolean p1)
    {
        this.visible = p1;
        return;
    }
}
