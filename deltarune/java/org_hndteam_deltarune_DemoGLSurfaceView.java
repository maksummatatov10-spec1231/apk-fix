package org.hndteam.deltarune;
public class DemoGLSurfaceView extends android.opengl.GLSurfaceView implements android.opengl.GLSurfaceView$EGLConfigChooser {
    public static int m_usingGL2;
    public org.hndteam.deltarune.DemoRenderer mRenderer;
    private android.content.Context m_context;
    int m_prev;

    static DemoGLSurfaceView()
    {
        return;
    }

    public DemoGLSurfaceView(android.content.Context p7, android.util.AttributeSet p8)
    {
        super(p7, p8);
        org.hndteam.deltarune.RunnerActivity.CurrentActivity.setupIniFile();
        org.hndteam.deltarune.RunnerActivity.CurrentActivity.RestrictOrientation(0, 0, 0, 0, 1);
        p8 = org.hndteam.deltarune.RunnerActivity.mYYPrefs;
        android.util.Log.i("yoyo", "Trying GL2 config...");
        org.hndteam.deltarune.DemoRendererGL2 v8_4 = super.checkGL20Support(p7);
        if (!com.yoyogames.runner.RunnerJNILib.ms_loadLibraryFailed) {
            if (v8_4 <= null) {
                v8_4 = com.yoyogames.runner.RunnerJNILib.initGLFuncs(0);
            } else {
                v8_4 = com.yoyogames.runner.RunnerJNILib.initGLFuncs(1);
            }
        }
        if (v8_4 != null) {
            org.hndteam.deltarune.DemoGLSurfaceView.m_usingGL2 = 1;
            super.setEGLContextClientVersion(2);
            android.util.Log.i("yoyo", "Using OpenGL ES 2 renderer");
            android.util.Log.i("yoyo", "DemoGLSurfaceView: CREATED");
            super.m_context = p7;
            super.m_prev = 0;
            super.mRenderer = new org.hndteam.deltarune.DemoRendererGL2(p7);
            super.setEGLConfigChooser(super);
            super.setRenderer(super.mRenderer);
        } else {
            org.hndteam.deltarune.DemoGLSurfaceView.m_usingGL2 = 0;
            android.util.Log.i("yoyo", "Using OpenGL ES 1 renderer");
            android.util.Log.i("yoyo", "DemoGLSurfaceView: CREATED");
            super.m_context = p7;
            super.m_prev = 0;
            super.mRenderer = new org.hndteam.deltarune.DemoRenderer(p7);
            super.setEGLConfigChooser(super);
            super.setRenderer(super.mRenderer);
        }
        return;
    }

    private boolean checkGL20Support(android.content.Context p10)
    {
        int v10_1 = ((javax.microedition.khronos.egl.EGL10) javax.microedition.khronos.egl.EGLContext.getEGL());
        javax.microedition.khronos.egl.EGLDisplay v6 = v10_1.eglGetDisplay(javax.microedition.khronos.egl.EGL10.EGL_DEFAULT_DISPLAY);
        int v0_5 = new int[2];
        v10_1.eglInitialize(v6, v0_5);
        int[] v2 = new int[9];
        v2 = {12324, 4, 12323, 4, 12322, 4, 12352, 4, 12344};
        javax.microedition.khronos.egl.EGLConfig[] v3 = new javax.microedition.khronos.egl.EGLConfig[10];
        int v7 = 1;
        int[] v8 = new int[1];
        v10_1.eglChooseConfig(v6, v2, v3, 10, v8);
        v10_1.eglTerminate(v6);
        if (v8[0] <= 0) {
            v7 = 0;
        }
        return v7;
    }

