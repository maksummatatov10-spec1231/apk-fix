package org.hndteam.deltarune;
public class DemoRendererGL2 extends org.hndteam.deltarune.DemoRenderer {

    public DemoRendererGL2(android.content.Context p1)
    {
        super(p1);
        return;
    }

    public void onSurfaceCreated(javax.microedition.khronos.opengles.GL10 p4, javax.microedition.khronos.egl.EGLConfig p5)
    {
        if (org.hndteam.deltarune.DemoRendererGL2.m_state == org.hndteam.deltarune.DemoRenderer$eState.Startup) {
            String v0_6 = java.nio.IntBuffer.allocate(1);
            p4.glGetIntegerv(36006, v0_6);
            org.hndteam.deltarune.DemoRendererGL2.m_defaultFrameBuffer = v0_6.get(0);
            String v0_3 = new StringBuilder("Renderer instance is gl2.0, framebuffer object is: ");
            v0_3.append(org.hndteam.deltarune.DemoRendererGL2.m_defaultFrameBuffer);
            android.util.Log.i("yoyo", v0_3.toString());
            super.onSurfaceCreated(p4, p5);
            return;
        } else {
            String v4_2 = new StringBuilder("onSurfaceCreated() aborted on re-create 1, state is currently ");
            v4_2.append(org.hndteam.deltarune.DemoRendererGL2.m_state);
            android.util.Log.i("yoyo", v4_2.toString());
            return;
        }
    }
}
