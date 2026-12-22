package org.hndteam.deltarune;
public class Gamepad {
    protected static org.hndteam.deltarune.GamepadHandler ms_GamepadHandler;

    public Gamepad()
    {
        return;
    }

    public static void EnumerateDevices()
    {
        if (org.hndteam.deltarune.Gamepad.ms_GamepadHandler == null) {
            org.hndteam.deltarune.Gamepad.Initialise();
        }
        org.hndteam.deltarune.Gamepad.ms_GamepadHandler.PollInputDevices();
        return;
    }

    public static void Initialise()
    {
        if (android.os.Build$VERSION.SDK_INT < 19) {
            org.hndteam.deltarune.Gamepad.ms_GamepadHandler = new org.hndteam.deltarune.GamepadHandler_API16();
        } else {
            org.hndteam.deltarune.Gamepad.ms_GamepadHandler = new org.hndteam.deltarune.GamepadHandler_API19();
        }
        return;
    }

    public static void handleKeyEvent(android.view.KeyEvent p4)
    {
        int v0 = p4.getDeviceId();
        int v1_2 = android.view.InputDevice.getDevice(v0);
        if ((v1_2 != 0) && (v0 >= 0)) {
            int v1_3 = v1_2.getSources();
            if (((v1_3 & 16) == 16) || (((v1_3 & 1025) == 1025) || ((v1_3 & 513) == 513))) {
                int v1_1 = org.hndteam.deltarune.Gamepad.ms_GamepadHandler;
                if (v1_1 != 0) {
                    v1_1.HandleKeyEvent(v0, p4);
                }
            }
        }
        return;
    }

    public static void handleMotionEvent(android.view.MotionEvent p2)
    {
        org.hndteam.deltarune.GamepadHandler v0_0 = p2.getSource();
        if ((v0_0 == 513) || ((v0_0 == 1025) || (v0_0 == 16777232))) {
            org.hndteam.deltarune.GamepadHandler v0_1 = org.hndteam.deltarune.Gamepad.ms_GamepadHandler;
            if (v0_1 != null) {
                v0_1.HandleMotionEvent(p2);
            }
        }
        return;
    }
}
