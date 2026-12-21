package com.zyb.loveball.objects;
public class Hint {
    private float courseHandVel;
    private float[] currentVertexes;
    private float handHeight;
    private com.badlogic.gdx.graphics.g2d.TextureRegion handRegion;
    private float handWidth;
    private float handX;
    private float handY;
    private int hintIndex;
    float hintLength;
    com.zyb.loveball.objects.HintLine hintLine;
    com.badlogic.gdx.utils.Array hints;
    float leftBottomX;
    float leftBottomY;
    private float leftLength;
    private int pickPoint;
    private float pickPointLength;
    float rightTopX;
    float rightTopY;
    private boolean showHint;
    private boolean showLineHand;
    private boolean useHint;

    public Hint()
    {
        this.pickPoint = 0;
        this.pickPointLength = 0;
        this.leftLength = 0;
        this.courseHandVel = 1008981770;
        this.initHintData();
        if (com.zyb.loveball.GameInfo.levelData.isShowHint()) {
            this.showLineHand = 1;
        }
        this.useHint = 0;
        return;
    }

    private float calculateHintLength(float[] p6)
    {
        float v0 = 0;
        int v1_0 = 0;
        while ((v1_0 < (p6.length - 2)) && (p6.length >= 4)) {
            int v2_3 = (v1_0 + 2);
            v0 += (((float) Math.sqrt(((double) ((Math.abs((p6[v2_3] - p6[v1_0])) * Math.abs((p6[v2_3] - p6[v1_0]))) + (Math.abs((p6[(v1_0 + 3)] - p6[(v1_0 + 1)])) * Math.abs((p6[(v1_0 + 3)] - p6[(v1_0 + 1)]))))))) * 1092616192);
            v1_0 = v2_3;
        }
        return v0;
    }

    private float[] getCurrentVertexes()
    {
        com.badlogic.gdx.utils.Array v0_2 = this.hints.get(this.hintIndex);
        if (!(v0_2 instanceof float[])) {
            com.badlogic.gdx.utils.Array v0_3 = ((com.badlogic.gdx.utils.Array) v0_2);
            float[] v1_3 = new float[v0_3.size];
            int v2 = 0;
            while (v2 < v0_3.size) {
                v1_3[v2] = ((Float) v0_3.get(v2)).floatValue();
                v2++;
            }
            return v1_3;
        } else {
            return ((float[]) v0_2);
        }
    }

    private void initBounds()
    {
        if (this.currentVertexes != null) {
            this.leftBottomX = 1086324736;
            this.leftBottomY = 1092616192;
            this.rightTopX = 0;
            this.rightTopY = 0;
            int v0_5 = 0;
            while(true) {
                float v1_0 = this.currentVertexes;
                if (v0_5 >= v1_0.length) {
                    break;
                }
                float v2_1 = v1_0[v0_5];
                float v1_1 = v1_0[(v0_5 + 1)];
                if (v2_1 < this.leftBottomX) {
                    this.leftBottomX = v2_1;
                }
                if (v2_1 > this.rightTopX) {
                    this.rightTopX = v2_1;
                }
                if (v1_1 < this.leftBottomY) {
                    this.leftBottomY = v1_1;
                }
                if (v1_1 > this.rightTopY) {
                    this.rightTopY = v1_1;
                }
                float v1_2 = this.rightTopX;
                float v2_6 = this.leftBottomX;
                if ((v1_2 - v2_6) < 1056964608) {
                    float v1_3 = (v1_2 + ((1056964608 - (v1_2 - v2_6)) / 1073741824));
                    this.rightTopX = v1_3;
                    this.leftBottomX = (v2_6 - ((1056964608 - (v1_3 - v2_6)) / 1073741824));
                }
                float v1_7 = this.rightTopY;
                float v2_8 = this.leftBottomY;
                if ((v1_7 - v2_8) < 1056964608) {
                    float v1_8 = (v1_7 + ((1056964608 - (v1_7 - v2_8)) / 1073741824));
                    this.rightTopY = v1_8;
                    this.leftBottomY = (v2_8 - ((1056964608 - (v1_8 - v2_8)) / 1073741824));
                }
                v0_5 += 2;
            }
            if (this.showLineHand) {
                this.resetHand();
            }
        }
        return;
    }