    private void dumpEvent(android.view.MotionEvent p9)
    {
        String v0_1 = new String[10];
        int v1 = 0;
        v0_1[0] = "DOWN";
        v0_1[1] = "UP";
        v0_1[2] = "MOVE";
        v0_1[3] = "CANCEL";
        v0_1[4] = "OUTSIDE";
        v0_1[5] = "POINTER_DOWN";
        v0_1[6] = "POINTER_UP";
        v0_1[7] = "7?";
        v0_1[8] = "8?";
        v0_1[9] = "9?";
        StringBuilder v5_4 = new StringBuilder("event ACTION_");
        int v6_2 = p9.getAction();
        int v7 = (v6_2 & 255);
        v5_4.append(v0_1[v7]);
        if ((v7 == 5) || (v7 == 6)) {
            v5_4.append("(pid ");
            v5_4.append((v6_2 >> 8));
            v5_4.append(")");
        }
        v5_4.append("[");
        while (v1 < p9.getPointerCount()) {
            v5_4.append("#");
            v5_4.append(v1);
            v5_4.append("(pid ");
            v5_4.append(p9.getPointerId(v1));
            v5_4.append(")=");
            v5_4.append(((int) p9.getX(v1)));
            v5_4.append(",");
            v5_4.append(((int) p9.getY(v1)));
            v1++;
            if (v1 < p9.getPointerCount()) {
                v5_4.append(";");
            }
        }
        v5_4.append("]");
        android.util.Log.i("yoyo", v5_4.toString());
        return;
    }

    private int findConfigAttrib(javax.microedition.khronos.egl.EGL10 p2, javax.microedition.khronos.egl.EGLDisplay p3, javax.microedition.khronos.egl.EGLConfig p4, int p5, int p6)
    {
        int[] v0_1 = new int[1];
        if (!p2.eglGetConfigAttrib(p3, p4, p5, v0_1)) {
            return p6;
        } else {
            return v0_1[0];
        }
    }

    private int generateConfigSortKey(javax.microedition.khronos.egl.EGL10 p11, javax.microedition.khronos.egl.EGLDisplay p12, javax.microedition.khronos.egl.EGLConfig p13, boolean p14)
    {
        int v12_2;
        int v0_1 = this.findConfigAttrib(p11, p12, p13, 12320, 0);
        int v1_1 = this.findConfigAttrib(p11, p12, p13, 12325, 0);
        int v2_2 = this.findConfigAttrib(p11, p12, p13, 12326, 0);
        int v3_3 = this.findConfigAttrib(p11, p12, p13, 12327, 0);
        int vtmp5 = this.findConfigAttrib(p11, p12, p13, 12338, 0);
        if (v3_3 == 12344) {
            v12_2 = 2;
        } else {
            if (v3_3 == 12368) {
                v12_2 = 1;
            } else {
                v12_2 = 0;
            }
        }
        int v11_7 = ((((((32 - vtmp5) << 18) | (v12_2 << 24)) | (v0_1 << 12)) | (v1_1 << 6)) | v2_2);
        if ((p14 == 1) && (v0_1 > 16)) {
            v11_7 = -1;
        }
        return v11_7;
    }

