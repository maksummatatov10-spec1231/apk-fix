package org.hndteam.deltarune;
public interface ISocial implements org.hndteam.deltarune.IExtensionBase {

    public abstract void Event(String p0);

    public abstract void GetInfo(String p0);

    public abstract void Init();

    public abstract void LoadFriends();

    public abstract void LoadLeaderboard(String p0, int p1, int p2, int p3);

    public abstract void LoadPic(String p0);

    public abstract void Login();

    public abstract void Logout();

    public abstract void PostScore(String p0, int p1);

    public abstract void Show(int p0, String p1, int p2);
}
