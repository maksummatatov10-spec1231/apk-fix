package org.hndteam.deltarune;
public class RunnerVsyncHandler implements android.view.Choreographer$FrameCallback {
    private static final org.hndteam.deltarune.RunnerVsyncHandler$Accessor accessor;

    static RunnerVsyncHandler()
    {
        org.hndteam.deltarune.RunnerVsyncHandler.accessor = new org.hndteam.deltarune.RunnerVsyncHandler$Accessor(0);
        return;
    }

    public RunnerVsyncHandler()
    {
        return;
    }

    public void PostFrameCallback()
    {
        android.view.Choreographer.getInstance().postFrameCallback(this);
        return;
    }

    public void RemoveFrameCallback()
    {
        android.view.Choreographer.getInstance().removeFrameCallback(this);
        return;
    }

    public void doFrame(long p1)
    {
        int v1_2 = org.hndteam.deltarune.RunnerActivity.CurrentActivity.GetGLView(org.hndteam.deltarune.RunnerVsyncHandler.accessor);
        if ((v1_2 != 0) && (v1_2.mRenderer != null)) {
            org.hndteam.deltarune.DemoRenderer.elapsedVsyncs = (org.hndteam.deltarune.DemoRenderer.elapsedVsyncs + 1);
        }
        android.view.Choreographer.getInstance().postFrameCallback(this);
        return;
    }
}
