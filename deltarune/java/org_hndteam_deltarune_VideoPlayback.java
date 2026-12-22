package org.hndteam.deltarune;
public class VideoPlayback extends org.hndteam.deltarune.RunnerSocial implements android.media.MediaPlayer$OnBufferingUpdateListener, android.media.MediaPlayer$OnCompletionListener, android.media.MediaPlayer$OnErrorListener, android.media.MediaPlayer$OnInfoListener, android.media.MediaPlayer$OnPreparedListener, android.media.MediaPlayer$OnSeekCompleteListener, android.media.MediaPlayer$OnVideoSizeChangedListener, android.view.TextureView$SurfaceTextureListener {
    private static final int EVENT_OTHER_SOCIAL = 70;
    private static android.content.res.AssetManager mAssetManager;
    private static android.content.Context mContext;
    private static boolean mInitialised;
    private static android.media.MediaPlayer mMediaPlayer;
    private static android.content.res.Resources mResources;
    private static android.view.TextureView mTextureView;
    boolean Looping;
    private int VideoPlayback_Status;
    int player_status;
    private int video_format_rgba;
    private int video_format_yuv;
    private int video_status_closed;
    private int video_status_paused;
    private int video_status_playing;
    private int video_status_preparing;
    double volume;

    static VideoPlayback()
    {
        return;
    }

    public VideoPlayback()
    {
        this.video_format_rgba = 0;
        this.video_format_yuv = 1;
        this.video_status_closed = 0;
        this.video_status_preparing = 1;
        this.video_status_playing = 2;
        this.video_status_paused = 3;
        this.VideoPlayback_Status = -2;
        this.Looping = 0;
        this.player_status = 0;
        this.volume = 4607182418800017408;
        return;
    }

    static synthetic android.content.Context access$000()
    {
        return org.hndteam.deltarune.VideoPlayback.mContext;
    }

    static synthetic android.content.Context access$002(android.content.Context p0)
    {
        org.hndteam.deltarune.VideoPlayback.mContext = p0;
        return p0;
    }

    static synthetic android.content.res.Resources access$100()
    {
        return org.hndteam.deltarune.VideoPlayback.mResources;
    }

    static synthetic android.content.res.Resources access$102(android.content.res.Resources p0)
    {
        org.hndteam.deltarune.VideoPlayback.mResources = p0;
        return p0;
    }

    static synthetic android.content.res.AssetManager access$200()
    {
        return org.hndteam.deltarune.VideoPlayback.mAssetManager;
    }

    static synthetic android.content.res.AssetManager access$202(android.content.res.AssetManager p0)
    {
        org.hndteam.deltarune.VideoPlayback.mAssetManager = p0;
        return p0;
    }

    static synthetic android.media.MediaPlayer access$300()
    {
        return org.hndteam.deltarune.VideoPlayback.mMediaPlayer;
    }

    static synthetic android.media.MediaPlayer access$302(android.media.MediaPlayer p0)
    {
        org.hndteam.deltarune.VideoPlayback.mMediaPlayer = p0;
        return p0;
    }

    static synthetic android.view.TextureView access$400()
    {
        return org.hndteam.deltarune.VideoPlayback.mTextureView;
    }

    static synthetic android.view.TextureView access$402(android.view.TextureView p0)
    {
        org.hndteam.deltarune.VideoPlayback.mTextureView = p0;
        return p0;
    }

    static synthetic int access$502(org.hndteam.deltarune.VideoPlayback p0, int p1)
    {
        p0.VideoPlayback_Status = p1;
        return p1;
    }

    static synthetic int access$600(org.hndteam.deltarune.VideoPlayback p0)
    {
        return p0.video_status_preparing;
    }

