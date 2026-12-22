package org.hndteam.deltarune;
 class IniBundle {
    org.ini4j.Profile$Section m_android;
    android.os.Bundle m_bundle;

    public IniBundle(android.os.Bundle p1, java.io.InputStream p2, String p3)
    {
        this.m_bundle = p1;
        this.m_android = 0;
        if (p2 != null) {
            try {
                this.m_android = ((org.ini4j.Profile$Section) new org.ini4j.Ini(p2).get(p3));
            } catch (String v1_1) {
                String v2_2 = new StringBuilder("INI exception ");
                v2_2.append(v1_1.toString());
                android.util.Log.d("yoyo", v2_2.toString());
            }
        }
        return;
    }

    public static org.hndteam.deltarune.IniBundle DoSetupIniFile(android.app.Activity p7, String p8)
    {
        java.io.InputStream v1 = 0;
        try {
            java.io.InputStream v7_1 = p7.getPackageManager().getApplicationInfo(p7.getComponentName().getPackageName(), 128);
            int v2_0 = v7_1.metaData;
            try {
                StringBuilder v3_1 = new java.util.zip.ZipFile(v7_1.sourceDir);
                java.io.InputStream v7_4 = v3_1.entries();
            } catch (java.io.InputStream v7_2) {
                StringBuilder v3_3 = new StringBuilder("Exception while setting up Ini");
                v3_3.append(v7_2.toString());
                android.util.Log.d("yoyo", v3_3.toString());
                return new org.hndteam.deltarune.IniBundle(v2_0, v1, p8);
            }
            while (v7_4.hasMoreElements()) {
                java.util.zip.ZipEntry v4_2 = ((java.util.zip.ZipEntry) v7_4.nextElement());
                if (v4_2.getName().indexOf(".ini") > 0) {
                    java.io.InputStream v7_8 = new StringBuilder();
                    v7_8.append("found INI file - ");
                    v7_8.append(v4_2.getName());
                    android.util.Log.d("yoyo", v7_8.toString());
                    v1 = v3_1.getInputStream(v4_2);
                    break;
                }
            }
            return new org.hndteam.deltarune.IniBundle(v2_0, v1, p8);
        } catch (java.io.InputStream v7_2) {
            v2_0 = 0;
        }
    }

    public boolean getBoolean(String p2)
    {
        boolean v2_3;
        org.ini4j.Profile$Section v0_0 = this.m_android;
        if ((v0_0 == null) || (!v0_0.containsKey(p2))) {
            v2_3 = this.m_bundle.getBoolean(p2);
        } else {
            v2_3 = Boolean.parseBoolean(((String) this.m_android.get(p2)));
        }
        return v2_3;
    }

    public int getInt(String p2)
    {
        int v2_3;
        org.ini4j.Profile$Section v0_0 = this.m_android;
        if ((v0_0 == null) || (!v0_0.containsKey(p2))) {
            v2_3 = this.m_bundle.getInt(p2);
        } else {
            v2_3 = Integer.parseInt(((String) this.m_android.get(p2)));
        }
        return v2_3;
    }

    public int getInt(String p2, int p3)
    {
        int v2_3;
        android.os.Bundle v0_0 = this.m_android;
        if ((v0_0 == null) || (!v0_0.containsKey(p2))) {
            v2_3 = this.m_bundle.getInt(p2, p3);
        } else {
            v2_3 = Integer.parseInt(((String) this.m_android.get(p2)));
        }
        return v2_3;
    }

    public String getString(String p4)
    {
        String v4_2;
        int v0_0 = this.m_android;
        if ((v0_0 == 0) || (!v0_0.containsKey(p4))) {
            int v0_8 = this.m_bundle.getString(p4);
            if (v0_8 == 0) {
                String v4_1 = this.m_bundle.getInt(p4, -9876543);
                if (v4_1 != -9876543) {
                    v4_2 = Integer.toString(v4_1);
                    return v4_2;
                }
            }
            v4_2 = v0_8;
        } else {
            v4_2 = ((String) this.m_android.get(p4));
            if ((v4_2.startsWith("\"")) && (v4_2.endsWith("\""))) {
                v4_2 = v4_2.substring(1, (v4_2.length() - 1));
            }
        }
        return v4_2;
    }

    public boolean hasAndroidIni()
    {
        int v0_1;
        if (this.m_android == null) {
            v0_1 = 0;
        } else {
            v0_1 = 1;
        }
        return v0_1;
    }

    public boolean keyExists(String p2)
    {
        android.os.Bundle v0_0 = this.m_android;
        if ((v0_0 == null) || (!v0_0.containsKey(p2))) {
            return this.m_bundle.containsKey(p2);
        } else {
            return 1;
        }
    }

    public void setAndroidIni(org.ini4j.Profile$Section p1)
    {
        this.m_android = p1;
        return;
    }

    public void setAndroidInt(String p2, int p3)
    {
        org.ini4j.Profile$Section v0 = this.m_android;
        if (v0 != null) {
            v0.put(p2, Integer.valueOf(p3));
            return;
        } else {
            android.util.Log.d("yoyo", "Could not setIniString - no INI file in current bundle.");
            return;
        }
    }

    public void setAndroidString(String p2, String p3)
    {
        org.ini4j.Profile$Section v0 = this.m_android;
        if (v0 != null) {
            v0.put(p2, p3);
            return;
        } else {
            android.util.Log.d("yoyo", "Could not setIniString - no INI file in current bundle.");
            return;
        }
    }
}
