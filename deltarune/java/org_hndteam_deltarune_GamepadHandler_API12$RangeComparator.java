package org.hndteam.deltarune;
 class GamepadHandler_API12$RangeComparator implements java.util.Comparator {

    GamepadHandler_API12$RangeComparator()
    {
        return;
    }

    public int compare(android.view.InputDevice$MotionRange p3, android.view.InputDevice$MotionRange p4)
    {
        int v3_1 = p3.getAxis();
        int v4_1 = p4.getAxis();
        if (v3_1 != 22) {
            if (v3_1 == 23) {
                v3_1 = 22;
            }
        } else {
            v3_1 = 23;
        }
        if (v4_1 != 22) {
            if (v4_1 == 23) {
                v4_1 = 22;
            }
        } else {
            v4_1 = 23;
        }
        return (v3_1 - v4_1);
    }

    public bridge synthetic int compare(Object p1, Object p2)
    {
        return this.compare(((android.view.InputDevice$MotionRange) p1), ((android.view.InputDevice$MotionRange) p2));
    }
}