    private String getInfo(int p3)
    {
        if (p3 == 1) {
            return "MEDIA_INFO_UNKNOWN";
        } else {
            if (p3 == 3) {
                return "MEDIA_INFO_VIDEO_RENDERING_START";
            } else {
                if (p3 == 901) {
                    return "MEDIA_INFO_UNSUPPORTED_SUBTITLE";
                } else {
                    if (p3 == 902) {
                        return "MEDIA_INFO_SUBTITLE_TIMED_OUT";
                    } else {
                        switch (p3) {
                            case 700:
                                return "MEDIA_INFO_VIDEO_TRACK_LAGGING";
                            case 701:
                                return "MEDIA_INFO_BUFFERING_START";
                            case 702:
                                return "MEDIA_INFO_BUFFERING_END";
                            default:
                                switch (p3) {
                                    case 800:
                                        return "MEDIA_INFO_BAD_INTERLEAVING";
                                    case 801:
                                        return "MEDIA_INFO_NOT_SEEKABLE";
                                    case 802:
                                        return "MEDIA_INFO_METADATA_UPDATE";
                                    default:
                                        StringBuilder v0_3 = new StringBuilder("UNKNOWN: ");
                                        v0_3.append(p3);
                                        return v0_3.toString();
                                }
                        }
                    }
                }
            }
        }
    }

    public void VideoPlayback_Close()
    {
        if (org.hndteam.deltarune.VideoPlayback.mInitialised) {
            this.player_status = this.video_status_closed;
            this.VideoPlayback_Status = -2;
            org.hndteam.deltarune.VideoPlayback.mContext = 0;
            org.hndteam.deltarune.VideoPlayback.mInitialised = 0;
            org.hndteam.deltarune.VideoPlayback.mMediaPlayer.stop();
            org.hndteam.deltarune.VideoPlayback.mMediaPlayer.release();
            org.hndteam.deltarune.VideoPlayback.mTextureView = 0;
            return;
        } else {
            return;
        }
    }

    public void VideoPlayback_EnableLoop(double p4)
    {
        int v4_1;
        if (p4 < 4602678819172646912) {
            v4_1 = 0;
        } else {
            v4_1 = 1;
        }
        try {
            this.Looping = v4_1;
            org.hndteam.deltarune.VideoPlayback.mMediaPlayer.setLooping(v4_1);
        } catch (Exception) {
        }
        return;
    }

    public double VideoPlayback_GetDuration()
    {
        if (org.hndteam.deltarune.VideoPlayback.mInitialised) {
            try {
                return ((double) org.hndteam.deltarune.VideoPlayback.mMediaPlayer.getDuration());
            } catch (Exception) {
                return 0;
            }
        } else {
            return 0;
        }
    }

    public double VideoPlayback_GetFormat()
    {
        return ((double) this.video_format_rgba);
    }

    public double VideoPlayback_GetPosition()
    {
        if (org.hndteam.deltarune.VideoPlayback.mInitialised) {
            try {
                return ((double) org.hndteam.deltarune.VideoPlayback.mMediaPlayer.getCurrentPosition());
            } catch (Exception) {
                return 0;
            }
        } else {
            return 0;
        }
    }

    public double VideoPlayback_GetStatus()
    {
        return ((double) this.player_status);
    }

    public void VideoPlayback_Pause()
    {
        if (org.hndteam.deltarune.VideoPlayback.mInitialised) {
            try {
                this.player_status = this.video_status_paused;
                org.hndteam.deltarune.VideoPlayback.mMediaPlayer.pause();
            } catch (Exception) {
            }
            return;
        } else {
            return;
        }
    }

    public void VideoPlayback_PlayVideo(String p3)
    {
        org.hndteam.deltarune.RunnerActivity.CurrentActivity.runOnUiThread(new org.hndteam.deltarune.VideoPlayback$1(this, this, p3));
        return;
    }

    public void VideoPlayback_Resume()
    {
        if (org.hndteam.deltarune.VideoPlayback.mInitialised) {
            try {
                org.hndteam.deltarune.VideoPlayback.mMediaPlayer.start();
                this.player_status = this.video_status_playing;
            } catch (Exception) {
            }
            return;
        } else {
            return;
        }
    }

