package org.hndteam.deltarune;
 class VideoPlayback$1 implements java.lang.Runnable {
    final synthetic org.hndteam.deltarune.VideoPlayback this$0;
    final synthetic String val$videoName;
    final synthetic org.hndteam.deltarune.VideoPlayback val$vidplayer;

    VideoPlayback$1(org.hndteam.deltarune.VideoPlayback p1, org.hndteam.deltarune.VideoPlayback p2, String p3)
    {
        this.this$0 = p1;
        this.val$vidplayer = p2;
        this.val$videoName = p3;
        return;
    }

    public void run()
    {
        org.hndteam.deltarune.VideoPlayback.access$002(com.yoyogames.runner.RunnerJNILib.ms_context);
        org.hndteam.deltarune.VideoPlayback.access$102(org.hndteam.deltarune.VideoPlayback.access$000().getResources());
        org.hndteam.deltarune.VideoPlayback.access$202(org.hndteam.deltarune.VideoPlayback.access$100().getAssets());
        org.hndteam.deltarune.VideoPlayback.access$302(new android.media.MediaPlayer());
        org.hndteam.deltarune.VideoPlayback.access$300().setAudioStreamType(3);
        org.hndteam.deltarune.VideoPlayback.access$300().setOnCompletionListener(this.val$vidplayer);
        org.hndteam.deltarune.VideoPlayback.access$300().setOnInfoListener(this.val$vidplayer);
        org.hndteam.deltarune.VideoPlayback.access$300().setOnErrorListener(this.val$vidplayer);
        org.hndteam.deltarune.VideoPlayback.access$300().setOnPreparedListener(this.val$vidplayer);
        org.hndteam.deltarune.VideoPlayback.access$300().setOnBufferingUpdateListener(this.val$vidplayer);
        org.hndteam.deltarune.VideoPlayback.access$300().setOnSeekCompleteListener(this.val$vidplayer);
        org.hndteam.deltarune.VideoPlayback.access$300().setOnVideoSizeChangedListener(this.val$vidplayer);
        org.hndteam.deltarune.VideoPlayback.access$402(new android.view.TextureView(org.hndteam.deltarune.VideoPlayback.access$000()));
        org.hndteam.deltarune.VideoPlayback.access$400().setSurfaceTextureListener(this.val$vidplayer);
        ((android.view.ViewGroup) ((android.app.Activity) org.hndteam.deltarune.VideoPlayback.access$000()).findViewById(org.hndteam.deltarune.R$id.demogl).getParent()).addView(org.hndteam.deltarune.VideoPlayback.access$400(), 0, new android.widget.FrameLayout$LayoutParams(1, 1));
    }
}