    private String printConfig(javax.microedition.khronos.egl.EGL10 p18, javax.microedition.khronos.egl.EGLDisplay p19, javax.microedition.khronos.egl.EGLConfig p20)
    {
        String v0_33 = this.findConfigAttrib(p18, p19, p20, 12328, 0);
        org.hndteam.deltarune.DemoGLSurfaceView v1_8 = this.findConfigAttrib(p18, p19, p20, 12324, 0);
        javax.microedition.khronos.egl.EGL10 v2_6 = this.findConfigAttrib(p18, p19, p20, 12323, 0);
        javax.microedition.khronos.egl.EGLDisplay v3_4 = this.findConfigAttrib(p18, p19, p20, 12322, 0);
        javax.microedition.khronos.egl.EGLConfig v4_6 = this.findConfigAttrib(p18, p19, p20, 12321, 0);
        int v5_19 = this.findConfigAttrib(p18, p19, p20, 12325, 0);
        int v6_6 = this.findConfigAttrib(p18, p19, p20, 12326, 0);
        StringBuilder v7_6 = new StringBuilder();
        String v0_32 = Integer.valueOf(v0_33);
        org.hndteam.deltarune.DemoGLSurfaceView v1_15 = Integer.valueOf(v1_8);
        javax.microedition.khronos.egl.EGL10 v2_8 = Integer.valueOf(v2_6);
        javax.microedition.khronos.egl.EGLDisplay v3_6 = Integer.valueOf(v3_4);
        javax.microedition.khronos.egl.EGLConfig v4_7 = Integer.valueOf(v4_6);
        int v5_20 = Integer.valueOf(v5_19);
        int v6_7 = Integer.valueOf(v6_6);
        javax.microedition.khronos.egl.EGL10 v9_5 = new Object[7];
        v9_5[0] = v0_32;
        v9_5[1] = v1_15;
        v9_5[2] = v2_8;
        v9_5[3] = v3_6;
        v9_5[4] = v4_7;
        v9_5[5] = v5_20;
        v9_5[6] = v6_7;
        v7_6.append(String.format(java.util.Locale.US, "EGLConfig %d: rgba=%d%d%d%d depth=%d stencil=%d", v9_5));
        v7_6.append(" EGL_ALPHA_MASK_SIZE=");
        v7_6.append(this.findConfigAttrib(p18, p19, p20, 12350, 0));
        v7_6.append(" EGL_BUFFER_SIZE=");
        v7_6.append(this.findConfigAttrib(p18, p19, p20, 12320, 0));
        v7_6.append(" EGL_COLOR_BUFFER_TYPE=");
        v7_6.append(this.findConfigAttrib(p18, p19, p20, 12351, 0));
        String v0_0 = new Object[1];
        v0_0[0] = Integer.valueOf(this.findConfigAttrib(p18, p19, p20, 12327, 0));
        v7_6.append(String.format(java.util.Locale.US, " EGL_CONFIG_CAVEAT=0x%04x", v0_0));
        v7_6.append(" EGL_LEVEL=");
        v7_6.append(this.findConfigAttrib(p18, p19, p20, 12329, 0));
        v7_6.append(" EGL_LUMINANCE_SIZE=");
        v7_6.append(this.findConfigAttrib(p18, p19, p20, 12349, 0));
        v7_6.append(" EGL_MAX_PBUFFER_WIDTH=");
        v7_6.append(this.findConfigAttrib(p18, p19, p20, 12332, 0));
        v7_6.append(" EGL_MAX_PBUFFER_HEIGHT=");
        v7_6.append(this.findConfigAttrib(p18, p19, p20, 12330, 0));
        v7_6.append(" EGL_MAX_PBUFFER_PIXELS=");
        v7_6.append(this.findConfigAttrib(p18, p19, p20, 12331, 0));
        v7_6.append(" EGL_MAX_PBUFFER_HEIGHT=");
        v7_6.append(this.findConfigAttrib(p18, p19, p20, 12330, 0));
        v7_6.append(" EGL_MAX_PBUFFER_HEIGHT=");
        v7_6.append(this.findConfigAttrib(p18, p19, p20, 12330, 0));
        v7_6.append(" EGL_NATIVE_RENDERABLE=");
        v7_6.append(this.findConfigAttrib(p18, p19, p20, 12333, 0));
        v7_6.append(" EGL_NATIVE_VISUAL_TYPE=");
        v7_6.append(this.findConfigAttrib(p18, p19, p20, 12335, 0));
        v7_6.append(" EGL_RENDERABLE_TYPE=");
        v7_6.append(this.findConfigAttrib(p18, p19, p20, 12352, 0));
        v7_6.append(" EGL_SAMPLE_BUFFERS=");
        v7_6.append(this.findConfigAttrib(p18, p19, p20, 12338, 0));
        v7_6.append(" EGL_SAMPLES=");
        v7_6.append(this.findConfigAttrib(p18, p19, p20, 12337, 0));
        v7_6.append(" EGL_SURFACE_TYPE=");
        v7_6.append(this.findConfigAttrib(p18, p19, p20, 12339, 0));
        v7_6.append(" EGL_TRANSPARENT_TYPE=");
        v7_6.append(this.findConfigAttrib(p18, p19, p20, 12340, 0));
        v7_6.append(" EGL_TRANSPARENT_RED_VALUE=");
        v7_6.append(this.findConfigAttrib(p18, p19, p20, 12343, 0));
        v7_6.append(" EGL_TRANSPARENT_GREEN_VALUE=");
        v7_6.append(this.findConfigAttrib(p18, p19, p20, 12342, 0));
        v7_6.append(" EGL_TRANSPARENT_BLUE_VALUE=");
        v7_6.append(this.findConfigAttrib(p18, p19, p20, 12341, 0));
        return v7_6.toString();
    }