    public void VideoPlayback_SeekTo(double p2)
    {
        if (org.hndteam.deltarune.VideoPlayback.mInitialised) {
            try {
                org.hndteam.deltarune.VideoPlayback.mMediaPlayer.pause();
                org.hndteam.deltarune.VideoPlayback.mMediaPlayer.seekTo(((int) p2));
            } catch (Exception) {
                return;
            }
            if (this.player_status != this.video_status_playing) {
                return;
            } else {
                this.VideoPlayback_Resume();
                return;
            }
        } else {
            return;
        }
    }

    public void VideoPlayback_SetVolume(double p3)
    {
        this.volume = p3;
        if (org.hndteam.deltarune.VideoPlayback.mInitialised) {
            org.hndteam.deltarune.VideoPlayback.mMediaPlayer.setVolume(((float) p3), ((float) p3));
            return;
        } else {
            return;
        }
    }

    public double VideoPlayback_Status()
    {
        return ((double) this.VideoPlayback_Status);
    }

    public double VideoPlayback_VideoGetVolume()
    {
        return this.volume;
    }

    public double VideoPlayback_VideoHeight()
    {
        if (org.hndteam.deltarune.VideoPlayback.mInitialised) {
            try {
                return ((double) org.hndteam.deltarune.VideoPlayback.mMediaPlayer.getVideoHeight());
            } catch (String v0_5) {
                String v3_0 = new StringBuilder("Exception thrown attempting to get video height:");
                v3_0.append(v0_5);
                android.util.Log.i("yoyo", v3_0.toString());
                return 0;
            }
        } else {
            return 0;
        }
    }

    public double VideoPlayback_VideoIsLooping()
    {
        long v0_1;
        if (!this.Looping) {
            v0_1 = 0;
        } else {
            v0_1 = 4607182418800017408;
        }
        return v0_1;
    }

    public double VideoPlayback_VideoWidth()
    {
        if (org.hndteam.deltarune.VideoPlayback.mInitialised) {
            try {
                return ((double) org.hndteam.deltarune.VideoPlayback.mMediaPlayer.getVideoWidth());
            } catch (String v0_5) {
                String v3_0 = new StringBuilder("Exception thrown attempting to get video width:");
                v3_0.append(v0_5);
                android.util.Log.i("yoyo", v3_0.toString());
                return 0;
            }
        } else {
            return 0;
        }
    }

    public double VideoPlayback_WriteToBuffer(java.nio.ByteBuffer p5)
    {
        long v0_0 = "yoyo";
        try {
            android.graphics.Bitmap v1_0 = org.hndteam.deltarune.VideoPlayback.mTextureView;
        } catch (String v5_2) {
            android.graphics.Bitmap v1_3 = new StringBuilder("Exception thrown trying to write to surface:");
            v1_3.append(v5_2);
            android.util.Log.i(v0_0, v1_3.toString());
            return 0;
        }
        if (v1_0 == null) {
            android.util.Log.i("yoyo", "Surface View null when attempting to draw");
            return 0;
        } else {
            android.graphics.Bitmap v1_1 = v1_0.getBitmap(org.hndteam.deltarune.VideoPlayback.mMediaPlayer.getVideoWidth(), org.hndteam.deltarune.VideoPlayback.mMediaPlayer.getVideoHeight());
            if (v1_1 == null) {
                android.util.Log.i("yoyo", "Null bitmap generated");
                return 0;
            } else {
                v1_1.copyPixelsToBuffer(p5);
                v0_0 = 4607182418800017408;
                return 4607182418800017408;
            }
        }
    }

    public void onBufferingUpdate(android.media.MediaPlayer p1, int p2)
    {
        return;
    }

