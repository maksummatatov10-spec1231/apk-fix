package org.hndteam.deltarune;
public class GMSExtender {

    public GMSExtender()
    {
        return;
    }

    public void AndroidGameChange(String p4)
    {
        android.content.Context v0_1 = new StringBuilder("GMSExtender: chapter: ");
        v0_1.append(p4);
        android.util.Log.d("yoyo", v0_1.toString());
        android.content.Context v0_3 = com.yoyogames.runner.RunnerJNILib.GetApplicationContext();
        android.content.Intent v1_2 = new android.content.Intent(v0_3, org.hndteam.deltarune.RunnerActivity);
        v1_2.putExtra("chapter", p4);
        v1_2.addFlags(268468224);
        v0_3.startActivity(v1_2);
        android.os.Process.killProcess(android.os.Process.myPid());
        return;
    }

    public void AndroidGameEnd()
    {
        org.hndteam.deltarune.RunnerActivity v0 = org.hndteam.deltarune.RunnerActivity.CurrentActivity;
        if (v0 != null) {
            v0.finishAffinity();
        }
        return;
    }

    public String ExternalFilesDir()
    {
        String v0_4 = com.yoyogames.runner.RunnerJNILib.GetApplicationContext().getExternalFilesDir(0);
        String v1_4 = v0_4.getAbsolutePath();
        String v2_3 = new StringBuilder();
        v2_3.append(v1_4);
        v2_3.append("/");
        String v1_1 = v2_3.toString();
        if ((!v0_4.exists()) && (!v0_4.mkdirs())) {
            v1_1 = new String("");
            android.util.Log.e("mkdirs", "Error");
        }
        return v1_1;
    }
}