    public javax.microedition.khronos.egl.EGLConfig chooseConfig(javax.microedition.khronos.egl.EGL10 p26, javax.microedition.khronos.egl.EGLDisplay p27)
    {
        android.util.Log.i("yoyo", "chooseConfig");
        int v10 = 0;
        javax.microedition.khronos.egl.EGLSurface v11_13 = new int[] {0});
        // Both branches of the condition point to the same code.
        // if (org.hndteam.deltarune.DemoGLSurfaceView.m_usingGL2 == 0) {
            int v13_1;
            javax.microedition.khronos.egl.EGLContext v12_4;
            javax.microedition.khronos.egl.EGLConfig v16 = 12323;
            int v18 = 12322;
            int v20 = 12325;
            int v22 = 12352;
            int v14_1 = new int[] {12324, 12344});
            p26.eglChooseConfig(p27, v14_1, 0, 0, v11_13);
            IllegalArgumentException v1_13 = p26.eglGetError();
            if (12288 == v1_13) {
                v12_4 = 12344;
                v13_1 = 12288;
            } else {
                String v2_30 = new StringBuilder("Error choosing original minspec EGL config : ");
                v2_30.append(v1_13);
                android.util.Log.i("yoyo", v2_30.toString());
                v14_1 = new int[9];
                v14_1[0] = 12324;
                v14_1[1] = 5;
                v14_1[2] = 12323;
                v14_1[3] = 6;
                v14_1[4] = 12322;
                v14_1[5] = 5;
                v14_1[6] = 12325;
                v14_1[7] = 16;
                v14_1[8] = 12344;
                v13_1 = 12288;
                v12_4 = 12344;
                p26.eglChooseConfig(p27, v14_1, 0, 0, v11_13);
                IllegalArgumentException v1_22 = p26.eglGetError();
                if (12288 != v1_22) {
                    String v2_37 = new StringBuilder("Still an error choosing cutdown minspec EGL config : ");
                    v2_37.append(v1_22);
                    android.util.Log.i("yoyo", v2_37.toString());
                    throw new IllegalArgumentException("No EGL configs match our minimum required spec");
                }
            }
            int v14_2 = v11_13[0];
            if (v14_2 <= 0) {
                throw new IllegalArgumentException("No EGL configs match our minimum required spec");
            } else {
                javax.microedition.khronos.egl.EGLConfig[] v15_0 = new javax.microedition.khronos.egl.EGLConfig[v14_2];
                p26.eglChooseConfig(p27, v14_1, v15_0, v14_2, v11_13);
                IllegalArgumentException v1_1 = p26.eglGetError();
                if (v13_1 != v1_1) {
                    String v2_2 = new StringBuilder("Error fetching EGL configs : ");
                    v2_2.append(v1_1);
                    android.util.Log.i("yoyo", v2_2.toString());
                }
                IllegalArgumentException v1_4;
                if (org.hndteam.deltarune.DemoGLSurfaceView.m_usingGL2 == 0) {
                    v1_4 = 1;
                } else {
                    v1_4 = 2;
                }
                IllegalArgumentException v1_5 = new int[] {12440, v1_4, v12_4});
                String v2_5 = p26.eglCreateContext(p27, v15_0[0], javax.microedition.khronos.egl.EGL10.EGL_NO_CONTEXT, v1_5);
                int v3_2 = p26.eglGetError();
                if (12292 == v3_2) {
                    android.util.Log.i("yoyo", "Bad Attrib on eglCreateContext... using empty attrib_list");
                    v2_5 = p26.eglCreateContext(p27, v15_0[0], javax.microedition.khronos.egl.EGL10.EGL_NO_CONTEXT, 0);
                    v3_2 = p26.eglGetError();
                    v1_5 = 0;
                }
                if ((v3_2 != v13_1) || ((v2_5 == null) || (v2_5 == javax.microedition.khronos.egl.EGL10.EGL_NO_CONTEXT))) {
                    String v4_5;
                    String v2_8 = new StringBuilder("Could not create test ");
                    if (org.hndteam.deltarune.DemoGLSurfaceView.m_usingGL2 == 0) {
                        v4_5 = "GL1";
                    } else {
                        v4_5 = "GL2";
                    }
                    v2_8.append(v4_5);
                    v2_8.append("context. EGLError: ");
                    v2_8.append(v3_2);
                    android.util.Log.i("yoyo", v2_8.toString());
                    String v6_1 = 1;
                } else {
                    int v3_4 = p26.eglCreateWindowSurface(p27, v15_0[0], this.getHolder(), 0);
                    if ((v3_4 != 0) && (v3_4 != javax.microedition.khronos.egl.EGL10.EGL_NO_SURFACE)) {
                        if (p26.eglMakeCurrent(p27, v3_4, v3_4, v2_5)) {
                            String v4_10 = v2_5.getGL();
                            if (!(v4_10 instanceof javax.microedition.khronos.opengles.GL10)) {
                                v6_1 = 1;
                            } else {
                                String v4_12 = ((javax.microedition.khronos.opengles.GL10) v4_10).glGetString(7939);
                                String v6_5 = new StringBuilder("OpenGL ES Extensions : ");
                                v6_5.append(v4_12);
                                android.util.Log.i("yoyo", v6_5.toString());
                                if (v4_12.contains("GL_OES_rgb8_rgba8") != 1) {
                                } else {
                                    android.util.Log.i("yoyo", "Device supports 32bit display formats");
                                    v6_1 = 0;
                                }
                            }
                            p26.eglMakeCurrent(p27, javax.microedition.khronos.egl.EGL10.EGL_NO_SURFACE, javax.microedition.khronos.egl.EGL10.EGL_NO_SURFACE, javax.microedition.khronos.egl.EGL10.EGL_NO_CONTEXT);
                        } else {
                            android.util.Log.i("EGLHelper", "eglMakeCurrent broke");
                            v6_1 = 1;
                        }
                        p26.eglDestroySurface(p27, v3_4);
                    } else {
                        if (p26.eglGetError() != v13_1) {
                            android.util.Log.i("yoyo", "window surface can\'t be created");
                        }
                        v6_1 = 1;
                    }
                    p26.eglDestroyContext(p27, v2_5);
                }
                String v2_10 = this.m_context;
                if ((v2_10 == null) || ((!(v2_10 instanceof org.hndteam.deltarune.RunnerActivity)) || (org.hndteam.deltarune.RunnerActivity.mYYPrefs == null))) {
                    if (this.m_context == null) {
                        android.util.Log.i("yoyo", "Context NULL");
                    }
                    if (!(this.m_context instanceof org.hndteam.deltarune.RunnerActivity)) {
                        android.util.Log.i("yoyo", "Context not RunnerActivity");
                    }
                    if (org.hndteam.deltarune.RunnerActivity.mYYPrefs == null) {
                        android.util.Log.i("yoyo", "mYYPrefs null");
                    }
                } else {
                    if (org.hndteam.deltarune.RunnerActivity.mYYPrefs.getInt("YYUse24Bit") != 1) {
                        android.util.Log.i("yoyo", "16 bit colour depth forced");
                        v6_1 = 1;
                    } else {
                        android.util.Log.i("yoyo", "24 bit colour depth allowed");
                    }
                }
                String v2_25 = new int[v14_2];
                String v4_17 = 0;
                while (v4_17 < v14_2) {
                    v2_25[v4_17] = this.generateConfigSortKey(p26, p27, v15_0[v4_17], v6_1);
                    v4_17++;
                }
                String v4_18 = 0;
                while (v4_18 == null) {
                    v4_18 = 1;
                    String v6_20 = 0;
                    while (v6_20 < (v14_2 - 1)) {
                        javax.microedition.khronos.egl.EGLSurface v11_10 = v2_25[v6_20];
                        javax.microedition.khronos.egl.EGLContext v12_3 = (v6_20 + 1);
                        int v3_14 = v2_25[v12_3];
                        if (v11_10 < v3_14) {
                            String v4_28 = v15_0[v6_20];
                            v15_0[v6_20] = v15_0[v12_3];
                            v15_0[v12_3] = v4_28;
                            v2_25[v6_20] = v3_14;
                            v2_25[v12_3] = v11_10;
                            v4_18 = 0;
                        }
                        v6_20 = v12_3;
                    }
                }
                int v3_10 = -1;
                while (v10 < v14_2) {
                    String v4_20 = new StringBuilder("Trying EGL config : ");
                    v4_20.append(this.printConfig(p26, p27, v15_0[v10]));
                    android.util.Log.i("yoyo", v4_20.toString());
                    String v4_23 = p26.eglCreateContext(p27, v15_0[v10], javax.microedition.khronos.egl.EGL10.EGL_NO_CONTEXT, v1_5);
                    String v6_14 = p26.eglGetError();
                    if ((v6_14 != v13_1) || ((v4_23 == null) || (v4_23 == javax.microedition.khronos.egl.EGL10.EGL_NO_CONTEXT))) {
                        String v4_26 = new StringBuilder("Selected EGL config failed: ");
                        v4_26.append(v6_14);
                        android.util.Log.i("yoyo", v4_26.toString());
                    } else {
                        String v6_16 = p26.eglCreateWindowSurface(p27, v15_0[v10], this.getHolder(), 0);
                        if ((v6_16 != null) && (v6_16 != javax.microedition.khronos.egl.EGL10.EGL_NO_SURFACE)) {
                            if (p26.eglMakeCurrent(p27, v6_16, v6_16, v4_23)) {
                                android.util.Log.i("yoyo", "Selected EGL config working");
                                p26.eglMakeCurrent(p27, javax.microedition.khronos.egl.EGL10.EGL_NO_SURFACE, javax.microedition.khronos.egl.EGL10.EGL_NO_SURFACE, javax.microedition.khronos.egl.EGL10.EGL_NO_CONTEXT);
                                v3_10 = v10;
                            } else {
                                android.util.Log.i("yoyo", "eglMakeCurrent failed - can\'t use this mode");
                            }
                            p26.eglDestroySurface(p27, v6_16);
                        } else {
                            if (p26.eglGetError() != v13_1) {
                                android.util.Log.i("yoyo", "Surface can\'t be created - can\'t use this mode");
                            }
                        }
                        p26.eglDestroyContext(p27, v4_23);
                    }
                    if (v3_10 != -1) {
                        break;
                    }
                    v10++;
                }
                if (v3_10 == -1) {
                    throw new IllegalArgumentException("No valid EGL configs match our minimum required spec");
                } else {
                    return v15_0[v3_10];
                }
            }
        // }
    }

    public boolean onGenericMotionEvent(android.view.MotionEvent p3)
    {
        if (org.hndteam.deltarune.RunnerActivity.mExtension != null) {
            int v0_1 = 0;
            while (v0_1 < org.hndteam.deltarune.RunnerActivity.mExtension.length) {
                if ((org.hndteam.deltarune.RunnerActivity.mExtension[v0_1] instanceof org.hndteam.deltarune.IExtensionBase)) {
                    boolean v1_5 = ((org.hndteam.deltarune.IExtensionBase) org.hndteam.deltarune.RunnerActivity.mExtension[v0_1]).onGenericMotionEvent(p3);
                    if (v1_5) {
                        return v1_5;
                    }
                }
                v0_1++;
            }
        }
        return super.onGenericMotionEvent(p3);
    }

    public boolean onTouchEvent(android.view.MotionEvent p10)
    {
        int v1 = 0;
        if (org.hndteam.deltarune.RunnerActivity.mExtension != null) {
            long v0_4 = 0;
            while (v0_4 < org.hndteam.deltarune.RunnerActivity.mExtension.length) {
                if ((org.hndteam.deltarune.RunnerActivity.mExtension[v0_4] instanceof org.hndteam.deltarune.IExtensionBase)) {
                    boolean v2_8 = ((org.hndteam.deltarune.IExtensionBase) org.hndteam.deltarune.RunnerActivity.mExtension[v0_4]).onTouchEvent(p10);
                    if (v2_8) {
                        return v2_8;
                    }
                }
                v0_4++;
            }
        }
        if (!com.yoyogames.runner.RunnerJNILib.ms_loadLibraryFailed) {
            long v0_1 = p10.getAction();
            int v3 = (v0_1 & 255);
            if (v3 == 6) {
                this.performClick();
            }
            while (v1 < p10.getPointerCount()) {
                int v5_1 = p10.getPointerId(v1);
                if ((v3 != 5) && (v3 != 6)) {
                    com.yoyogames.runner.RunnerJNILib.TouchEvent(v3, v5_1, p10.getX(v1), p10.getY(v1));
                } else {
                    if (((65280 & v0_1) >> 8) != v1) {
                        com.yoyogames.runner.RunnerJNILib.TouchEvent(2, v5_1, p10.getX(v1), p10.getY(v1));
                    } else {
                        com.yoyogames.runner.RunnerJNILib.TouchEvent(v3, v5_1, p10.getX(v1), p10.getY(v1));
                    }
                }
                v1++;
            }
            if (org.hndteam.deltarune.RunnerActivity.CurrentActivity.vsyncHandler == null) {
                try {
                    int v10_3 = com.yoyogames.runner.RunnerJNILib.mMaxRefreshRateSupported;
                } catch (int v10_4) {
                    v10_4.printStackTrace();
                }
                if (com.yoyogames.runner.RunnerJNILib.mGameSpeedControl != 0) {
                    v10_3 = com.yoyogames.runner.RunnerJNILib.mGameSpeedControl;
                }
                Thread.sleep(((long) ((int) (1148846080 / ((float) v10_3)))));
            }
            return 1;
        } else {
            return 1;
        }
    }

    public boolean performClick()
    {
        super.performClick();
        if (org.hndteam.deltarune.RunnerActivity.mExtension != null) {
            int v0_1 = 0;
            while (v0_1 < org.hndteam.deltarune.RunnerActivity.mExtension.length) {
                if ((org.hndteam.deltarune.RunnerActivity.mExtension[v0_1] instanceof org.hndteam.deltarune.IExtensionBase)) {
                    boolean v2_5 = ((org.hndteam.deltarune.IExtensionBase) org.hndteam.deltarune.RunnerActivity.mExtension[v0_1]).performClick();
                    if (v2_5) {
                        return v2_5;
                    }
                }
                v0_1++;
            }
        }
        return 0;
    }
}