    public void onCompletion(android.media.MediaPlayer p3)
    {
        this.VideoPlayback_Close();
        int v3_1 = com.yoyogames.runner.RunnerJNILib.jCreateDsMap(0, 0, 0);
        com.yoyogames.runner.RunnerJNILib.DsMapAddString(v3_1, "type", "video_end");
        com.yoyogames.runner.RunnerJNILib.CreateAsynEventWithDSMap(v3_1, 70);
        this.VideoPlayback_Status = -2;
        return;
    }

    public boolean onError(android.media.MediaPlayer p2, int p3, int p4)
    {
        this.VideoPlayback_Status = -1;
        int v2_4 = new StringBuilder("VideoPlayback onError: ");
        v2_4.append(this.getInfo(p3));
        v2_4.append(" Extra: ");
        v2_4.append(p4);
        android.util.Log.i("yoyo", v2_4.toString());
        return 0;
    }

    public boolean onInfo(android.media.MediaPlayer p2, int p3, int p4)
    {
        int v2_3 = new StringBuilder("VideoPlayback: onInfo: ");
        v2_3.append(this.getInfo(p3));
        v2_3.append(" Extra: ");
        v2_3.append(p4);
        android.util.Log.i("yoyo", v2_3.toString());
        return 0;
    }

    public void onPause()
    {
        if (org.hndteam.deltarune.VideoPlayback.mInitialised) {
            try {
                org.hndteam.deltarune.VideoPlayback.mMediaPlayer.pause();
            } catch (Exception) {
            }
            return;
        } else {
            return;
        }
    }

    public void onPrepared(android.media.MediaPlayer p3)
    {
        org.hndteam.deltarune.VideoPlayback.mMediaPlayer.start();
        this.VideoPlayback_Status = 0;
        this.player_status = this.video_status_playing;
        org.hndteam.deltarune.VideoPlayback.mInitialised = 1;
        if (this.Looping) {
            this.VideoPlayback_EnableLoop(4607182418800017408);
        }
        this.VideoPlayback_SetVolume(this.volume);
        int v3_2 = com.yoyogames.runner.RunnerJNILib.jCreateDsMap(0, 0, 0);
        com.yoyogames.runner.RunnerJNILib.DsMapAddString(v3_2, "type", "video_start");
        com.yoyogames.runner.RunnerJNILib.CreateAsynEventWithDSMap(v3_2, 70);
        return;
    }

    public void onResume()
    {
        if (org.hndteam.deltarune.VideoPlayback.mInitialised) {
            if (this.player_status == this.video_status_playing) {
                this.VideoPlayback_Resume();
            }
            return;
        } else {
            return;
        }
    }

    public void onSeekComplete(android.media.MediaPlayer p1)
    {
        return;
    }

    public void onSurfaceTextureAvailable(android.graphics.SurfaceTexture p1, int p2, int p3)
    {
        org.hndteam.deltarune.VideoPlayback.mMediaPlayer.setSurface(new android.view.Surface(p1));
        return;
    }

    public boolean onSurfaceTextureDestroyed(android.graphics.SurfaceTexture p1)
    {
        return 1;
    }

    public void onSurfaceTextureSizeChanged(android.graphics.SurfaceTexture p2, int p3, int p4)
    {
        String v2_1 = new StringBuilder("VideoPlayback onSurfaceTextureSizeChanged with width ");
        v2_1.append(p3);
        v2_1.append(" height ");
        v2_1.append(p4);
        android.util.Log.i("yoyo", v2_1.toString());
        return;
    }

    public void onSurfaceTextureUpdated(android.graphics.SurfaceTexture p1)
    {
        return;
    }

    public void onVideoSizeChanged(android.media.MediaPlayer p2, int p3, int p4)
    {
        String v2_1 = new StringBuilder("VideoPlayback: onVideoSizeChanged: ");
        v2_1.append(p3);
        v2_1.append(",");
        v2_1.append(p4);
        android.util.Log.d("yoyo", v2_1.toString());
        return;
    }
}
