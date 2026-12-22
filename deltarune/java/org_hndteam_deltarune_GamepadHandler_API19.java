package org.hndteam.deltarune;
 class GamepadHandler_API19 extends org.hndteam.deltarune.GamepadHandler_API16 {

    GamepadHandler_API19()
    {
        return;
    }

    public int GetButtonMask(android.view.InputDevice p6)
    {
        int v1_0 = new int[37];
        v1_0 = {96, 97, 99, 100, 4, 110, 108, 106, 107, 102, 103, 19, 20, 21, 22, 109, 23, 104, 105, 98, 101, 188, 189, 190, 191, 192, 193, 194, 195, 196, 197, 198, 199, 200, 201, 202, 203};
        int[] v2 = new int[37];
        v2 = {1, 2, 4, 8, 16, 32, 64, 128, 256, 512, 1024, 2048, 4096, 8192, 16384, 16, 1, 32768, 65536, 131072, 262144, 1048576, 2097152, 4194304, 8388608, 16777216, 33554432, 67108864, 134217728, 268435456, 536870912, 1073741824, -2147483648, -1, -1, -1, -1};
        boolean[] v6_1 = androidx.print.PrintHelper$$ExternalSyntheticApiModelOutline0.m(p6, v1_0);
        int v1_1 = 0;
        int v3 = 0;
        while (v1_1 < 37) {
            if (v6_1[v1_1]) {
                v3 |= v2[v1_1];
            }
            v1_1++;
        }
        return v3;
    }

    public int GetProductId(android.view.InputDevice p1)
    {
        return androidx.print.PrintHelper$$ExternalSyntheticApiModelOutline0.m(p1);
    }

    public int GetVendorId(android.view.InputDevice p1)
    {
        return androidx.print.PrintHelper$$ExternalSyntheticApiModelOutline0.m$1(p1);
    }
}
