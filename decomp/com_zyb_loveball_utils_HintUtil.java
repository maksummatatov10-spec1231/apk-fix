package com.zyb.loveball.utils;
public class HintUtil {

    public HintUtil()
    {
        return;
    }

    public static com.badlogic.gdx.utils.FloatArray saveHintVertexes(com.badlogic.gdx.utils.FloatArray p10, float p11, float p12)
    {
        float v1_1 = (p10.get(0) + p11);
        float v3_2 = (p10.get(1) + p12);
        com.badlogic.gdx.utils.FloatArray v4_1 = new com.badlogic.gdx.utils.FloatArray();
        int v5 = p10.size;
        v4_1.add((p10.get(0) + p11));
        v4_1.add((p10.get(1) + p12));
        int v2_0 = 2;
        while (v2_0 < p10.size) {
            if (v2_0 != (p10.size - 2)) {
                int v7 = (v2_0 + 1);
                int v8_5 = Math.sqrt(((double) ((((p10.get(v2_0) - v1_1) + p11) * ((p10.get(v2_0) - v1_1) + p11)) + (((p10.get(v7) - v3_2) + p12) * ((p10.get(v7) - v3_2) + p12)))));
                if ((v5 < 8) || (((v2_0 % 8) == 0) || (((float) v8_5) >= 1036831949))) {
                    v4_1.add((p10.get(v2_0) + p11));
                    v4_1.add((p10.get(v7) + p12));
                    v1_1 = (p10.get(v2_0) + p11);
                    v3_2 = (p10.get(v7) + p12);
                }
            } else {
                v4_1.add((p10.get(v2_0) + p11));
                v4_1.add((p10.get((v2_0 + 1)) + p12));
            }
            v2_0 += 2;
        }
        return v4_1;
    }
}
