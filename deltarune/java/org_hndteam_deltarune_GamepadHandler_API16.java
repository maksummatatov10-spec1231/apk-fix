package org.hndteam.deltarune;
 class GamepadHandler_API16 extends org.hndteam.deltarune.GamepadHandler_API12 {

    GamepadHandler_API16()
    {
        return;
    }

    public String GetJoystickDescriptor(android.view.InputDevice p3)
    {
        String v0 = p3.getDescriptor();
        if ((v0 == null) || (v0.isEmpty())) {
            return super.GetJoystickDescriptor(p3);
        } else {
            return v0;
        }
    }
}