    private void initHintData()
    {
        Exception v1_6 = new StringBuilder("data/chapter/level_hint");
        v1_6.append(com.zyb.loveball.GameInfo.levelFileName);
        v1_6.append(".json");
        com.badlogic.gdx.utils.Array v0_1 = com.badlogic.gdx.Gdx.files.internal(v1_6.toString());
        if (v0_1.exists()) {
            try {
                this.hints = ((com.badlogic.gdx.utils.Array) com.zyb.loveball.HelloZombieGame.getJson().fromJson(com.zyb.loveball.assets.HintData, v0_1.readString()));
                this.initHintLength();
            } catch (Exception v1_5) {
                v1_5.printStackTrace();
                v0_1.delete();
            }
        }
        if (this.hints == null) {
            this.hints = new com.badlogic.gdx.utils.Array();
        }
        return;
    }

    private void initHintLength()
    {
        java.util.Iterator v0_1 = this.hints.iterator();
        while (v0_1.hasNext()) {
            float v1_1;
            float v1_4 = v0_1.next();
            if (!(v1_4 instanceof float[])) {
                float v1_0 = ((com.badlogic.gdx.utils.Array) v1_4);
                float v2_1 = new float[v1_0.size];
                int v3 = 0;
                while (v3 < v1_0.size) {
                    v2_1[v3] = ((Float) v1_0.get(v3)).floatValue();
                    v3++;
                }
                v1_1 = v2_1;
            } else {
                v1_1 = ((float[]) v1_4);
            }
            this.hintLength = (this.hintLength + this.calculateHintLength(v1_1));
        }
        return;
    }

    private void resetHand()
    {
        this.pickPoint = 0;
        this.pickPointLength = 0;
        this.courseHandVel = ((this.calculateHintLength(this.currentVertexes) * 973279855) + 1007908028);
        return;
    }

    private void showHand()
    {
        this.handRegion = com.zyb.loveball.assets.Assets.instance.animation.findRegion("shou2");
        float v0_11 = this.currentVertexes;
        this.pickPointLength = com.zyb.loveball.utils.MathUtil.length(v0_11[0], v0_11[1], v0_11[2], v0_11[3]);
        this.handWidth = ((float) this.handRegion.getRegionWidth());
        this.handHeight = ((float) this.handRegion.getRegionHeight());
        return;
    }

    private void writeHint()
    {
        String v1_3 = new StringBuilder("data/chapter/level_hint");
        v1_3.append(com.zyb.loveball.GameInfo.levelFileName);
        v1_3.append(".json");
        try {
            com.badlogic.gdx.Gdx.files.local(v1_3.toString()).writeString(com.zyb.loveball.HelloZombieGame.getJson().toJson(this.hints), 0);
            return;
        } catch (Exception v0_2) {
            v0_2.printStackTrace();
            return;
        }
    }

    public void addHint(com.badlogic.gdx.utils.FloatArray p2)
    {
        this.hints.add(p2.toArray());
        this.writeHint();
        return;
    }

    public void clearHint()
    {
        this.hints.clear();
        this.writeHint();
        return;
    }

    public void draw(com.badlogic.gdx.graphics.g2d.Batch p13)
    {
        if (this.showHint) {
            float v0_2 = this.hintLine;
            if (v0_2 != 0) {
                v0_2.draw(p13, 1065353216);
            }
        }
        if (this.showLineHand) {
            float v6 = this.handHeight;
            p13.draw(this.handRegion, this.handX, (this.handY - v6), 0, v6, this.handWidth, v6, 998803593, 998803593, 0);
        }
        return;
    }

