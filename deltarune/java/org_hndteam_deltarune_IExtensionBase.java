package org.hndteam.deltarune;
public interface IExtensionBase {

    public abstract boolean dispatchGenericMotionEvent(android.view.MotionEvent p0);

    public abstract boolean dispatchKeyEvent(android.view.KeyEvent p0);

    public abstract void onActivityResult(int p0, int p1, android.content.Intent p2);

    public abstract void onConfigurationChanged(android.content.res.Configuration p0);

    public abstract android.app.Dialog onCreateDialog(int p0);

    public abstract boolean onCreateOptionsMenu(android.view.Menu p0);

    public abstract void onDestroy();

    public abstract boolean onGenericMotionEvent(android.view.MotionEvent p0);

    public abstract boolean onKeyDown(int p0, android.view.KeyEvent p1);

    public abstract boolean onKeyLongPress(int p0, android.view.KeyEvent p1);

    public abstract boolean onKeyUp(int p0, android.view.KeyEvent p1);

    public abstract void onNewIntent(android.content.Intent p0);

    public abstract boolean onOptionsItemSelected(android.view.MenuItem p0);

    public abstract void onPause();

    public abstract void onRequestPermissionsResult(int p0, String[] p1, int[] p2);

    public abstract void onRestart();

    public abstract void onResume();

    public abstract void onStart();

    public abstract void onStop();

    public abstract boolean onTouchEvent(android.view.MotionEvent p0);

    public abstract void onWindowFocusChanged(boolean p0);

    public abstract boolean performClick();
}