    public float getHintLength()
    {
        return this.hintLength;
    }

    public com.zyb.loveball.objects.HintLine getHintLine()
    {
        return this.hintLine;
    }

    public void hint()
    {
        this.useHint = 1;
        this.showHint = 1;
        if (this.hintIndex < this.hints.size) {
            if (this.hintLine == null) {
                this.hintLine = new com.zyb.loveball.objects.HintLine();
            }
            com.zyb.loveball.objects.HintLine v1_1 = this.getCurrentVertexes();
            this.currentVertexes = v1_1;
            this.hintLine.setHintVertexes(v1_1);
            this.hintLine.setVisible(1);
            this.initBounds();
            if (this.showLineHand) {
                this.showHand();
            }
            return;
        } else {
            this.hintEnd();
            return;
        }
    }

    public void hintEnd()
    {
        this.hintIndex = 0;
        com.zyb.loveball.objects.HintLine v1 = this.hintLine;
        if (v1 != null) {
            v1.setVisible(0);
        }
        this.showHint = 0;
        this.showLineHand = 0;
        this.currentVertexes = 0;
        return;
    }

    public boolean hit(float p3, float p4)
    {
        if (this.showHint) {
            if ((p3 < this.leftBottomX) || ((p4 < this.leftBottomY) || ((p3 > this.rightTopX) || (p4 > this.rightTopY)))) {
                return 0;
            } else {
                return 1;
            }
        } else {
            return 0;
        }
    }

    public boolean isShowHint()
    {
        return this.showHint;
    }

    public boolean isUseHint()
    {
        return this.useHint;
    }

    public void nextHint()
    {
        if (this.showHint) {
            float[] v0_2 = (this.hintIndex + 1);
            this.hintIndex = v0_2;
            if (v0_2 < this.hints.size) {
                float[] v0_3 = this.getCurrentVertexes();
                this.currentVertexes = v0_3;
                this.hintLine.setHintVertexes(v0_3);
                this.initBounds();
                return;
            } else {
                this.hintEnd();
                return;
            }
        } else {
            return;
        }
    }

    public void reset()
    {
        this.hintIndex = 0;
        this.hintLine = 0;
        this.showHint = 0;
        return;
    }

    public void updateHint()
    {
        if (this.showLineHand) {
            this.leftLength = this.courseHandVel;
            while(true) {
                float v0_5 = this.leftLength;
                float v1_4 = this.pickPointLength;
                if (v0_5 <= v1_4) {
                    break;
                }
                this.leftLength = (v0_5 - v1_4);
                float v0_8 = (this.pickPoint + 2);
                this.pickPoint = v0_8;
                float v1_5 = this.currentVertexes;
                float v0_9 = (v0_8 % (v1_5.length - 4));
                this.pickPoint = v0_9;
                this.pickPointLength = com.zyb.loveball.utils.MathUtil.length(v1_5[v0_9], v1_5[(v0_9 + 1)], v1_5[(v0_9 + 2)], v1_5[(v0_9 + 3)]);
            }
            this.pickPointLength = (v1_4 - v0_5);
            float v0_1 = this.currentVertexes;
            float v1_0 = this.pickPoint;
            float v0_4 = com.zyb.loveball.utils.MathUtil.length(v0_1[v1_0], v0_1[(v1_0 + 1)], v0_1[(v1_0 + 2)], v0_1[(v1_0 + 3)]);
            float v1_2 = this.currentVertexes;
            int v2_1 = this.pickPoint;
            float v4_2 = this.pickPointLength;
            this.handX = (v1_2[(v2_1 + 2)] - (((v1_2[(v2_1 + 2)] - v1_2[v2_1]) * v4_2) / v0_4));
            this.handY = (v1_2[(v2_1 + 3)] - ((v4_2 * (v1_2[(v2_1 + 3)] - v1_2[(v2_1 + 1)])) / v0_4));
        }
        return;
    }
}
